"""Scratch driver of lane DF: builds a demo with DFClip.pas + UProbeDpi linked in, runs it on the hidden desktop at
each PPI (exe copied into <project>/Win32/DFClip so the README is found, removed afterwards), then clip_check.py."""
import argparse, os, shutil, subprocess, sys, types
from pathlib import Path

HARNESS = Path(r"C:\Users\piete\tms.environment-rev\workspaces\delphi\harness")
sys.path.insert(0, str(HARNESS / "demos")); sys.path.insert(0, str(HARNESS / "tools"))
import democheck, heavy, hidden_desktop  # noqa

ap = argparse.ArgumentParser()
ap.add_argument("projects", nargs="+")
ap.add_argument("--ppi", nargs="+", type=int, default=[96, 144])
ap.add_argument("--out", required=True)
ap.add_argument("--define", default="")
ap.add_argument("--timeout", type=int, default=180)
ap.add_argument("--core", default=r"E:\Delphi\tms.fnc.core-theming-rev")
ap.add_argument("--uipack", default=r"E:\Delphi\tms.fnc.uipack-theming-rev")
ap.add_argument("--extras", default=r"E:\Delphi\tms.fnc.uipack.extras-theming-rev")
a = ap.parse_args()
src = Path(a.extras) / "UnitTesting" / "TMS FNC Theming" / "src"
here = Path(__file__).resolve().parent
args = types.SimpleNamespace(core=a.core, uipack=a.uipack,
                             overlay=None, extra=None, work=str(Path(a.out) / "work"))
folders = []
for p in democheck.find_projects(a.projects):
    proj = democheck.Project(p)
    fw = proj.fw.upper()
    with heavy.slot("compile"):
        b = democheck.build_native(args, proj, "win32", "13", defines=[f"THEMING_{fw}"] + ([a.define] if a.define else []),
                                   extra_units=[("UProbeDrawnText", src / "UProbeDrawnText.pas"), ("UProbeDpi", src / "UProbeDpi.pas"),
                                                ("DFClip", here / "probe" / "DFClip.pas")], tag="clip")
    if not b["ok"]:
        print(proj.slug, fw, "build FAILED", b.get("errors")); continue
    run_dir = proj.dir / "Win32" / "DFClip"
    run_dir.mkdir(parents=True, exist_ok=True)
    exe = run_dir / Path(b["exe"]).name
    shutil.copy2(b["exe"], exe)
    try:
        for ppi in a.ppi:
            out = Path(a.out) / f"{proj.fw}-{proj.slug}-{ppi}"
            shutil.rmtree(out, ignore_errors=True); out.mkdir(parents=True)
            env = dict(os.environ, PROBE_PPI=str(ppi), PROBE_PPI_WINDOW="1", PROBE_DRAWN="1", DFCLIP_OUT=str(out))
            with heavy.slot("run"):
                try:
                    code = hidden_desktop.run([str(exe)], timeout=a.timeout, cwd=str(run_dir), env=env)
                except subprocess.TimeoutExpired:
                    code = "TIMEOUT"
            err = (out / "error.txt").read_text() if (out / "error.txt").exists() else ""
            print(proj.fw, proj.slug, ppi, "exit", code, "files", len(list(out.glob("*.json"))), err)
            folders.append(str(out))
    finally:
        shutil.rmtree(run_dir, ignore_errors=True)
        if not any(run_dir.parent.iterdir()):
            run_dir.parent.rmdir()
r = subprocess.run([sys.executable, "-I", str(HARNESS / "tools" / "clip_check.py"), *folders, "--drawn", "fail",
                    "--report", str(Path(a.out) / "clip.json")], capture_output=True, text=True)
print(r.stdout[-6000:], r.stderr[-2000:], "clip exit", r.returncode)
