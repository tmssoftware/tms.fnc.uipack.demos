"""ctl.py <demo> [family] [--repo R]: the Controls line of the demo's READMEs, computed as demo_readmes.py does (form
files and Create calls, the subject first, the frame parts left out, at most 8), written into this demo's READMEs
only (R-54: the tool itself rewrites every README)."""
import re, sys
from collections import Counter
from pathlib import Path
a = [x for x in sys.argv[1:] if not x.startswith("--repo=")]
repo = next((x[7:] for x in sys.argv[1:] if x.startswith("--repo=")), r"E:\Delphi\tms.fnc.uipack.demos-theming-p5")
demo, fam = a[0], (a[1] if len(a) > 1 else "Theming and styles")
R = Path(repo)
FRAME = {"TTMSFNCThemeManager", "TTMSFNCThemeSelector", "TTMSFNCPanel", "TTMSFNCHTMLText", "TTMSFNCBitmapContainer"}
FORM = re.compile(r"^\s*(?:object|inherited)\s+\w+\s*:\s*(TTMSFNC\w+)", re.M)
CODE = re.compile(r"\b(TTMSFNC\w+)\.Create\(")
folders = [R / fw / fam / demo for fw in ("FMX", "VCL", "WEB", "LCL")] + [R / "Shared Code" / "Form Unit" / fam / demo]
count = Counter()
for d in folders:
    if not d.is_dir():
        continue
    for f in d.iterdir():
        ext = f.suffix.lower()
        if ext in (".fmx", ".dfm", ".lfm"):
            count.update(FORM.findall(f.read_text(encoding="utf-8", errors="replace")))
        elif ext == ".pas":
            count.update(CODE.findall(f.read_text(encoding="utf-8", errors="replace")))
subject = demo.replace(" ", "").lower()
names = sorted(count, key=lambda n: (n[7:].lower() not in subject, -count[n], n))
names = ([n for n in names if n not in FRAME] or names)[:8]
line = ", ".join(f"`{n}`" for n in names).encode()
for d in folders:
    p = d / "README.md"
    if not p.exists():
        continue
    b = p.read_bytes()
    b2 = re.sub(rb"(## Controls\r?\n\r?\n)[^\r\n]*", lambda m: m.group(1) + line, b, count=1)
    if b2 != b:
        p.write_bytes(b2); print("controls", p)
print(line.decode())
