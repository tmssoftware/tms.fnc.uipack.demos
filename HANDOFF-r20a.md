# HANDOFF - lane R20a: older demos on the demo frame, part 1 (R-20)

Engine: Claude (Opus 5.5, medium). Branch `work/r20a` in `E:/Delphi/tms.fnc.uipack.demos-theming-r20a`, from the local
-rev head f0a1c3c. Not pushed, not merged. Hand-over material: keep this file out of the merge.

## (a) App Shell (work/df a4f9967)

Already finished on -rev by lane DD (9c0a9d9, "R-20 App Shell: designer-built on the demo frame", with an audit of the
a4f9967 WIP in HANDOFF-dd.md). work/df is recorded as merged with `-s ours` (commit on this branch), so the coordinator
can delete branch work/df and worktree `tms.fnc.uipack.demos-theming-df` after this merge. Verified on this branch:
compile FMX / VCL win32 + win64 / WEB ok; democheck click FMX + VCL at 96 and 144: 0 errors (VCL one `info`: the toast
control outside its parent, the toast pop-up); WEB run: page up, 0 exceptions, 0 console errors.

## Recipe used (per demo)

Scripts in the session scratchpad `r20a/` (temporary; kept until the coordinator has read this, not needed to merge): `gen.py` (FMX form
from a settings spec, then `fmx2dfm.py` for the DFM and `--floats`), `f_<demo>.py` (the spec per demo),
`rewire.py <fw project dirs>` (the per-framework .dpr / .dproj point to UDemoThemes, UDemoFrame and the shared
`Shared Code/Form Unit/<same path>/UDemo.pas`, FMX / VCL define in Base, WEB README deployed; `git rm` of the old form
unit), `check.sh <tag> <rel paths>` (democheck compile FMX / VCL win32 + win64 / WEB, click FMX + VCL at 96 / 144,
prints issues.json), `webrun.sh <js dir> <page> <tag>` (web_run.py: page up, grid row count, 0 exceptions; CARS.CSV
and README.md copied next to the page as the IDE deploy does). READMEs: `demo_readmes.py --only <demo>`.
Project file names stay as they were (Merging.dpr ...); the data files (CARS.CSV) stay in the project folders.

## State

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB (pas2js). Click = democheck at 96 and 144 PPI, FMX and VCL,
issues.json: no error, no clipped control. WEB run = web_run.py: page up, grid row count read, 0 exceptions, 0 console
errors. "Tab stays in the grid" is the grid keeping Tab for cell navigation (expected). `shell execute` infos are the
export buttons opening their file; the PDF / XLS "open afterwards" settings are off by default.

| Demo | Compile FMX / VCL / WEB | Click 96 + 144 (FMX, VCL) | WEB run | Commit |
|---|---|---|---|---|
| App Shell (verify) | ok / ok / ok | 0 errors | ok | (DD 9c0a9d9) |
| DataGrid Merging | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 113 rows | 68991bd |
| DataGrid Sorting, Grouping | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 113 / 153 rows | b688d88 |
| DataGrid Filtering | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 153 rows | dd4f99c |
| DataGrid Filter Row | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 154 rows | 344357d |
| DataGrid Editing | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 113 rows | 2ebbc41 |
| DataGrid Conditional Formatting | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 28 rows | a7a61e8 |
| (the five CSV demos: CARS.CSV by its exact name) | ok / ok / ok | - | ok | 0209bc0 |
| DataGrid Renderer Source | ok / ok / ok | 0 errors (after the FormDestroy fix, see Findings) | ok, 4 rows | fe0a9b6 |
| DataGrid Grid in Grid | ok / ok / ok | 0 errors; warn: Tab stays in the grid; warn: HTML editor window left open by the click walk | ok, 71 rows | 62a4b78 |
| DataGrid Multi-Column Grouping, Visual Grouping | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 1332 rows each | 2c062cf |
| DataGrid XLS Export | ok / ok / n/a | 0 errors; warn: Tab stays in the grid | n/a (no WEB) | bdaf3d7 |
| DataGrid PDF Export | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 24 rows | 4d8b449 |
| DataGrid Cell Controls | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 24 rows | 612791c |
| DataGrid AutoFill | ok / ok / ok | 0 errors; warn: Tab stays in the grid | ok, 20 rows | e6f8fd1 |
| SignatureCapture | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | db149bc |
| ListEditor | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | bbd7e48 |
| ResponsiveList | ok / ok / n/a | 0 errors, 0 warnings | n/a (no WEB) | 654e9e7 |

LCL twins (SignatureCapture, ListEditor, ResponsiveList) keep their own LCL form (LCL parity: no new features).

## (b) Inventory: demos still off the frame (at f0a1c3c)

Lines = longest form unit of the demo / longest form file. Size: S about 20 min, M 30-45 min, L 1 h or more (form
files with large streamed images or code-built screens). "(LCL only)": FMX / VCL / WEB are on the frame, only the LCL
twin is not. FNC Showcase is the frame's own host (uses UDemoThemes), not a frame demo: leave it.

| Demo | Frameworks | Lines | Size / state |
|---|---|---|---|
| Data binding and forms / XData Board | FMX, VCL | 51 / 2046 | M |
| DataGrid / Basics / AutoFill | FMX, VCL, WEB | 224 / 727 | done (this branch) |
| DataGrid / Basics / Cell Controls | FMX, VCL, WEB | 163 / 718 | done (this branch) |
| DataGrid / Basics / Conditional Formatting | FMX, VCL, WEB | 229 / 78 | done (this branch) |
| DataGrid / Basics / Grouping | FMX, VCL, WEB | 109 / 393 | done (this branch) |
| DataGrid / Basics / Merging | FMX, VCL, WEB | 78 / 392 | done (this branch) |
| DataGrid / Basics / Multi-Column Grouping | FMX, VCL, WEB | 224 / 642 | done (this branch) |
| DataGrid / Basics / Renderer Source | FMX, VCL, WEB | 275 / 160 | done (this branch) |
| DataGrid / Basics / Sorting | FMX, VCL, WEB | 63 / 736 | done (this branch) |
| DataGrid / Basics / Visual Grouping | FMX, VCL, WEB | 240 / 806 | done (this branch) |
| DataGrid / Databases / ClientDataSet | FMX, VCL | 131 / 35557 | L |
| DataGrid / Databases / ClientDataSet Filtering and Sorting | FMX, VCL | 195 / 35331 | L |
| DataGrid / Databases / FireDAC SQLite | FMX, VCL | 192 / 336 | M |
| DataGrid / Databases / StellarDS | FMX, VCL | 357 / 1354 | L |
| DataGrid / Editing and import / Editing | FMX, VCL, WEB | 127 / 651 | done (this branch) |
| DataGrid / Export and print / Export without a Grid | FMX, VCL, WEB | 103 / 179 | S |
| DataGrid / Export and print / PDF Export | FMX, VCL, WEB | 157 / 845 | done (this branch) |
| DataGrid / Export and print / XLS Export | FMX, VCL | 97 / 466 | done (this branch) |
| DataGrid / Filtering / Filter Dialog (ClientDataSet) | FMX, VCL | 133 / 35444 | L |
| DataGrid / Filtering / Filter Dialog (FireDAC) | FMX, VCL | 91 / 519 | S |
| DataGrid / Filtering / Filter Row | FMX, VCL, WEB | 163 / 349 | done (this branch) |
| DataGrid / Filtering / Filter View | FMX, VCL | 221 / 2547 | L |
| DataGrid / Filtering / Filter View (data grid) | FMX | 146 / 1333 | M |
| DataGrid / Filtering / Filtering | FMX, VCL, WEB | 123 / 431 | done (this branch) |
| DataGrid / Master-detail / Grid in Grid | FMX, VCL, WEB | 224 / 601 | done (this branch) |
| Graphics, HTML, PDF and printing / HotSpotImage | FMX, VCL, WEB, LCL | 262 / 9188 | L |
| Graphics, HTML, PDF and printing / PDF BMI Calculator | FMX, VCL, WEB | 98 / 79 | L (screen built in code in Business Logic UBL.pas, 640 lines) |
| Graphics, HTML, PDF and printing / Printing | FMX, VCL, WEB, LCL | 124 / 809 | M |
| Graphics, HTML, PDF and printing / SVG Images | FMX, VCL, WEB, LCL | 98 / 79 | L (screen built in code in Business Logic UBL.pas, 640 lines) |
| Grids and spreadsheets / SpreadGrid | FMX, VCL, LCL | 202 / 303 | M |
| Input and editing / Control Picker | FMX, VCL, WEB, LCL | 138 / 556 | M |
| Input and editing / Memo | FMX, VCL, WEB | 245 / 2382 | M |
| Input and editing / Memo Language and Theme | FMX, VCL, WEB | 188 / 222 | M |
| Input and editing / Memo Sources | FMX, VCL, WEB | 88 / 389 | S |
| Input and editing / Object Inspector | FMX, VCL, LCL | 108 / 1158 | M |
| Input and editing / PassLock | FMX, VCL, WEB, LCL | 257 / 543 | M |
| Input and editing / Pickers | FMX (framed), VCL (framed), WEB (framed), LCL | 405 / 1062 | S (LCL only) |
| Input and editing / RichEditor | FMX, VCL, LCL | 399 / 319 | L |
| Input and editing / SignatureCapture | FMX, VCL, LCL | 93 / 355 | done (this branch) |
| Input and editing / TrackBar | FMX, VCL, LCL | 175 / 728 | M |
| Lists, trees and boards / Kanban Board | FMX (framed), VCL (framed), WEB (framed), LCL | 640 / 576 | S (LCL only) |
| Lists, trees and boards / ListBox | FMX (framed), VCL (framed), WEB (framed), LCL | 408 / 295 | S (LCL only) |
| Lists, trees and boards / ListEditor | FMX, VCL, LCL | 69 / 434 | done (this branch) |
| Lists, trees and boards / ResponsiveList | FMX, VCL, LCL | 66 / 155 | done (this branch) |
| Lists, trees and boards / SearchList | FMX, VCL, LCL | 264 / 474 | M |
| Lists, trees and boards / TableView | FMX, VCL, LCL | 200 / 18199 | L |
| Lists, trees and boards / TileList | FMX, VCL, WEB | 159 / 914 | M |
| Lists, trees and boards / TreeView | FMX, VCL, LCL | 343 / 1953 | L |
| Lists, trees and boards / TreeView Database Adapter | FMX, VCL, WEB | 560 / 77 | L |
| Master-detail / Database Adapter Detail | FMX, VCL | 100 / 611 | M |
| Messages and feedback / Chat Client | FMX, VCL, WEB | 161 / 315 | M |
| Messages and feedback / Chat Server | FMX, VCL, WEB | 189 / 109 | M |
| Messages and feedback / ProgressBar and Rating | FMX, VCL, WEB, LCL | 137 / 974 | M |
| Messages and feedback / TaskDialog | FMX, VCL, LCL | 347 / 775 | L |
| Navigation and layout / NavigationPanel | FMX, VCL, LCL | 160 / 1441 | M |
| Navigation and layout / Ribbon | FMX, VCL, LCL | 542 / 2533 | L |
| Navigation and layout / TabSet and PageControl | FMX, VCL, LCL | 57 / 8955 | L |
| Planning and time / Calendar and DatePicker | FMX, VCL, LCL | 420 / 881 | L |
| Planning and time / Planner | FMX, VCL, LCL | 376 / 1989 | L |
| Planning and time / Planner Database Adapter | FMX, VCL, WEB, LCL | 446 / 5900 | L |
| Planning and time / Planner TV Guide | FMX, VCL, WEB, LCL | 339 / 575 | L |
| Planning and time / Timeline Custom Drawing | FMX, VCL, WEB | 198 / 2178 | M |
| Planning and time / Timeline Database Adapter | FMX, VCL | 194 / 239 | M |
| Planning and time / Timeline Positions | FMX, VCL, WEB | 159 / 1044 | M |
| Planning and time / Timeline Timetable | FMX | 283 / 550 | M |
| Start here / FNC Showcase | FMX, VCL | 1357 / 3559 | L |
| Start here / Theming Dashboard | FMX, VCL, WEB | 566 / 4358 | L |
| Theming and styles / Styles | FMX, VCL | 508 / 13 | L |
| Theming and styles / Theming in Code | FMX, VCL | 123 / 514 | S |

Left after this run (51 rows, "(LCL only)" rows excluded): every row above not marked "done". Simplest next, by size:
Filter Dialog (FireDAC), Export without a Grid, Memo Sources, Theming in Code (S, each with a caveat below), then the M
rows. Skipped this run, with the reason:
- Export without a Grid: the buttons open the exported files in external applications; needs a design for what the
  demo shows on screen.
- Theming in Code: has its own theme manager and custom themes, which conflict with the frame's theme switch; needs a
  decision on how the frame hosts a demo about theming.
- Memo Sources: open dialogs plus the WEB memo; Filter Dialog (FireDAC): FireDAC plus a modal dialog.
- PDF BMI Calculator, SVG Images: not S as first estimated: their screen is built in code in a Business Logic unit.

## Findings

1. TTMSFNCDataGrid does not let go of its RendererSource when that component is freed first: the converted Renderer
   Source demo (two TTMSFNCDataGridRendererSource components on the form) raised an access violation on close until the
   demo cleared `Grid.RendererSource` in FormDestroy. A grid fix (FreeNotification / Notification opRemove for
   RendererSource) belongs to the DataGrid owner; the demo works around it.
2. Harness `fmx2dfm.py`: TAlphaColor names inside collection items (`Color = claTeal`, `SelectedColor`, `Pen.Color`)
   stay `cla...` in the DFM (VCL needs `cl...`), and `--floats` turns integer margins of collection items
   (TResponsiveCondition.Margins) into floats, which FMX cannot read (EReadError at start). Both handled in the demo
   specs; a fix in fmx2dfm would save the next lane the hunt.
3. democheck click runs the demo in its project folder: export buttons leave Export.pdf, gridexport.pdf, demo.png /
   demo.txt there and rewrite the tracked FMX gridexport.xls. Removed / restored before each commit; check
   `git status` after a click run of an export demo.
4. The original WEB AutoFill letter test used `TTMSFNCUtils.AlphaCharSet` (also upper case) with lower-case
   arithmetic; the shared form uses one lower-case test for all frameworks.

## Lessons

- A DataGrid form file shared with WEB needs `WEBLib.TMSFNCDataGridRenderer` (gsmCellRange) and
  `WEBLib.TMSFNCDataGridData` (data enums) in the uses clause: pas2js turns the form file into code.
- democheck compile empties the WEB build folder: copy the deploy files (CARS.CSV, train.csv, README.md) next to the
  page again before every web_run, or the grid comes up empty.
- FMX TTMSFNCEdit streams OnChangeTracking, VCL / WEB OnChange: generate the FMX form, then rename in the DFM.
- Components whose images are streamed per framework (bitmap containers, ClearSig images, list items with pictures):
  copy each framework's own block from the original form into the generated FMX and DFM, do not convert.
- The brief named -rev head 7d00eb2; the local head was f0a1c3c, and App Shell was already finished there by lane DD.
