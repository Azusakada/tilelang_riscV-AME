"""Run fresh bare-metal guests and rank correct variants using guest kernel cycles."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import shlex
import struct
import subprocess
import threading
import shutil
import tempfile

import numpy as np

MODES=("scalar","ame","reuse")
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def verify(path, fixtures, case, key, mode):
    data=(path/'guest.bin').read_bytes()
    pos=0
    rows=[]
    for seed in case['seeds']:
        fdir=fixtures/key/str(seed)
        info=json.loads((fdir/'fixture.json').read_text())
        cycles,tiles,status,guards=struct.unpack_from('<4Q',data,pos)
        pos+=32
        if not cycles or (tiles>0)!=(mode!='scalar') or status or guards!=1:
            raise ValueError(f"seed {seed}: {cycles=} {tiles=} {status=} {guards=}")
        errors=[]
        for i,b in enumerate(info['buffers']):
            reference=fdir/f'buffer-{i}.bin'
            if digest(reference)!=b['sha256']: raise ValueError("changed fixture")
            if b['role']!='output': continue
            dt={'torch.float16':'<f2','torch.float32':'<f4'}[b['dtype']]
            expected=np.fromfile(reference,dtype=dt)
            actual=np.frombuffer(data,dtype=dt,count=expected.size,offset=pos)
            pos+=actual.nbytes
            close=np.isclose(actual.astype('f8'),expected.astype('f8'),atol=info['atol'],rtol=info['rtol'])
            if not np.all(close):
                j=int(np.flatnonzero(~close)[0])
                raise ValueError(f"seed {seed} output {i}, element {j}: got {actual[j]}, expected {expected[j]}")
            errors.append(float(np.abs(actual.astype('f8')-expected.astype('f8')).max()))
        rows.append(dict(seed=seed,cycles=cycles,tiles=tiles,max_abs_errors=errors))
    if pos!=len(data): raise ValueError("unexpected guest payload length")
    stats=(path/'m5/stats.txt').read_text()
    counters=re.findall(r'^system\.cpu\.commitStats0\.committedInstType::(Matrix(?:Mov|OP)?)\s+(\d+)',stats,re.M)
    if {name for name,_ in counters}!={'Matrix','MatrixMov','MatrixOP'} or len(counters)!=3:
        raise ValueError("missing or ambiguous committed instruction counters")
    matrix=sum(int(value) for _,value in counters)
    if (matrix>0)!=(mode!='scalar'): raise ValueError(f"unexpected committed matrix instruction count {matrix}")
    return {'seeds':rows,'committed_matrix_instructions':matrix}

def simulate(gem5,config,cfg,elf,d,timeout=1200):
    # Filename lengths in the semihosted argv affect the guest stack address.
    # Give every variant equal-length guest arguments, independent of --out.
    with tempfile.TemporaryDirectory(prefix="tl-ame-") as tmp:
        stage = Path(tmp).resolve()
        image = stage/"program.elf"
        output = stage/"guest.bin"
        image.symlink_to(elf.resolve())
        cmd = [gem5.resolve(), "-d", d/"m5", config.resolve(), *cfg,
               "--cmd="+shlex.join([str(image), str(output)])]
        with (d/"gem5.log").open("w") as log, subprocess.Popen(
                cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True) as sim:
            watchdog = threading.Timer(timeout, sim.kill)
            watchdog.start()
            try:
                for line in sim.stdout:
                    log.write(line)
                    if "badaddr_responder accessed" in line or log.tell() > 4_000_000:
                        sim.kill()
                        raise ValueError("unexpected simulator memory access or excessive logging: "+line.strip())
                if sim.wait() != 0:
                    raise ValueError(f"gem5 exited with {sim.returncode}")
            finally:
                watchdog.cancel()
        shutil.move(output, d/"guest.bin")


def main():
    p=argparse.ArgumentParser(description=__doc__)
    for n in ('guests','fixtures','gem5','config','out'):
        p.add_argument('--'+n,type=Path,required=True)
    p.add_argument('--repeats',type=int,default=2)
    p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--match',default='.')
    args=p.parse_args()
    if args.repeats<1 or args.jobs<1: p.error("positive jobs and repeats required")
    out=args.out.resolve()
    out.mkdir(exist_ok=False,parents=True)
    cases=json.loads((args.guests/'build.json').read_text())
    cfg=['--cpu=minor','--matrix-op-lat=16','--vector-op-lat=6']
    origin={'gem5_sha256':digest(args.gem5),'config_sha256':digest(args.config),'options':cfg}
    tasks=[(k,m,r) for k,c in cases.items() if re.search(args.match,c['test']) for m in MODES for r in range(args.repeats)]
    if not tasks: p.error("no matching guests")
    def run(task):
        key,mode,repeat=task
        d=out/key/mode/str(repeat)
        d.mkdir(parents=True)
        elf=(args.guests/key/mode/'kernel.elf').resolve()
        if digest(elf)!=cases[key]['variants'][mode]: raise ValueError("changed ELF")
        row={'key':key,'mode':mode,'repeat':repeat}
        try:
            simulate(args.gem5,args.config,cfg,elf,d)
            row.update(verify(d,args.fixtures,cases[key],key,mode),status='ok')
        except (ValueError, OSError, subprocess.SubprocessError, struct.error) as e:
            row.update(status='failed',error=str(e))
        (d/'result.json').write_text(json.dumps(row,indent=2)+'\n')
        print(key[:8],mode,repeat,row['status'],row.get('error',''),flush=True)
        return row
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows=list(pool.map(run,tasks))
    ranks={}
    for key,case in cases.items():
        runs=[r for r in rows if r['key']==key]
        if not runs: continue
        result={'test':case['test'],'comparable':False}
        if all(r['status']=='ok' for r in runs):
            measurements={m:[tuple(s['cycles'] for s in r['seeds']) for r in runs if r['mode']==m] for m in MODES}
            reproduced=args.repeats>=2 and all(len(set(values))==1 for values in measurements.values())
            if reproduced:
                base=measurements['ame'][0]; reuse=measurements['reuse'][0]
                result.update(comparable=True,cycles={m:v[0] for m,v in measurements.items()},
                              reuse_speedup_over_ame=[b/o for b,o in zip(base,reuse)],
                              best_by_sum=min(MODES,key=lambda m:sum(measurements[m][0])))
        ranks[key]=result
    (out/'summary.json').write_text(json.dumps({'origin':origin,'measurements':rows,'comparisons':ranks},indent=2)+'\n')
    if any(r['status']!='ok' for r in rows): raise SystemExit(1)

if __name__=='__main__':
    main()
