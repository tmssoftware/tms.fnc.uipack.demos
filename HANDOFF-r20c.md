<!-- HANDOFF-r20c.md of demos, branch work/r20c -->
# HANDOFF - lane R20c: older demos on the demo frame, part 3 (R-20)

Engine: Claude (Opus 5.5, medium). Branch `work/r20c` in `E:/Delphi/tms.fnc.uipack.demos-theming-r20c`, from -rev
531d84d. Not pushed, not merged. Hand-over material: keep this file out of the merge.

Groups: Lists, trees and boards; Master-detail; Messages and feedback; Navigation and layout; Planning and time;
Start here; Theming and styles. Recipe and scripts as lane R20a (handoff-r20a.md); this lane's copies are in the
session scratchpad `r20c/` (gen.py, util.py with block / inner / put_props, f_<demo>.py, rewire.py, check.sh,
webrun.sh <js dir> <page> <tag> [probe expression on f = Form1]).

## State

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB. Click = democheck at 96 and 144 PPI, FMX and VCL
(issues.json: no error, no clipped control). WEB run = web_run.py: page up, probe read, 0 exceptions, 0 console errors.

| Demo | Compile FMX / VCL / WEB | Click 96 + 144 | WEB run | Commit |
|---|---|---|---|---|
| TileList | ok / ok / ok | 0 errors, 0 warnings | ok, 14 tiles | e4c194d |
| ProgressBar and Rating | ok / ok / ok | 0 errors, 0 warnings | ok | b2183fb |

LCL twins keep their own LCL form, as in part 1.

## Decisions (recommended option taken, for the user to confirm)

- LCL-only rows (Kanban Board, ListBox): not moved. No Lazarus on this machine, so an LCL frame form cannot be
  compiled or run here (a check that cannot run is a failure); part 1 kept every LCL twin on its own form too.
- FNC Showcase and Theming Dashboard stay their own windows: both are complete applications with their own theme
  manager, theme selector and navigation (the Showcase hosts the theme panel the frame uses, UDemoThemes; the
  Dashboard is the reference look of DemoGuidelines.md, designed for 1440 x 1277). On the frame their theme switch
  would be doubled and their layout squeezed into the 840-wide content area.

## Findings

## Lessons

- A shared .dfm that WEB also compiles needs WEBLib.Graphics in the WEB uses as soon as it holds a `cl...` colour
  (pas2js turns the form into code).
- A plain TTMSFNCPanel used as a row in VCL needs `Header.Visible = False`, or its Align Left children are reported
  outside the parent.
