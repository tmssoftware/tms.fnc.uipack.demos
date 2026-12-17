#!/bin/bash
# clip.sh <demo> [family]: clip check of FMX + VCL at 96 and 144 PPI, About-state occlusion filtered (UIPACK= other UI Pack tree)
D="$1"; F="${2:-Theming and styles}"; R="${REPO:-E:/Delphi/tms.fnc.uipack.demos-theming-p5}"; W="C:/Users/piete/AppData/Local/Temp/claude/s/274589858761/scratchpad/dt"
cd C:/Users/piete/tms.environment-rev/workspaces/delphi/harness
rm -rf "$W/clip/$D"
python "$W/tools/clip.py" "$R/FMX/$F/$D" "$R/VCL/$F/$D" --timeout 120 --uipack "${UIPACK:-E:/Delphi/tms.fnc.uipack-theming-rev}" ${CORE:+--core "$CORE"} ${CLIPDEF:+--define "$CLIPDEF"} --out "$W/clip/$D" > "$W/clip/$D.txt" 2>&1
python "$W/gen/clipfilter.py" < "$W/clip/$D.txt"
