"""AKO4ALL workspace layout and trusted case discovery."""
import hashlib
import json
import os
from pathlib import Path
import shlex
import shutil

PROJECT = Path(__file__).resolve().parent
FIXTURES = PROJECT/'fixtures'
LEGACY = {'gate':'gate_keep.mlir','weight':'weight_direct.mlir'}


def catalog():
    directories = [p.parent for p in FIXTURES.glob('*/fixture.json')]
    extra = os.environ.get('AME_CASES_DIR')
    if extra:
        directories += [p.parent for p in Path(extra).glob('*/fixture.json')]
    result = {}
    for path in directories:
        if path.name in result:
            raise ValueError('duplicate case name: '+path.name)
        result[path.name] = path.resolve()
    return result


def source_path(data):
    manifest=json.loads((data/'fixture.json').read_text())
    name=manifest.get('source',LEGACY.get(data.name,'baseline.mlir'))
    if Path(name).name != name:
        raise ValueError('baseline source must be a file in the case directory')
    return data/name


def fixture_signature(data):
    signature=hashlib.sha256()
    for file in sorted(p for p in data.rglob('*') if p.is_file() and p.suffix in ('.o','.c','.mlir','.json','.torch')):
        signature.update(str(file.relative_to(data)).encode()+b'\0')
        signature.update(hashlib.sha256(file.read_bytes()).digest())
    return signature.hexdigest()


def init(case, w):
    data=catalog().get(case)
    if data is None:
        data=Path(case).expanduser().resolve()
    src=source_path(data)
    raw=src.read_bytes()
    manifest=json.loads((data/'fixture.json').read_text())
    w.mkdir(parents=True,exist_ok=False)
    for name in ('source','solution','scripts','rounds'):
        (w/name).mkdir()
    (w/'source'/'baseline.mlir').write_bytes(raw)
    (w/'solution'/'kernel.mlir').write_bytes(raw)
    shutil.copyfile(data/'fixture.json',w/'source'/'fixture.json')
    (w/'candidate.mlir').symlink_to('solution/kernel.mlir')
    (w/'trajectory').symlink_to('rounds',target_is_directory=True)
    shutil.copytree(PROJECT/'knowledge',w/'knowledge')
    for name in ('HINTS.md','SKILL.md','ITERATIONS.md'):
        shutil.copyfile(PROJECT/name,w/name)
    (w/'AGENTS.md').write_text('请先阅读 SKILL.md 和 HINTS.md，再查看 source/、solution/ 和 knowledge/。\n')
    meta={'case': data.name,'baseline_sha256':hashlib.sha256(raw).hexdigest(),
          'fixture_sha256':fixture_signature(data),'backend':manifest.get('backend','engram' if data.name in LEGACY else 'ztt')}
    if data not in FIXTURES.iterdir():
        meta['data_dir']=str(data)
    (w/'case.json').write_text(json.dumps(meta,indent=2))
    command=shlex.quote(str(PROJECT/'ame.py'))
    script=w/'scripts'/'bench.sh'
    script.write_text('#!/bin/sh\nset -eu\ncd "$(dirname "$0")/.."\nexec python3 '+command+' bench . --ako-metrics --hypothesis "${1:-manual}"\n')
    script.chmod(0o755)
    (w/'RUN.md').write_text('编辑 solution/kernel.mlir，运行 bash scripts/bench.sh iter-1。\n')
    return w


def candidate_path(w):
    modern=w/'solution'/'kernel.mlir'
    return modern if modern.is_file() else w/'candidate.mlir'
