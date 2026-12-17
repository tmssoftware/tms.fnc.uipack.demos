# HANDOFF - lane DT: the "Theming and styles" demos, the Core demo forms, the LCL and Core WEB frames (R-20, R-64)

Engine: Claude (Terra, Opus 5.5 / medium). Branch `work/demos-theming` in `E:/Delphi/tms.fnc.uipack.demos-theming-p5`
(from 9c86ba7) and `E:/Delphi/tms.fnc.core.demos-theming-dt` (from fa9a2a3). Not pushed, not merged. Hand-over
material: keep this file out of the merge.

Recipe per demo: as HANDOFF-dn.md (lane DN): form (FMX + DFM) from a generator script, unit, FMX / VCL / WEB projects,
the README Controls line (computed as demo_readmes.py does, written into this demo's READMEs only, R-54), compile
FMX + VCL (win32, win64) + WEB with 0 hints / warnings from demo units, clip check FMX + VCL at 96 and 144 PPI, one
commit.

## State

| Item | State | Compile FMX / VCL (win32, win64) / WEB | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|
| R-64 About pane 'Also see' line (UI Pack frame) | done | via Repeater: ok / ok / ok, 0 hints | Repeater 24 windows, 0 clipped (DL saw the Also-see line clipped) |
| Theme Pickers | in progress | ok / ok / ok, 0 hints | |
| Theme Studio | open | | |
| Brand Studio | open | | |
| Surface Materials | open | | |
| Core: Styles Manager, Theme Your Own Control, DataLink CSV and JSON, AI Menu Studio | open | | |
| Core frame R-64, Core WEB frame | open | | |
| LCL frame: zero hints | open | | |
| demodesign tool | open | | |

## Findings

## Lessons

- A property that is public but not published (`TTMSFNCSwitch.Checked`; use `State = ssOn`) in a form file stops
  the load with an error dialog: on the hidden desktop that looks like a hang (clip.py times out). Check that a
  property is published before writing it into a form file.
