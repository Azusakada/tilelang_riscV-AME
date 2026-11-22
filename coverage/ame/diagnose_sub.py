"""Compare the two FP32 subtraction orders and decode register order in the measured ELFs."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import zipfile
import numpy as np

def evidence(run, guests, key, fixtures, objdump):
    case=json.loads((guests/'build.json').read_text())[key]
    elf=guests/key/'ame/kernel.elf'
    if hashlib.sha256(elf.read_bytes()).hexdigest()!=case['variants']['ame']:
        raise ValueError("ELF digest mismatch")
    dis=subprocess.check_output([objdump,'-d','--disassemble-symbols=tl_tile_sub',elf],text=True)
    words=[int(x,16) for x in re.findall(r'^\s*[a-f\d]+:\s+([a-f\d]{8})\b',dis,re.M)]
    sub,=[w for w in words if w&0x7f==0x2b and (w>>12)&7==0 and w>>25==0x18]
    result={'encoding':f'0x{sub:08x}','ms1':(sub>>15)&31,'ms2':(sub>>20)&31}
    for mode in ('scalar','ame'):
        raw=(run/key/mode/'0/guest.bin').read_bytes()
        pos=0; rows=[]
        for seed in case['seeds']:
            path=fixtures/key/str(seed)
            a,b,y=[np.fromfile(path/f'buffer-{i}.bin',dtype='<f4') for i in range(3)]
            if not np.array_equal(a-b,y): raise ValueError('fixture is not a-b')
            cycles,tiles,status,guards=struct.unpack_from('<4Q',raw,pos);pos+=32
            if not cycles or bool(tiles)!=(mode=='ame') or status or guards!=1:
                raise ValueError("invalid run status")
            v=np.frombuffer(raw,dtype='<f4',count=len(y),offset=pos);pos+=v.nbytes
            rows.append(dict(seed=seed,elements=v.size,matching_a_minus_b=int(np.sum(v==y)),
                             matching_b_minus_a=int(np.sum(v==b-a)),first_expected=float(y[0]),first_actual=float(v[0])))
        if pos!=len(raw): raise ValueError('unexpected guest bytes')
        result[mode]=rows
    result['selected_mlir_sha256']=hashlib.sha256((guests/key/'selected.mlir').read_bytes()).hexdigest()
    return result

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('archive','survey','fixtures','before-run','before-guests','after-run','after-guests','objdump','out'):
        p.add_argument('--'+name,type=Path,required=True)
    a=p.parse_args()
    s=json.loads((a.survey/'summary.json').read_text())
    node,key=next((n,k) for n,k in s['cases'].items() if '[SubFwdKernel-' in n)
    with zipfile.ZipFile(a.archive) as z:
        script=gzip.decompress(z.read('tir/'+key+'.tir.py.gz')).decode()
    if hashlib.sha256(script.encode()).hexdigest()!=key: raise ValueError("TIR hash mismatch")
    expression=next(line.strip() for line in script.splitlines() if '] - ' in line)
    structured=(a.survey/key/'structured.mlir').read_text()
    mlir=next(line.strip() for line in structured.splitlines() if 'arith.subf' in line)
    before=evidence(a.before_run,a.before_guests,key,a.fixtures,a.objdump)
    after=evidence(a.after_run,a.after_guests,key,a.fixtures,a.objdump)
    if before['selected_mlir_sha256']!=after['selected_mlir_sha256']: raise ValueError('different selected programs')
    for row in before['scalar']+after['scalar']+after['ame']:
        if row['matching_a_minus_b']!=row['elements']: raise ValueError('forward order failed')
    if any(row['matching_b_minus_a']!=row['elements'] or row['matching_a_minus_b']==row['elements'] for row in before['ame']):
        raise ValueError('counterexample does not isolate the operand order')
    if (before['ms1'],before['ms2'])!=(after['ms2'],after['ms1']): raise ValueError('register fields did not swap')
    a.out.write_text(json.dumps(dict(case=node,tir_sha256=key,tir=expression,structured_op=mlir,
                                     pre_fix=before,post_fix=after),indent=2)+'\n')
if __name__=='__main__':
    main()
