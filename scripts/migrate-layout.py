#!/usr/bin/env python3
"""Move a stopped legacy installation into its host and Android storage roots."""
import argparse
import fcntl
import hashlib
import os
import pwd
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path('/var/lib/waydroid-acc')
BASE = Path('/var/lib/waydroid')
VENDOR = BASE/'overlay_rw/vendor/lib64'
OLD = Path('/usr/local/lib/wsl-waydroid-acc')
STATE = BASE/'wsl-waydroid-acc'

def need(ok, message):
    if not ok: raise SystemExit(message)

def sha(path):
    with path.open('rb') as f: return hashlib.file_digest(f, 'sha256').hexdigest()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=('plan','apply'))
    parser.add_argument('--user', required=True, help='Waydroid session account')
    args = parser.parse_args()
    apply = args.action == 'apply'
    entry=Path(__file__).resolve()
    if apply and os.environ.get("ACC_DEPLOY_AUDITOR")!=f"{os.getppid()}:{entry}":
        os.execv(sys.executable,[sys.executable,"-B",str(entry.with_name("deploy-audit.py")),"layout",str(entry),args.action,*sys.argv[1:]])
    need(os.getuid()==0, 'Run as WSL root')
    account = pwd.getpwnam(args.user)
    data = Path(account.pw_dir)/'.local/share/waydroid/data'
    config = (BASE/'lxc/waydroid/config_session').read_text()
    need(account.pw_uid and re.search(r'^lxc.mount.entry\s*=\s*'+re.escape(str(data))+r'\s+data\s',config,re.M), 'Wrong session account')
    tmp = data/'local/tmp'
    need(tmp.is_dir() and tmp.resolve()==tmp, 'Unexpected Android data path')
    if apply:
        locks = [open('/run/waydroid-acc-'+k+'.lock','a') for k in ('deploy','start')]
        for f in locks: fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
        need(subprocess.check_output(['lxc-info','-P',str(BASE/'lxc'),'-n','waydroid','-sH'],text=True).strip()=='STOPPED','Stop Waydroid first')
        need(not os.path.ismount(BASE/'rootfs'), 'Unmount the Waydroid rootfs first')

    ops=[]
    mounts=[Path(re.sub(r'\\([0-7]{3})',lambda m:chr(int(m[1],8)),row.split()[4]))
            for row in Path('/proc/self/mountinfo').read_text().splitlines()]
    # Links keep legacy binaries, sealed service files and printed restore commands usable.
    def move(src,dst,link=None):
        if not os.path.lexists(src): return
        if src.is_symlink():
            need(link and os.readlink(src)==str(link) and dst.exists(), 'Unexpected link: '+str(src))
            return
        need(src.resolve()==src and dst.resolve()==dst and not os.path.lexists(dst),'Collision or redirected path: '+str(dst))
        need(src.stat().st_dev==next(p for p in dst.parents if p.exists()).stat().st_dev,'Cross-filesystem move: '+str(src))
        need(not any(m==src or src in m.parents for m in mounts),'Mounted source or descendant: '+str(src))
        ops.append((src,dst,link))
    def host(src,dst,alias=True): move(src,dst,dst if alias else None)
    host(OLD,ROOT/'runtime/acc')
    ksu=Path('/usr/local/lib/waydroid-kernelsu')
    if not ksu.is_symlink():
        host(ksu/'ksud-orig.bak',ROOT/'backups/kernelsu-coldfix/ksud-orig.bak')
    host(Path('/usr/local/lib/waydroid-kernelsu'),ROOT/'runtime/kernelsu')
    if not STATE.is_symlink():
        host(STATE/'cursor-rgba',ROOT/'backups/cursor-rgba')
        for p in STATE.glob('services.????????'):
            need(re.fullmatch(r'services\.[A-Za-z0-9]{8}',p.name) and (p/'before.jar').is_file(),'Unknown services backup: '+str(p))
            host(p,ROOT/'backups/gpu-boot-warning'/p.name)
    host(STATE,ROOT/'backups/acc')
    host(Path('/var/backups/waydroid-kernelsu'),ROOT/'backups/kernelsu',False)
    host(BASE/'digitalis-backups',ROOT/'backups/digitalis')
    for stem in ('acc-before-stock','acc-two-scenes','sf-read-proof','waydroid-acc-ui','waydroid-sf-generation'):
        for p in Path('/var/backups').glob(stem+'-*'):
            need(re.fullmatch(re.escape(stem)+r'-[A-Za-z0-9]{8}',p.name) and p.is_dir() and not p.is_symlink() and p.stat().st_uid==0,'Unknown archive: '+str(p))
            host(p,ROOT/'backups/archive'/p.name,False)

    # Only promote a known stock dependency, a verified host EGL, or the deployed Gallium.
    names=('libdxcore.so','libd3d12.so','libd3d12core.so','mesa','wsl_drivers')
    for name in names:
        src=tmp/name
        if src.exists() and not src.is_symlink():
            need(src.stat().st_uid==0 and not src.stat().st_mode&0o022,'Unsafe guest runtime source: '+str(src))
            for f in (src.iterdir() if src.is_dir() else (src,)):
                rel=f.relative_to(tmp)
                if f.is_symlink():
                    aliases={'mesa/d3d12_dri.so':'libgallium-26.0.8.so','wsl_drivers/libssl.so.1.1':'libssl.so.3'}
                    need(aliases.get(str(rel))==os.readlink(f),'Unknown guest link: '+str(f))
                    continue
                need(f.is_file() and f.stat().st_uid==0 and not f.stat().st_mode&0o022,'Unexpected guest file: '+str(f))
                if str(rel)=='mesa/libgallium-26.0.8.so':
                    need(sha(f)+'  '+f.name in (STATE/'installed.sha256').read_text().splitlines(),'Unknown Gallium')
                else:
                    ref=(OLD/'current/host/egl/libEGL.so.1' if str(rel)=='mesa/libEGL.so.1.0.0' else VENDOR/'acc-dzn'/rel)
                    need(ref.is_file() and sha(ref)==sha(f),'Guest dependency mismatch: '+str(f))
        move(src,VENDOR/'waydroid-acc/gles'/name,'/vendor/lib64/waydroid-acc/gles/'+name)
    move(VENDOR/'acc-dzn',VENDOR/'waydroid-acc/vulkan','waydroid-acc/vulkan')
    move(tmp/'home',tmp/'waydroid-acc/home','waydroid-acc/home')
    for s,d,l in ops: print(f'{s} -> {d}',flush=True)
    if not apply: return
    os.umask(0o022)
    done=[]
    try:
        for s,d,l in ops:
            d.parent.mkdir(parents=True,exist_ok=True)
            if d.is_relative_to(ROOT/'backups'): (ROOT/'backups').chmod(0o700)
            s.rename(d); done.append((s,d,l))
            if l: s.symlink_to(l)
    except BaseException:
        for s,d,l in reversed(done):
            if l and s.is_symlink() and os.readlink(s)==str(l): s.unlink()
            if not os.path.lexists(s): d.rename(s)
        raise
    print('Layout migration complete. No service was started.')

if __name__=='__main__': main()
