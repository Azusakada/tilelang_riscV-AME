"""Index captured after-pass snapshots and write adjacent text diffs for Agent review."""
from collections import Counter
import difflib
import hashlib
import json
from pathlib import Path
import re

root = Path(__file__).resolve().parent
evidence = root / "results"
manifest = json.loads((evidence / "sha256.json").read_text())
for path, digest in manifest.items():
    assert hashlib.sha256((evidence / path).read_bytes()).hexdigest() == digest, path
analysis = root / "trace_analysis"
analysis.mkdir(exist_ok=True)
cases = []
for case in sorted(evidence.glob("test_*")):
    if not case.is_dir():
        continue
    previous = None
    previous_name = None
    events = []
    for seq, path in enumerate(sorted((case / "tir_passes").glob("*.py"))):
        text = path.read_text()
        event = {
            "sequence": seq, "event": "after_pass", "pass_name": path.stem.split("_", 1)[1],
            "path": str(path.relative_to(root)), "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
            "lines": len(text.splitlines()), "text_changed_from_previous_event": None if previous is None else text != previous,
        }
        if previous is not None and text != previous:
            out = analysis / case.name
            out.mkdir(exist_ok=True)
            diff_path = out / (path.stem + ".diff")
            diff_path.write_text("".join(difflib.unified_diff(previous.splitlines(True), text.splitlines(True), fromfile=previous_name, tofile=path.name)))
            event["text_diff"] = str(diff_path.relative_to(root))
        events.append(event)
        previous, previous_name = text, path.name
    mlir = case / "02_structured.mlir"
    counts = Counter(re.findall(r"\b((?:linalg|scf|arith|memref|math|func|vector|cf)\.[A-Za-z_]\w*)\b", mlir.read_text()))
    cases.append({
        "case": case.name, "events": events,
        "final_snapshot_equals_artifact_device_mod": previous == (case / "01_lowered_tir.py").read_text(),
        "mlir": str(mlir.relative_to(root)), "mlir_text_operation_mentions": dict(sorted(counts.items())),
        "counting_note": "Textual operation-name counts, not a parsed MLIR proof. Identical text is recorded without claiming every unchanged pass is unnecessary.",
    })
payload = {"verified_original_sha256_files": len(manifest), "capture_contract": "Original TIR + all 16 observed TVM after-pass events per compilation + first emitted MLIR. Cross-IR emission is a separate boundary; no claim to capture uninstrumented internal microsteps.", "cases": cases}
(root / "trace_index.json").write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n")
print(f"Verified {len(manifest)} evidence files; indexed {len(cases)} traces.")
