"""putpas.py <demo>: the unit written in the scratchpad (pas/<demo>.pas, LF) goes to the demo folder as UTF-8 with BOM and CRLF."""
import sys
from pathlib import Path
demo = sys.argv[1]
src = Path(__file__).resolve().parent.parent / "pas" / (demo + ".pas")
import os
dst = Path(os.environ.get("REPO", r"E:\Delphi\tms.fnc.uipack.demos-theming-p5")) / "Shared Code" / "Form Unit" / (sys.argv[2] if len(sys.argv) > 2 else "Theming and styles") / demo / "UDemo.pas"
t = src.read_text(encoding="utf-8").replace("\r\n", "\n").replace("\n", "\r\n")
dst.write_bytes(b"\xef\xbb\xbf" + t.encode("utf-8"))
print("unit", dst)
