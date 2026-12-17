"""fields.py <demo> [family]: the field declarations of the components of a demo's UDemo.fmx (not the inherited ones)."""
import re, sys
from pathlib import Path
fam = sys.argv[2] if len(sys.argv) > 2 else "Theming and styles"
p = Path(r"E:\Delphi\tms.fnc.uipack.demos-theming-p5\Shared Code\Form Unit") / fam / sys.argv[1] / "UDemo.fmx"
for m in re.finditer(r"^\s*object (\w+): (\w+)", p.read_text(encoding="utf-8"), re.M):
    print(f"    {m.group(1)}: {m.group(2)};")
