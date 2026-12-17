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
| Timeline Positions | ok / ok / ok | 0 errors, 0 warnings | ok | 4e462f5 |
| NavigationPanel | ok / ok / n/a | 0 errors; warn: the code-built section panels lie outside the collapsed container in compact mode (the walk switches compact mode on), Tab stays in the grid | n/a (no WEB) | 1cfd852 |
| Database Adapter Detail | ok / ok / n/a | 0 errors, 0 warnings (info: shell execute Export.pdf, the export button) | n/a (no WEB) | cbc93da |

LCL twins keep their own LCL form, as in part 1.

## Decisions (recommended option taken, for the user to confirm)

- LCL-only rows (Kanban Board, ListBox): not moved. No Lazarus on this machine, so an LCL frame form cannot be
  compiled or run here (a check that cannot run is a failure); part 1 kept every LCL twin on its own form too.
- FNC Showcase and Theming Dashboard stay their own windows: both are complete applications with their own theme
  manager, theme selector and navigation (the Showcase hosts the theme panel the frame uses, UDemoThemes; the
  Dashboard is the reference look of DemoGuidelines.md, designed for 1440 x 1277). On the frame their theme switch
  would be doubled and their layout squeezed into the 840-wide content area.

## Left (my groups), with notes

Not started: SearchList (M; two lists side by side, data files in the project folder, VCL code uses TColor), TableView
(L), TreeView (L), TreeView Database Adapter (L), Chat Client and Chat Server (M; Indy TCP
on FMX / VCL and a VCL WebSocket server under WEB: the click walk would open listening ports, firewall prompt risk:
run with the server off and the Connect button not clicked, or exclude from the walk), TaskDialog (L), Ribbon (L),
TabSet and PageControl (L), Calendar and DatePicker (L), Planner (L), Planner Database Adapter (L), Planner TV Guide
(L), Timeline Database Adapter (M), Timeline Timetable (M, FMX only), Styles (L), Theming in Code (S, needs the
decision part 1 named: its own theme manager vs the frame's switch).
Timeline Custom Drawing (M): the FMX demo and the VCL / WEB demo are two different demos (other data, other drawing
code: FMX draws coloured circles with images, VCL / WEB rectangles with years and long texts); one shared form needs a
choice of one design first (recommended: the FMX design, it is the newer one).

## Findings

Database Adapter Detail: the unused LiveBindings navigator (TBindNavigator + TBindSourceDB) and the hidden
"Expand / Collapse" button were left out; the tables now open at start (they started closed before).
NavigationPanel: the Appearance / Settings sections and the walk's warnings are as in the original demo (code-built
section panels hide with the container in compact mode).

## Lessons

- A shared .dfm that WEB also compiles needs WEBLib.Graphics in the WEB uses as soon as it holds a `cl...` colour
  (pas2js turns the form into code).
- A plain TTMSFNCPanel used as a row in VCL needs `Header.Visible = False`, or its Align Left children are reported
  outside the parent.
- democheck click folders are named after the project file too (`<fw>-<group>-<demo>-<project>`): glob with
  `*-<demo>*` (check.sh fixed).
- A Python edit that inserts a block into a CRLF unit must write CRLF itself; git's "LF will be replaced" warning on
  commit is the sign (Timeline Positions, amended).

Scratchpad `r20c/` keeps the scripts for the next lane; its `out/` and `work/` build folders were removed.
