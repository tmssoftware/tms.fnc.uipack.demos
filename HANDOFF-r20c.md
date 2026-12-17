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
| TreeView | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | 31d628a |
| TableView | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | 31975dc |
| Planner | ok / ok / n/a | 0 errors, 0 warnings (info: the hint text lies outside the settings panel in the small window) | n/a (no WEB) | 1ff8e72 |
| Calendar and DatePicker | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | cd54ce1 |
| TabSet and PageControl | ok / ok / n/a | 0 errors; warn: Tab stays in the data grid | n/a (no WEB) | 22ab437 |
| TaskDialog | ok / ok / n/a | 0 errors; VCL 0 warnings, FMX warn: the walk cannot close the FMX task dialog window (a form of its own) | n/a (no WEB) | 491027c |
| SearchList | ok / ok / n/a | 0 errors; VCL warn: Tab stays in the car list | n/a (no WEB) | 99a3669 |
| Timeline Custom Drawing | ok / ok / ok | 0 errors, 0 warnings | ok (0 exceptions, 0 console errors) | 8581be5 |

LCL twins keep their own LCL form, as in part 1.

## Decisions (recommended option taken, for the user to confirm)

- LCL-only rows (Kanban Board, ListBox): not moved. No Lazarus on this machine, so an LCL frame form cannot be
  compiled or run here (a check that cannot run is a failure); part 1 kept every LCL twin on its own form too.
- FNC Showcase and Theming Dashboard stay their own windows: both are complete applications with their own theme
  manager, theme selector and navigation (the Showcase hosts the theme panel the frame uses, UDemoThemes; the
  Dashboard is the reference look of DemoGuidelines.md, designed for 1440 x 1277). On the frame their theme switch
  would be doubled and their layout squeezed into the 840-wide content area.

## Left (my groups), with notes

Not started: Ribbon (L; a TTMSFNCRibbonForm: the ribbon is the window's own title bar and caption, so on the frame it
would sit inside the content area; recommended: keep it its own window like the Showcase, decision for the
coordinator), TreeView Database Adapter (L), Chat Client and Chat Server (M; Indy TCP on FMX / VCL and a VCL
WebSocket server under WEB: run the click with the network actions left out), Planner Database Adapter (L), Planner TV
Guide (L), Timeline Database Adapter (M), Timeline Timetable (M, FMX only), Styles (L), Theming in Code (S, its own
theme manager vs the frame's switch).
Decided by the coordinator: FNC Showcase and Theming Dashboard stay their own windows; the LCL-only rows stay; Timeline
Custom Drawing uses the FMX design on every framework (done).

## Findings

TableView: the "Check boxes on the items" setting was dropped (Edit already shows the check boxes); the bitmap
container is linked in the form so the car logos show. Calendar and DatePicker: the right calendar's "Own colors" off
copies the left calendar's themed look (TTMSFNCTheme.ApplyTo does not undo colours set in code); the Look* colours are
no longer streamed. TaskDialog: the designer's memos became one-line edits (lists typed as "a;b;c"); the results show
as the last action. SearchList: the VCL category check list and colour dialog gave way to the FMX design (a colour
picker); the brand caption typo "Ferarri" stays in carlist.txt (data, not touched). Timeline Custom Drawing: the FMX
pictures were converted for the DFM (TPngImage stream), so VCL and WEB show the same milestones.

Database Adapter Detail: the unused LiveBindings navigator (TBindNavigator + TBindSourceDB) and the hidden
"Expand / Collapse" button were left out; the tables now open at start (they started closed before).
NavigationPanel: the Appearance / Settings sections and the walk's warnings are as in the original demo (code-built
section panels hide with the container in compact mode).

## Lessons

- rewire.py stages the removal of the old form unit (git rm): commit a demo with its paths only after all its files
  are added, or a later `git commit` takes the staged removals of the next demos along (redone here with a soft
  reset, one commit per demo).
- fmx2dfm does not take collections (`<` items with colours) or binary data (`.PNG = {`); util.fmx_props_to_dfm
  converts those lines (xFF colours to BGR, cla to cl, PNG to a TPngImage Data stream).
- A VCL TTMSFNCEdit is a TCustomEdit: AutoSize sizes it to the font; `AutoSize = False` keeps the form's height
  (seen in SearchList's column edits).

- A shared .dfm that WEB also compiles needs WEBLib.Graphics in the WEB uses as soon as it holds a `cl...` colour
  (pas2js turns the form into code).
- A plain TTMSFNCPanel used as a row in VCL needs `Header.Visible = False`, or its Align Left children are reported
  outside the parent.
- democheck click folders are named after the project file too (`<fw>-<group>-<demo>-<project>`): glob with
  `*-<demo>*` (check.sh fixed).
- A Python edit that inserts a block into a CRLF unit must write CRLF itself; git's "LF will be replaced" warning on
  commit is the sign (Timeline Positions, amended).

Scratchpad `r20c/` keeps the scripts for the next lane; its `out/` and `work/` build folders were removed.
