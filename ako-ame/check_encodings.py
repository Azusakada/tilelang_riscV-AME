"""Cross-check the local encoder with the upstream LLVM MC expected bytes."""
import json
from pathlib import Path
import re
from ztt_lower import SPEC, encode

def check():
    case=Path(__file__).with_name('controls')/'boscztt-valid.s'
    entries=re.findall(r'^([a-z][a-z0-9.]+)([^\n]*)\n# ASM: [^\n]+\n# ENC-SAME: encoding: \[([^\]]+)\]',case.read_text(),re.M)
    checked={}
    for name,args,expected in entries:
        registers=[({'x':'scalar','acc':'acc','m':'matrix'}[bank],int(number))
                   for bank,number in re.findall(r'(acc|m|x)(\d+)',args)]
        result=encode(SPEC[name],registers).to_bytes(4,'little')
        if result!=bytes(int(x,16) for x in expected.split(',')):
            raise ValueError(f'{name}: encoding mismatch')
        checked[name]=result.hex()
    if set(checked)!=set(SPEC):
        raise ValueError('incomplete MC coverage')
    return checked

if __name__=='__main__':
    print(json.dumps(check(),indent=2))
