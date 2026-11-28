"""Re-run the bundled operator and negative controls in fresh workspaces."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys
from workspace import PROJECT, catalog, init, candidate_path


def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--out',required=True,type=Path)
    cli.add_argument('--jobs',default=2,type=int)
    opt=cli.parse_args()
    if opt.jobs<1:
        cli.error('jobs must be positive')
    dest=opt.out.resolve()
    dest.mkdir(parents=True,exist_ok=False)
    controls=PROJECT/'controls'
    jobs=[(case,case,None,False) for case in sorted(catalog()) if (PROJECT/'fixtures'/case).is_dir()]
    tested={'transpose':'transpose','prefix':'prefix','add':'add','gate':'gate-host','weight':'weight-host'}
    jobs=[(case,label,tested.get(case),bad) for case,label,_,bad in jobs]
    jobs += [('weight','weight-ztt','weight-ztt',False),('prefix','wrong-prefix','prefix',True),
             ('transpose','wrong-transpose','transpose',True)]
    def execute(task):
        case,label,control,negative=task
        w=init(case,dest/label)
        if control:
            s=(controls/(control+'.mlir')).read_text()
            if negative:
                old,new=('ame.mss.tst','ame.mss.st') if case=='transpose' else ('ame.mprefixadd.row','ame.mprefixmax.row')
                if s.count(old)!=1:
                    raise ValueError('negative control must replace exactly one operation')
                s=s.replace(old,new)
            candidate_path(w).write_text(s)
        command=[sys.executable,str(PROJECT/'ame.py'),'bench',str(w),'--hypothesis',label]
        result=subprocess.run(command,capture_output=True,text=True)
        report=json.loads(result.stdout)
        cand=report.get('variants',{}).get('candidate',{})
        passed=(report['status']=='failed' and bool(cand.get('elf_sha256')) and cand.get('mismatches',0)>0) if negative else bool(cand.get('correct')) and result.returncode==0
        return label,{'passed':passed,'expected_numeric_failure':negative,'status':report['status'],
                      'source_report':str((Path(report['directory'])/'result.json').relative_to(dest))}
    with ThreadPoolExecutor(opt.jobs) as pool:
        rows=dict(pool.map(execute,jobs))
    (dest/'summary.json').write_text(json.dumps(rows,indent=2)+'\n')
    print(json.dumps({k:v['passed'] for k,v in rows.items()}))
    return int(not all(row['passed'] for row in rows.values()))

if __name__=='__main__':
    sys.exit(main())
