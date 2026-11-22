"""Regression controls for comparisons that could silently pick the wrong binary."""
import json
from pathlib import Path
import os
import runpy
import shutil
import sys
import tempfile
import unittest
from unittest.mock import patch

from select_fastest import select, reference_checker

HERE = Path(__file__).resolve().parent
ARCHIVE = HERE.parents[1] / "outputs/Engram-Ztt"
EVIDENCE = ARCHIVE / "evidence"
ORACLE = reference_checker(ARCHIVE / "src/offline_check.py")


class Ranking(unittest.TestCase):
    def test_actual_wrong_arithmetic_is_excluded(self):
        wrong = EVIDENCE / "weight-wrong-add/run"
        result = select(EVIDENCE/"weight-auto/run", [wrong], ORACLE)
        trial = result["trials"][str(wrong)]
        self.assertEqual(trial["outside_tolerance"], 1024)
        self.assertEqual(trial["excluded"], "numerical check failed")

    def test_models_and_numerical_contract(self):
        baseline = EVIDENCE/"forward-auto/run"
        hand = EVIDENCE/"forward-hand/run"
        atomic = EVIDENCE/"backward-auto/run"
        other = EVIDENCE/"forward-copy-once/run"
        loose = select(baseline,[hand,other,atomic],ORACLE)
        strict = select(baseline,[hand,other,atomic],ORACLE,exact=True)
        self.assertEqual(loose["winner"],str(hand))
        self.assertEqual(strict["winner"],str(other))
        self.assertIn("not the MinorCPU",strict["trials"][str(atomic)]["excluded"])
        self.assertGreater(strict["trials"][str(hand)]["different_from_cpu"],0)

    def test_incomparable_or_damaged_run(self):
        baseline = EVIDENCE/"forward-auto/run"
        candidate = EVIDENCE/"forward-copy-once"
        for fault, reason in (("input","different files"),("config","different config"),
                              ("elf","build manifest"),("products","product count"),
                              ("truncated","truncated output"),("launch","launch manifest")):
            with self.subTest(fault=fault), tempfile.TemporaryDirectory() as temp:
                case = Path(temp) / "candidate"
                shutil.copytree(candidate,case)
                run = case / "run"
                if fault in ("input","elf"):
                    f = case / ("buf0.bin" if fault=="input" else "kernel.elf")
                    data = bytearray(f.read_bytes())
                    data[0] ^= 1
                    f.write_bytes(data)
                elif fault=="config":
                    f = run/"m5/config.ini"
                    lines = f.read_text().splitlines()
                    i = next(i for i,s in enumerate(lines) if s.startswith("clock="))
                    lines[i]="clock="+str(1+int(lines[i].split("=")[1]))
                    f.write_text("\n".join(lines)+"\n")
                elif fault=="products":
                    f=run/"guest.txt"
                    f.write_text(f.read_text().replace("products 2048","products 1"))
                elif fault=="truncated":
                    f=run/"actual.bin"
                    f.write_bytes(f.read_bytes()[:-1])
                else:
                    (run/"build-inputs.sha256").write_text("0"*64+"  kernel.elf\n")
                ranked = select(baseline,[run],ORACLE,exact=True)
                self.assertEqual(ranked["winner"],str(baseline))
                self.assertIn(reason,ranked["trials"][str(run)]["excluded"])

    def test_inline_requested_variant_reaches_compiler(self):
        for mode in ("io","separate"):
            with self.subTest(mode=mode), tempfile.TemporaryDirectory() as tmp:
                area = Path(tmp)
                archive = area/"Engram-Ztt"
                fake = area/"scripts"
                fake.mkdir()
                entry = fake/"io_case.py"
                for name in ("io_case.py","inline_io.py"):
                    shutil.copy(HERE/name,fake/name)
                (archive/"src").mkdir(parents=True)
                shutil.copy(ARCHIVE/"src/build.sh",archive/"src/build.sh")
                (archive/"ir").mkdir()
                for suffix in ("auto","cpu"):
                    (archive/"ir"/f"forward-{suffix}.ll").write_text(suffix)
                with patch.dict(os.environ,ENGRAM_HOME=str(area)), patch.object(sys,"argv",[str(entry),"forward","raw",mode,"1"]), patch("subprocess.run") as run:
                    runpy.run_path(str(entry),run_name="__main__")
                build, simulate = [call.args[0] for call in run.call_args_list]
                self.assertEqual(build[2:],["forward","1",mode])
                recipe = build[1].read_text()
                self.assertEqual(" -fintegrated-as visible-io.ll " in recipe,mode=="io")
                self.assertEqual(simulate[-1],"forward-1-"+mode)


if __name__=="__main__":
    unittest.main()
