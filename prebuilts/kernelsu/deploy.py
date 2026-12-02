#!/usr/bin/env python3
"""Deploy a KernelSU bundle matched to its WSL kernel build. Python 3 stdlib only."""
import argparse
import hashlib
import json
import os
import platform
import re
import shutil
import struct
import subprocess as sp
import sys
import tempfile
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
RELEASE_DIR = HERE / 'release'
RELEASE = '7.2.8-microsoft-standard-WSL2'
BUILD = '4a651bdb165639475fb3f55930a2fe856feec47e'
PACKAGE = 'me.weishu.kernelsu'
# The build supplies the module digest; the companion release assets have fixed hashes.
ORIGINAL_KO = '3492349163ad40668a8d04a996407c1bf5b441fe51c7eceae92aced7ed438587'
PINNED = {
    'modloader': '5d1aaa5291326698221c647a04ae227ee036d25a2429d65efefe27e84df2533a',
    'manager.apk': 'eb3026567a8fe611f92eff88c28b6eca80691956972f046e0e8c68e647d1f454',
    'waydroid-kernelsu.service': '5d47980fa853033f03cb554e5335f39b25961c5601caf139fdb653929fd0228f',
    'waydroid.seccomp': '85b514dc45243ef4471dddb20e4be1cc1da28e56151a11182ce227fea4bd6cb1',
}
DAEMON = '61b6a248917b20dcc1d649d283ae93c1366fcb4ac3c2446035d2850621789e3b'
LOCAL_DAEMON = '017bc9410f464ce7363261a7521659edb66ff05d5a95004cdbe10d3189deeb57'
STOCK = '2762c2871d58fd29ff0331444b8959578b08699084d8d6717acc5acd06ab4c5a'
HOST = [
    ('kernelsu.ko','/var/lib/waydroid-acc/runtime/kernelsu/kernelsu.ko',0o644),
    ('modloader','/var/lib/waydroid-acc/runtime/kernelsu/modloader',0o755),
    ('waydroid.seccomp','/usr/lib/waydroid/data/configs/waydroid.seccomp',0o644),
    ('waydroid.seccomp','/var/lib/waydroid/lxc/waydroid/waydroid.seccomp',0o644),
    ('waydroid-kernelsu.service','/etc/systemd/system/waydroid-kernelsu.service',0o644),
]
UNIT = 'waydroid-kernelsu.service'
BACKUPS = Path('/var/lib/waydroid-acc/backups/kernelsu')
LXC = ['lxc-attach','-P','/var/lib/waydroid/lxc','-n','waydroid','--clear-env','--set-var','PATH=/system/bin:/system/xbin','--']
def require(test, msg):
    if not test: raise ValueError(msg)
def digest(data): return hashlib.sha256(data).hexdigest()
def validate_target(target,ko):
    fields={'arch','release','build_id','module_sha256'}
    require(isinstance(target,dict) and set(target) in (fields,fields|{'modpost_mode'}),'Invalid kernel target metadata')
    if 'modpost_mode' in target:
        require(target['modpost_mode'] in ('strict','permissive'),'Invalid modpost mode')
    require(target['arch']=='x86_64' and isinstance(target['release'],str) and
            re.fullmatch(r'[0-9][A-Za-z0-9._+-]{0,63}',target['release']), 'Invalid kernel target architecture/release')
    require(isinstance(target['build_id'],str) and re.fullmatch(r'(?:[0-9a-f]{2}){1,64}',target['build_id']), 'Invalid kernel build ID')
    require(digest(ko)==target['module_sha256'] and
            b'vermagic='+target['release'].encode()+b' ' in ko, 'Kernel target does not match module')
    if digest(ko)==ORIGINAL_KO:
        require((target['release'],target['build_id'])==(RELEASE,BUILD),'Wrong target for shipped module')

LOADERS={'modloader': b'/var/lib/waydroid-acc/runtime/kernelsu/modloader', 'insmod': b'/sbin/insmod'}
LOADER_HINT='If modloader cannot load the module, try: sudo python3 deploy.py install-host --loader insmod'

def service_for(template,release,loader):
    return template.replace(b'/usr/local/lib/waydroid-kernelsu/', b'/var/lib/waydroid-acc/runtime/kernelsu/').replace(b'ConditionKernelVersion='+RELEASE.encode()+b'\n',
                            b'ConditionKernelVersion='+release.encode()+b'\n').replace(
                                b'exec '+LOADERS['modloader']+b' ', b'exec '+LOADERS[loader]+b' ')

def matched_loader(data,template,release):
    data=data.replace(b'/usr/local/lib/waydroid-kernelsu/', b'/var/lib/waydroid-acc/runtime/kernelsu/')
    return next((name for name in LOADERS if data==service_for(template,release,name)),None)

def known_service(data,template):
    m=re.search(rb'^ConditionKernelVersion=([0-9][A-Za-z0-9._+-]{0,63})$',data,re.M)
    return bool(m and matched_loader(data,template,m[1].decode()))

def select_loader(requested,target,template,unit_path):
    # An explicit auto restores the target default. Omission keeps a recognized unit for this release.
    if requested is None and unit_path.is_file() and not unit_path.is_symlink():
        requested=matched_loader(unit_path.read_bytes(),template,target['release'])
    if requested in LOADERS: return requested
    return 'modloader'

def read_release(root):
    manifest={}
    for line in (root/'SHA256SUMS').read_text(encoding='ascii').splitlines():
        m=re.fullmatch(r'([a-f0-9]{64})  ([\w.-]+)',line)
        require(m and m[2] not in manifest,'Invalid release/SHA256SUMS entry')
        manifest[m[2]]=m[1]
    require(set(manifest)==set(PINNED)|{'kernelsu.ko','kernel-target.json'},'Unexpected release manifest')
    assets={}
    for name,sha in manifest.items():
        data=(root/name).read_bytes()
        require(digest(data)==sha and PINNED.get(name,sha)==sha,'SHA-256 mismatch: '+name)
        assets[name]=data
    target=json.loads(assets['kernel-target.json'])
    validate_target(target,assets['kernelsu.ko'])
    assets['target']=target
    assets['service_template']=assets[UNIT]
    import io
    with zipfile.ZipFile(io.BytesIO(assets['manager.apk'])) as z:
        daemon = z.read('lib/x86_64/libksud.so')
    require(digest(daemon)==DAEMON, 'Wrong embedded x86_64 ksud')
    assets['ksud'] = daemon
    return assets
def command(*args): return sp.check_output(args,text=True).strip()
def atomic(path,data,mode):
    path.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent,delete=False) as f:
        tmp=Path(f.name)
        try:
            f.write(data); f.flush(); os.fchmod(f.fileno(),mode); os.fsync(f.fileno()); f.close()
            os.replace(tmp,path)
        finally: tmp.unlink(missing_ok=True)
def check_kernel(target):
    require(platform.machine()==target['arch'] and platform.release()==target['release'],
            'Running kernel does not match module target: '+target['release'])
    notes=Path('/sys/kernel/notes').read_bytes(); i=0
    while i+12<=len(notes):
        n,d,t=struct.unpack_from('<III',notes,i); i+=12
        name=notes[i:i+n]; i+=(n+3)&~3; value=notes[i:i+d]; i+=(d+3)&~3
        if t==3 and name==b'GNU\0' and value.hex()==target['build_id']: return
    raise ValueError('Unsupported WSL kernel build ID (matching uname alone is insufficient)')
def backup(kind):
    BACKUPS.mkdir(mode=0o700,exist_ok=True,parents=True)
    p=Path(tempfile.mkdtemp(prefix=kind+'-',dir=BACKUPS)); print('Backup:',p,flush=True); return p
def host_plan(assets,previous=None):
    plan=[]
    for name,dst,mode in HOST:
        p=Path(dst); require(not p.is_symlink(),'Refusing symlink: '+dst)
        if not p.exists():
            require(name!='waydroid.seccomp','Waydroid profile missing: '+dst)
            plan.append((name,p,mode)); continue
        require(p.is_file(),'Not regular file: '+dst)
        sha=digest(p.read_bytes())
        if sha==digest(assets[name]):
            st=p.stat()
            require(st.st_uid==0 and not st.st_mode&0o022 and (not mode&0o100 or st.st_mode&0o100),'Unsafe permissions: '+dst)
            continue
        require((name=='waydroid.seccomp' and sha==STOCK) or
                (name=='kernelsu.ko' and sha in (ORIGINAL_KO,previous)) or
                (name==UNIT and known_service(p.read_bytes(),assets['service_template'])), 'Unknown existing file; not replacing '+dst)
        plan.append((name,p,mode))
    return plan
def enabled():
    return sp.run(['systemctl','is-enabled',UNIT],capture_output=True,text=True).stdout.strip()
def host(assets,action,previous=None):
    check_kernel(assets['target']); cfg=Path('/var/lib/waydroid/lxc/waydroid/config').read_text()
    require(any(line.split('#',1)[0].replace(' ','').strip()=='lxc.seccomp.profile='+HOST[3][1] for line in cfg.splitlines()),'Unexpected active LXC profile')
    plan=host_plan(assets,previous); state=enabled()
    for name,p,_ in plan: print('Would install:',p)
    print('Host files pending:',len(plan),'| unit:',state)
    if action=='check': return
    if action=='verify':
        require(not plan and state=='enabled','Host deployment incomplete')
        require(Path('/sys/module/kernelsu').is_dir() and command('systemctl','is-active',UNIT)=='active',
                'KernelSU service/module not active'+ ('\n'+LOADER_HINT if assets['loader']=='modloader' else ''))
        note=Path('/sys/module/kernelsu/notes/.note.gnu.build-id').read_bytes()
        require(len(note)>=16,'Missing loaded module build ID')
        n,d,t=struct.unpack_from('<III',note)
        require(n==4 and t==3 and note[12:16]==b'GNU\0' and 0<d<=len(note)-16,'Invalid loaded module note')
        disk=sp.check_output(['readelf','-n',HOST[0][1]],text=True,env={**os.environ,'LC_ALL':'C'})
        ids=re.findall(r'Build ID: ([0-9a-f]+)',disk)
        require(ids==[note[16:16+d].hex()],'Different module still loaded; save work and restart WSL before verify')
        return
    require(state in ('enabled','disabled','not-found',''),'Unexpected systemd unit state: '+state)
    if not plan and state=='enabled': return
    b=backup('host'); (b/'unit-before').write_text(state+'\n')
    for _,p,_ in plan:
        if p.exists(): save(b,p)
        else:
            with (b/'absent-before').open('a') as f: print(p,file=f)
    for name,p,mode in plan: atomic(p,assets[name],mode)
    sp.run(['systemctl','daemon-reload'],check=True); sp.run(['systemctl','enable',UNIT],check=True)
    require(not host_plan(assets) and enabled()=='enabled','Failed host verification')
    print('Staged. No service started; the unit is wanted by Waydroid, not by WSL boot.')
def save(b,p):
    dest=b/p.relative_to('/'); dest.parent.mkdir(parents=True,exist_ok=True); shutil.copy2(p,dest)
def ad(*args):return command(*LXC,*args)
def ad_sha(path):return ad('/system/bin/sha256sum',path).split()[0]
def manager_path():
    # Confirm Package Manager is responding before interpreting its package list.
    try: packages=ad('/system/bin/cmd','package','list','packages','android').splitlines()
    except sp.CalledProcessError as e: raise ValueError('Android Package Manager is unavailable; no Manager or ksud changes made') from e
    require('package:android' in packages,'Android package service not ready')
    listing=ad('/system/bin/cmd','package','list','packages',PACKAGE).splitlines()
    if 'package:'+PACKAGE not in listing:return None
    paths=ad('/system/bin/cmd','package','path',PACKAGE).splitlines()
    require(len(paths)==1 and paths[0].startswith('package:/data/app/'),'Unexpected Manager APK layout')
    return paths[0][8:]
def daemon_hash():
    marker=ad('/system/bin/sh','-c','if [ -L /data/adb/ksud ]; then echo link; elif [ -f /data/adb/ksud ]; then echo file; elif [ -e /data/adb/ksud ]; then echo other; else echo absent; fi')
    require(marker in ('file','absent'),'Unexpected ksud file type')
    return None if marker=='absent' else ad_sha('/data/adb/ksud')
def android(assets,verify):
    require(ad('/system/bin/getprop','sys.boot_completed')=='1','Android has not booted')
    require(ad('/system/bin/getprop','ro.product.cpu.abi')=='x86_64','Expected x86_64 Android')
    apk=manager_path(); kd=daemon_hash()
    require(not apk or ad_sha(apk)==PINNED['manager.apk'],'Different Manager already installed; refusing to replace it')
    require(kd in (None,DAEMON,LOCAL_DAEMON),'Different ksud already installed; refusing to replace it')
    if kd==LOCAL_DAEMON: print('Keeping recognized locally maintained ksud; no overwrite.')
    if verify:
        require(apk and kd,'Missing Manager or ksud')
        require('Kernel Version: 32713' in ad('/data/adb/ksud','debug','version').splitlines(),'Wrong kernel driver version')
        print('Verified: host, Manager, ksud and kernel driver 32713.');return
    if apk and kd: print('Android files already present.');return
    require(not (not kd and Path('/etc/systemd/system/waydroid-container.service.d/10-ksud-coldfix.conf').exists()),'Existing daemon override requires manual review')
    b=backup('android'); (b/'before.txt').write_text(f'Manager={apk}\nksud={kd}\n')
    if ad('/system/bin/sh','-c','if [ -d /data/adb ]; then echo yes; else echo no; fi')=='yes':
        with (b/'data-adb.tar').open('xb') as f:
            sp.run([*LXC,'/system/bin/tar','-C','/data','-cf','-','adb'],stdout=f,check=True)
    if not kd:
        tmp=ad('/system/bin/mktemp','-d','/data/local/tmp/waydroid-ksu.XXXXXXXX')
        import re
        require(re.fullmatch(r'/data/local/tmp/waydroid-ksu\.[A-Za-z0-9]{8}',tmp),'Bad staging path')
        exe=tmp+'/ksud'
        try:
            sp.run([*LXC,'/system/bin/tee',exe],input=assets['ksud'],stdout=sp.DEVNULL,check=True)
            require(ad_sha(exe)==DAEMON,'Container transfer mismatch')
            # ksud install copies /proc/self/exe including its mode. Its staging
            # directory stays private; use the release mode for the installed file.
            ad('/system/bin/chmod','755',exe)
            sp.run([*LXC,exe,'install'],umask=0o022,check=True)
            require(daemon_hash()==DAEMON,'Daemon post-install check failed')
        finally:
            ad('/system/bin/rm','-f',exe); ad('/system/bin/rmdir',tmp)
    if not apk:
        result=sp.run([*LXC,'/system/bin/cmd','package','install','-S',str(len(assets['manager.apk']))],input=assets['manager.apk'],stdout=sp.PIPE,check=True)
        require(b'Success' in result.stdout.splitlines(),'Package install failed: '+repr(result.stdout))
        path=manager_path();require(path and ad_sha(path)==PINNED['manager.apk'],'Manager post-install check failed')
    print('Android staged. Save progress and restart Waydroid manually before verify.')
def main():
    p=argparse.ArgumentParser(description=__doc__);sub=p.add_subparsers(dest='action',required=True)
    for name in ('verify-files','check','install-host','install-android','verify'):
        cmd=sub.add_parser(name,description='Reads the adjacent release/ payload.')
        if name!='verify-files':
            cmd.add_argument('--loader',choices=('auto',*LOADERS),
                             help='auto selects modloader; omit to keep a matching installed unit, or select insmod explicitly')
        if name in ('check','install-host'):
            cmd.add_argument('--previous-ko-sha256',help='explicitly approve replacing this previously installed local build')
    a=p.parse_args();os.umask(0o077)
    entry=Path(__file__).resolve()
    if a.action in ('install-host','install-android') and os.environ.get("ACC_DEPLOY_AUDITOR")!=f"{os.getppid()}:{entry}":
        os.execv(sys.executable,[sys.executable,"-B",str(entry.with_name("deploy-audit.py")),"kernelsu-"+a.action.split("-")[1],str(entry),a.action,*sys.argv[1:]])
    previous=getattr(a,'previous_ko_sha256',None)
    require(previous is None or re.fullmatch('[0-9a-f]{64}',previous),'Expected a lowercase SHA-256')
    assets=read_release(RELEASE_DIR)
    if assets['target'].get('modpost_mode')=='permissive':
        print('Permissive build: unresolved symbols are build warnings; loadability is not implied.', file=sys.stderr)
    if a.action=='verify-files':
        print("Verified release files and embedded ksud for",assets['target']['release'],assets['target']['build_id']);return
    loader=select_loader(a.loader,assets['target'],assets['service_template'],Path('/etc/systemd/system')/UNIT)
    assets['loader']=loader
    assets[UNIT]=service_for(assets['service_template'],assets['target']['release'],loader)
    print('Module loader:',loader,'|',LOADERS[loader].decode())
    if a.action=='install-host' and loader=='modloader': print(LOADER_HINT)
    if a.action in ('install-host','install-android','verify'):require(os.geteuid()==0,'Run with sudo')
    if a.action=='install-android':
        check_kernel(assets['target']);require(not host_plan(assets) and enabled()=='enabled','Run install-host first');android(assets,False)
    else:
        host(assets,a.action,previous)
        if a.action=='verify':android(assets,True)
if __name__=='__main__':
    try:main()
    except (ValueError,OSError,sp.SubprocessError,zipfile.BadZipFile,KeyError) as e:
        sys.exit('ERROR: '+str(e))

