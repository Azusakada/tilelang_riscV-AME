"""Disassemble only the executable's linked matrix helper through the Ztt MC."""
from pathlib import Path
import re
import struct
import subprocess as sp

def disassemble(elf,symbol,mc):
    text=sp.check_output(["llvm-nm","-S","--defined-only",elf],text=True)
    match=re.search(r"^([0-9a-fA-F]+) ([0-9a-fA-F]+) [Tt] "+re.escape(symbol)+r"$",text,re.M)
    if not match: raise ValueError(symbol)
    address,size=[int(x,16) for x in match.groups()]
    binary=elf.read_bytes()
    assert binary[:6]==b"\x7fELF\x02\x01"
    ph=struct.unpack_from("<Q",binary,32)[0]
    entsize,num=struct.unpack_from("<HH",binary,54)
    for i in range(num):
        typ,flags,offset,va,_,filesz,_,_=struct.unpack_from("<IIQQQQQQ",binary,ph+i*entsize)
        if typ==1 and flags&1 and va<=address and address+size<=va+filesz:
            data=binary[offset+address-va:offset+address-va+size]
            break
    else: raise ValueError("No executable ELF segment for "+symbol)
    return sp.check_output([mc,"--triple=riscv64-unknown-elf",
         "--mattr=+m,+a,+f,+d,+c,+v,+boscztt,+boscztt-ame-gem5","--disassemble"],
         input=" ".join(f"0x{x:02x}" for x in data)+"\n",text=True)
