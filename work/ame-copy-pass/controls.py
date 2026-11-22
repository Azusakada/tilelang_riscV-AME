"""Differential executable tests for the MLIR pass; original and rewritten code run on SG2044."""
import ctypes as C
import json
import os
from pathlib import Path
import re
import subprocess as sp

root=Path(__file__).resolve().parent
out=root/"build/controls"
out.mkdir(parents=True,exist_ok=True)
# Element 0 is initialized to 7, separate scratch to 11. All four elements
# are initialized; the checksum detects changes made to any touched lane.
head="""
  %z = arith.constant 0 : index
  %one = arith.constant 1 : index
  %two = arith.constant 2 : index
  %four = arith.constant 4 : index
  %seven = arith.constant 7 : i32
  %eleven = arith.constant 11 : i32
  %src = memref.alloca() : memref<4xi32>
  %dst = memref.alloca() : memref<4xi32>
  scf.for %i = %z to %four step %one {
    %idx = arith.index_cast %i : index to i32
    %v = arith.addi %idx, %seven : i32
    memref.store %v, %src[%i] : memref<4xi32>
    memref.store %eleven, %dst[%i] : memref<4xi32>
  }
"""
tail="""
  %zero = arith.constant 0 : i32
  %answer = scf.for %i = %z to %four step %one iter_args(%a = %zero) -> (i32) {
    %v = memref.load %dst[%i] : memref<4xi32>
    %mult = arith.constant 17 : i32
    %p = arith.muli %a, %mult : i32
    %s = arith.addi %p, %v : i32
    scf.yield %s : i32
  }
  return %answer : i32
"""
basic='%v = memref.load %src[%z] : memref<4xi32>\n    memref.store %v, %dst[%z] : memref<4xi32>'
loop=lambda body: 'scf.for %lane = %lo to %hi step %step {\n    '+body+'\n  }'
fixtures={
 "dynamic_positive":(True,loop(basic)),
 "whole_tile":(True,loop('memref.copy %src, %dst : memref<4xi32> to memref<4xi32>')),
 "varying_input":(False,loop(basic.replace('%src[%z]','%src[%lane]'))),
 "varying_output":(False,loop(basic.replace('%dst[%z]','%dst[%lane]'))),
 "accumulation":(False,loop('%v = memref.load %dst[%z] : memref<4xi32>\n    %p = arith.addi %v, %seven : i32\n    memref.store %p, %dst[%z] : memref<4xi32>')),
 "aliased_view":(False,'''%alias = memref.subview %dst[0] [4] [1] : memref<4xi32> to memref<4xi32, strided<[1]>>
  '''+loop('%v = memref.load %alias[%z] : memref<4xi32, strided<[1]>>\n    %p = arith.addi %v, %seven : i32\n    memref.store %p, %dst[%z] : memref<4xi32>')),
 "opaque_call":(False,loop(basic+'\n    func.call @bump(%dst) : (memref<4xi32>) -> ()')),
 "non_temporal":(False,loop(basic.replace('memref.load %src[%z] : memref<4xi32>',
     '"memref.load"(%src,%z) <{nontemporal = true}> : (memref<4xi32>, index) -> i32'))),
}
bump='''func.func private @bump(%m: memref<4xi32>) {
  %index = arith.constant 1 : index
  %v = memref.load %m[%index] : memref<4xi32>
  %c = arith.constant 1 : i32
  %w = arith.addi %v, %c : i32
  memref.store %w, %m[%index] : memref<4xi32>
  return
}'''
def f(name,code):return 'func.func @'+name+'(%lo: index, %hi: index, %step: index) -> i32 {\n'+head+code+tail+'}\n'
# Separate function arguments may be views of the same storage.
alias='''func.func @external_alias(%a: memref<4xi32>, %b: memref<4xi32>) {
  %z = arith.constant 0 : index
  %end = arith.constant 4 : index
  %s = arith.constant 1 : index
  %one = arith.constant 1 : i32
  scf.for %i = %z to %end step %s {
    %v = memref.load %a[%z] : memref<4xi32>
    %n = arith.addi %v, %one : i32
    memref.store %n, %b[%z] : memref<4xi32>
  }
  return
}'''
alias_driver=f('overlapping_call','func.call @external_alias(%dst,%dst) : (memref<4xi32>,memref<4xi32>) -> ()\n')
before=out/'original.mlir';after=out/'optimized.mlir'
before.write_text('module {\n'+bump+'\n'+alias+'\n'+alias_driver+''.join(f(n,b) for n,(_,b) in fixtures.items())+'}\n')
p=sp.run(['mlir-opt','--load-pass-plugin='+str(root/'build/copy-pass.so'),
        '--pass-pipeline=builtin.module(func.func(tilelang-dedup-copies))',before,'-o',after],capture_output=True,text=True)
if p.returncode:raise RuntimeError(p.stderr)
(out/'remarks.log').write_text(p.stderr)
ir=after.read_text()
for name,(expected,_) in fixtures.items():
    block=ir.split('func.func @'+name+'(',1)[1].split('\n  }',1)[0]
    assert (block.count('scf.for')==2)==expected,(name,block)
assert 'scf.for' in ir.split('func.func @external_alias(',1)[1].split('\n  }',1)[0]
libs=[]
for file in [before,after]:
    dialect=file.with_suffix('.llvm.mlir');ll=file.with_suffix('.ll');so=file.with_suffix('.so')
    sp.run(['mlir-opt',file,'--convert-scf-to-cf','--expand-strided-metadata','--lower-affine','--convert-arith-to-llvm',
            '--convert-func-to-llvm','--finalize-memref-to-llvm','--convert-cf-to-llvm','--reconcile-unrealized-casts','-o',dialect],check=True)
    sp.run(['mlir-translate','--mlir-to-llvmir',dialect,'-o',ll],check=True)
    sp.run(['clang','--gcc-toolchain=/opt/gcc-14','-O2','-shared','-fPIC',ll,'-o',so],check=True)
    libs.append(C.CDLL(str(so)))
results={}
for name in [*fixtures,'overlapping_call']:
    vals=[]
    for bounds in [(0,0,1),(3,1,1),(0,1,1),(0,4,1),(1,4,2)]:
        pair=[]
        for lib in libs:
            method=getattr(lib,name);method.argtypes=[C.c_int64]*3;method.restype=C.c_int32
            pair.append(method(*bounds))
        assert pair[0]==pair[1],(name,bounds,pair)
        vals.append(pair[1])
    results[name]=vals
assert results['dynamic_positive'][0]!=results['dynamic_positive'][2]
assert results['accumulation'][2]!=results['accumulation'][3]
assert results['overlapping_call'][0]==((15*17+11)*17+11)*17+11
(out/'checks.json').write_text(json.dumps(results,indent=2)+'\n')
print('Compiled and executed',len(results),'entry points on',len(vals),'loop bounds. Original and optimized outputs agree.')
