"""hints.py <slug-part>: hints and warnings of the demo's own units in the last democheck build logs (FNC sources left out)."""
import re, sys
from pathlib import Path
root = Path(r"C:\Users\piete\AppData\Local\Temp\claude\s\274589858761\scratchpad\dt\work")
key = sys.argv[1].lower().replace(" ", "")
n = 0
for log in root.glob("*/*/*/**/build.log"):
    if key not in str(log).lower().replace(" ", "").replace("-", "").replace("_", ""):
        continue
    for line in log.read_text(encoding="utf-8", errors="replace").splitlines():
        if re.search(r"\b(Hint|Warning|HINT|WARNING)\b|\b[HW]\d{4}\b", line) and not re.search(r"TMSFNC|\\Core Source\\|\\Component Library Source\\|\\RTL\\", line):
            print(log.relative_to(root).parts[:4], line.strip()[:250]); n += 1
print(n, "demo hints / warnings")
