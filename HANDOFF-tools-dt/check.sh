#!/bin/bash
# check.sh <demo> [family]: compile FMX + VCL (win32, win64) and WEB of one demo; prints the hints / warnings of demo files
D="$1"; F="${2:-Theming and styles}"; R="${REPO:-E:/Delphi/tms.fnc.uipack.demos-theming-p5}"; W="C:/Users/piete/AppData/Local/Temp/claude/s/274589858761/scratchpad/dt"
cd C:/Users/piete/tms.environment-rev/workspaces/delphi/harness
P=()
for fw in FMX VCL WEB; do [ -d "$R/$fw/$F/$D" ] && P+=("$R/$fw/$F/$D"); done
python -I tools/heavy.py python -I demos/democheck.py --core E:/Delphi/tms.fnc.core-theming-rev --uipack E:/Delphi/tms.fnc.uipack-theming-rev --work "$W/work" --out "$W/out" compile "${P[@]}" --platforms win32 win64 2>&1 | tail -30
python "C:/Users/piete/AppData/Local/Temp/claude/s/274589858761/scratchpad/dt/gen/hints.py" "$D"
