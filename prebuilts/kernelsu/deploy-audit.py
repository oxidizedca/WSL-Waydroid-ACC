#!/usr/bin/env python3
"""Confirm a deployment and record its output and persistent file changes."""
import datetime as dt
import codecs
import glob
import hashlib
import json
import os
from pathlib import Path
import pwd
import re
import selectors
import shlex
import stat
import subprocess
import sys
import tempfile

ROOT = '/var/lib/waydroid-acc'
BASE = '/var/lib/waydroid'
UNIT = '/etc/systemd/system'
SESSION = BASE + '/lxc/waydroid/config_session'
# Globs are re-evaluated after the transaction to include dynamically named files.
WINDOW = ['/run/waydroid-acc-*', '/run/systemd/transient/waydroid-adb-local.*',
          ROOT+'/logs/weston', '@data/local/tmp/waydroid-acc', BASE+'/waydroid.log',
          '/mnt/wslg/runtime-dir/wd-weston*', '@data/property/persistent_properties',
          '@data/system/users/0/settings_global.xml*', '@live/dev/input/event*']
GRAPHICS = [ROOT+'/runtime/acc', ROOT+'/backups/acc', BASE+'/overlay_rw/system',
            BASE+'/overlay_rw/vendor', BASE+'/lxc/waydroid', BASE+'/waydroid*.prop',
            BASE+'/waydroid.cfg', '/usr/local/sbin/waydroid-acc-start',
            UNIT+'/waydroid-acc-*.service', UNIT+'/*.wants/waydroid-*.service',
            UNIT+'/waydroid-container.service.d/graphics-acc.conf',
            '/etc/tmpfiles.d/waydroid-acc.conf','/etc/udev/rules.d/99-waydroid-acc-vkms.rules',
            '/dev/dri/card[0-9]*'] + WINDOW
KHOST = [ROOT+'/runtime/kernelsu', ROOT+'/backups/kernelsu', UNIT+'/waydroid-kernelsu.service',
         UNIT+'/*.wants/waydroid-kernelsu.service','/usr/lib/waydroid/data/configs/waydroid.seccomp',
         BASE+'/lxc/waydroid/waydroid.seccomp']
COLD = [ROOT+'/runtime/kernelsu', ROOT+'/backups/kernelsu-coldfix', '@data/adb/ksud',
        UNIT+'/waydroid-container.service.d/10-ksud-coldfix.conf',
        '@data/adb/modules/zygisksu/disable','@data/adb/zygisksu/.injecting','@data/adb/zygisksu/.abort_msg']
MIG = [ROOT, '/usr/local/lib/wsl-waydroid-acc','/usr/local/lib/waydroid-kernelsu',
       BASE+'/wsl-waydroid-acc',BASE+'/digitalis-backups', '/var/backups/waydroid-kernelsu',
       *('/var/backups/'+prefix+'-*' for prefix in ('acc-before-stock','acc-two-scenes','sf-read-proof','waydroid-acc-ui','waydroid-sf-generation')),
       BASE+'/overlay_rw/vendor/lib64/acc-dzn',BASE+'/overlay_rw/vendor/lib64/waydroid-acc',
       *('@data/local/tmp/'+n for n in ('libdxcore.so','libd3d12.so','libd3d12core.so','mesa','wsl_drivers','home','waydroid-acc'))]
SCOPES = {
    'acc': GRAPHICS,
    'layout': MIG,
    'digitalis': [ROOT+'/backups/digitalis',BASE+'/overlay','@live/proc/sys/fs/binfmt_misc/arm64_*']+WINDOW,
    'kernelsu-host': KHOST,
    'kernelsu-android': [ROOT+'/backups/kernelsu','@data/adb','@data/local/tmp/waydroid-ksu.*',
        '@data/app/*/me.weishu.kernelsu-*','@data/system/packages*','@data/system/users/*/package-restrictions.xml*',
        '@data/user/*/me.weishu.kernelsu','@data/user_de/*/me.weishu.kernelsu','@data/data/me.weishu.kernelsu',
        '@data/misc/profiles/cur/*/me.weishu.kernelsu','@data/misc/profiles/ref/me.weishu.kernelsu'],
    'cursor': [ROOT+'/backups/cursor-rgba',BASE+'/overlay_rw/system/system/lib64/libgui.so',
               '/run/waydroid-acc-deploy.lock','/run/waydroid-acc-start.lock'],
    'gpu-warning': [ROOT+'/backups/gpu-boot-warning',BASE+'/overlay_rw/system/system/framework/services.jar']+WINDOW,
    'coldfix': COLD,
}
EFFECTS = {
    'acc': 'ACC releases/backups, launcher link, systemd services and enablement links, udev and tmpfiles rules, Android EGL/Vulkan/HWC, SurfaceFlinger, screencap and driver files; graphics services may stop or restart.',
    'layout': 'Move legacy runtime and backup directories and guest libraries; keep the compatibility links printed by the migration plan.',
    'digitalis': 'Digitalis system/vendor overlay, ARM64 binfmt handlers and backup archive; changing the bridge restarts Waydroid.',
    'kernelsu-host': 'Host kernelsu.ko and loader, systemd unit and enablement link, Waydroid seccomp profiles and pre-install backup.',
    'kernelsu-android': 'Manager APK, Android /data/adb/ksud and daemon-owned files; back up existing Android state before replacement.',
    'coldfix': 'Host daemon copy, backup and container service drop-in; Android /data/adb/ksud and module state markers.',
    'gpu-warning': 'Android /system/framework/services.jar in the writable overlay and its host backup; Waydroid may restart.',
    'cursor': 'Android /system/lib64/libgui.so in the writable overlay and its host backup.',
}

def data_roots():
    roots=set()
    if Path(SESSION).is_file():
        for l in Path(SESSION).read_text().splitlines():
            m=re.match(r'^\s*lxc.mount.entry\s*=\s*(/\S+)\s+/?data\s+',l)
            if m: roots.add(m[1].replace(r'\040',' '))
    for who in ('ACC_SESSION_USER','SUDO_USER'):
        if user:=os.environ.get(who):
            try: roots.add(str(Path(pwd.getpwnam(user).pw_dir)/'.local/share/waydroid/data'))
            except KeyError: pass
    return sorted(p for p in roots if p!='/' and os.path.isabs(p) and os.path.realpath(p)==p)

def live_root():
    if not Path(BASE+'/lxc/waydroid').is_dir(): return None
    proc=subprocess.run(['lxc-info','-P',BASE+'/lxc','-n','waydroid','-pH'],capture_output=True,text=True)
    pid=proc.stdout.strip()
    return Path('/proc',pid,'root') if proc.returncode==0 and pid.isdigit() and pid!='0' else None

def expand(patterns):
    roots=data_roots()
    for pattern in patterns:
        if pattern.startswith('@live/'): continue
        for p in ([d+pattern[5:] for d in roots] if pattern.startswith('@data/') else [pattern]):
            if glob.has_magic(p):
                yield from map(Path,glob.glob(p))
            else: yield Path(p)

def snapshot(patterns,cache):
    result={}
    mounts={Path(re.sub(r'\\([0-7]{3})',lambda m:chr(int(m[1],8)),l.split()[4]))
            for l in Path('/proc/self/mountinfo').read_text().splitlines()}
    def visit(p,tree):
        if p in result and not tree: return
        try:
            s=p.lstat()
            mode=s.st_mode
            item={'mode':oct(mode),'uid':s.st_uid,'gid':s.st_gid}
            if stat.S_ISLNK(mode): item['target']=os.readlink(p)
            elif stat.S_ISREG(mode):
                key=(s.st_dev,s.st_ino,s.st_ctime_ns,s.st_mtime_ns,s.st_size)
                volatile=p.is_relative_to('/proc')
                if volatile or key not in cache:
                    fd=os.open(p,os.O_RDONLY|os.O_NOFOLLOW|os.O_NONBLOCK)
                    with os.fdopen(fd,'rb') as f:
                        if not stat.S_ISREG(os.fstat(f.fileno()).st_mode): raise ValueError(f'Changed type: {p}')
                        h=hashlib.file_digest(f,'sha256').hexdigest()
                    cache[key]=h
                item.update(size=s.st_size,sha256=cache[key],mtime_ns=s.st_mtime_ns,inode=s.st_ino)
            elif stat.S_ISCHR(mode) or stat.S_ISBLK(mode): item['device']=s.st_rdev
            if not p.is_relative_to('/proc'):
                attrs=os.listxattr(p,follow_symlinks=False)
                if attrs: item['xattrs']={n:hashlib.sha256(os.getxattr(p,n,follow_symlinks=False)).hexdigest() for n in sorted(attrs)}
            result[p]=item
            if tree and stat.S_ISDIR(mode):
                for c in sorted(p.iterdir()): visit(c,c not in mounts)
        except FileNotFoundError: pass
    for p in set(expand(patterns)):
        if p.parent.resolve()!=p.parent: continue
        for parent in reversed(p.parents): visit(parent,False)
        visit(p,True)
    if any(p.startswith('@live/') for p in patterns) and (live:=live_root()):
        for pattern in patterns:
            if not pattern.startswith('@live/'): continue
            for p in live.glob(pattern[6:]):
                visit(p,False)
                if p in result: result[Path('Android:/')/p.relative_to(live)]=result.pop(p)
    return result

def report(before,after,log):
    counts={'CREATE':0,'MODIFY':0,'REMOVE':0}
    for p in sorted(before.keys()|after.keys()):
        a,b=before.get(p),after.get(p)
        if a==b: continue
        op='CREATE' if a is None else 'REMOVE' if b is None else 'MODIFY'
        counts[op]+=1
        print(json.dumps(dict(change=op,path=str(p),before=a,after=b),ensure_ascii=True),file=log)
    print('Summary:',counts,file=log)
    return counts

def diagnostic(message,log):
    print(message,file=sys.stderr,flush=True)
    print(message,file=log,flush=True)

def relay(child,log):
    # Drain both pipes concurrently; keep stderr visible even when stdout is redirected.
    with selectors.DefaultSelector() as sel:
        for pipe,terminal in ((child.stdout,sys.stdout),(child.stderr,sys.stderr)):
            sel.register(pipe,selectors.EVENT_READ,(terminal,codecs.getincrementaldecoder('utf-8')('replace')))
        while sel.get_map():
            for key,_ in sel.select():
                chunk=os.read(key.fd,65536)
                terminal,decoder=key.data
                text=decoder.decode(chunk,final=not chunk)
                if text:
                    terminal.write(text);terminal.flush()
                    log.write(text);log.flush()
                if not chunk: sel.unregister(key.fileobj)

def main():
    component,script,action,*args=sys.argv[1:]
    entry=Path(script).resolve(strict=True)
    cmd=[sys.executable,'-B',str(entry)] if entry.suffix=='.py' else ['/bin/bash',str(entry)]
    if os.geteuid()!=0:
        print(f'ERROR: {component} {action} requires WSL root; deployment not started.\n'
              f'Run with sudo: {shlex.join(["sudo",*cmd,*args])}',file=sys.stderr,flush=True)
        return 1
    stamp=dt.datetime.now().astimezone().strftime('%Y%m%d-%H%M%S')
    prefix=f'deploy-{component}-{stamp}-'
    patterns=SCOPES[component]
    preview='\n'.join(filter(None,[f'Deployment preview: {component} / {action}',EFFECTS.get(component),
        f'WSL project root: {ROOT} ('+('exists' if Path(ROOT).is_dir() else 'created as needed')+')',
        'Managed locations (create, update or remove according to current state):',
        *('  '+p for p in patterns),
        '  @data = Android /data ('+', '.join(data_roots())+')' if any(p.startswith('@data') for p in patterns) else '',
        '  @live = paths in the running Android container' if any(p.startswith('@live/') for p in patterns) else '',
        'Log and file change report: '+str(entry.parent/(prefix+'*.log'))]))
    print(preview,flush=True)
    sys.stdout.write('Continue? [y/N] '); sys.stdout.flush()
    if sys.stdin.readline().strip().lower() not in ('y','yes'):
        print('Cancelled; no deployment or log created.');return 2
    # O_EXCL and a unique sibling prevent truncating a previous report or following a log symlink.
    fd,name=tempfile.mkstemp(prefix=prefix,suffix='.log',dir=entry.parent)
    rc=1
    with os.fdopen(fd,'w',encoding='utf-8',errors='backslashreplace',buffering=1) as log:
        print(preview,'\nConfirmed. Command:',shlex.join([str(entry),*args]),file=log)
        cache={}
        before=None
        worker_rc=None
        phase='pre-deployment snapshot'
        try:
            before=snapshot(patterns,cache)
            print('--- deployment stdout + stderr ---',file=log)
            phase='running installer'
            env={**os.environ,'ACC_DEPLOY_AUDITOR':f'{os.getpid()}:{entry}','PYTHONUNBUFFERED':'1'}
            with subprocess.Popen(cmd+args,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,
                                  stdin=subprocess.DEVNULL) as child:
                try:
                    relay(child,log)
                    worker_rc=child.wait()
                    rc=worker_rc if worker_rc>=0 else 128-worker_rc
                except BaseException:
                    child.terminate(); child.wait(); raise
        except (OSError,ValueError,KeyboardInterrupt) as err:
            diagnostic(f'ERROR during {phase}: {err or type(err).__name__}',log);rc=1
        finally:
            print('\n--- file change report: persistent before/after diff of managed locations ---',file=log)
            try:
                if before is None: print('No pre-deployment snapshot; installer did not run.',file=log)
                else:
                    counts=report(before,snapshot(patterns,cache),log)
                    print('Managed file changes:',counts)
            except (OSError,ValueError) as err:
                diagnostic(f'ERROR: file change report incomplete: {err}',log);rc=rc or 1
            print('Exit status:',rc,file=log)
            # sudo callers can read their private report and keep it across local rebuilds.
            if os.geteuid()==0 and (user:=os.environ.get('SUDO_USER')):
                try: owner=pwd.getpwnam(user)
                except KeyError: owner=None
                if owner and str(owner.pw_uid)==os.environ.get('SUDO_UID'):
                    os.fchown(log.fileno(),owner.pw_uid,owner.pw_gid)
    if not rc: print(f'SUCCESS: {component} {action} completed (exit 0).',flush=True)
    else:
        why=('; installer succeeded but reporting failed' if worker_rc==0 else
             '; installer did not start' if before is None else '')
        print(f'FAILED: {component} {action} (exit {rc}{why}).',file=sys.stderr,flush=True)
    print('Check the deployment log for the full file change report:',name,
          file=sys.stderr if rc else sys.stdout,flush=True)
    return rc

if __name__=='__main__':
    try: sys.exit(main())
    except OSError as err:
        sys.exit(f'ERROR: deployment supervisor failed: {err}')
