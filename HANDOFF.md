# HANDOFF lane DS (O-Demos-9, O-Demos-10)

Worktrees (branch `work/ds` each): `E:/Delphi/tms.fnc.uipack.demos-theming-ds`,
`E:/Delphi/tms.fnc.core.demos-theming-ds`, `C:/Users/piete/tms.environment-ds` (harness, from `fix/revision-pass`).

## Done
- O-Demos-9 structure: every demo folder moved with `git mv` to `<framework>/<family>/<name>` (DataGrid:
  `<framework>/DataGrid/<group>/<name>`), the shared form units to `Shared Code/Form Unit/<family>/<name>`. Family
  folder names and demo names as on board S1 / S5. The first commit of each repo is renames only (history follows
  with `git log --follow`); the path fixes (dpr unit paths, DCCReference, search paths, RcItems, run-time sample
  folders of DataGrid Import and SVG) are the next commit. `<RemoteDir>` deployment entries are unchanged.
  The six old DataGrid group projects are one `<framework>/DataGrid/DataGrid.groupproj` per framework.
- Names: words with spaces, no TMSFNC prefix, no underscores, one name on every framework (ControlPicker /
  Control Picker, the three ProgressBar and Rating spellings, Timeline CustomDrawing / Custom Drawing,
  TabSet_PageControl, the TMSFNC* Core folders, WEB/TMSFNCDataBinding, the DataGrid database folders).
  Project files keep their names (the board names none to rename); captions are DF's.
- O-Demos-10 duplicates removed: `FMX/DataGrid/Template` (Template/DataGrid stays), UI Pack `PDFLib` FMX/VCL/LCL
  (Core keeps it). Filter View: FMX DatabaseFilter is the twin of VCL Filter View (same form, same data): both are now
  `DataGrid/Filtering/Filter View`; FMX DataGridFilter is a different demo (filter view on an in-memory grid) and
  stays as `Filter View (data grid)`. Timeline Timetable stays FMX only.
- O-Demos-10 brands: invented makers everywhere (CARS.CSV with invented models, SearchList / ResponsiveList car
  lists with drawn PNG pictures instead of the car photos, TableView and Planner logos redrawn as badges with the
  initial, list / tree / planner / editor texts); Core LCL Data Binding employers invented.
- O-Demos-10 Planner TV Guide: reads `tvguide.json` (8 invented channels, one day, times in minutes after midnight)
  next to the demo on FMX, VCL, LCL; WEB loads it from the app folder (dproj deploys it). No online service.
- READMEs: one per demo folder (framework folders, form unit twin, starter) and a root README per repository, written
  by the harness `demos/demo_readmes.py` from `demos/demo_families.json` (`--check` resolves every link).
- Harness: `democheck.py` takes folders (projects at any depth) and `--only` on compile / shoot / smoke / click;
  `demonew.py --family`; `wizard/build_templates.py` finds the dashboard form in its family; DemoGuidelines and the
  demos README updated. The gate's demos step already used `rglob`.

## Results
- Project counts (gate demos step: FMX, VCL, WEB, Template .dpr): before 359 (UI Pack 301, Core 58), after 356
  (removed: FMX DataGrid/Template, FMX PDFLib, VCL PDFLib; LCL PDFLib is not compiled by the gate).
- Gate push + engine + demos, Delphi 13 (results/gate-20261215-174559 of the harness worktree tms.environment-ds):
  every step green except naming and demos, both caused here and fixed in harness 6680c88f: the demos step passed
  all project paths on one command line (WinError 206 with the longer family paths; it now passes the framework
  folders), and the brand check misread a JSON-escaped line of demo_families.json (texts now stored as lines).
- Demos step rerun (results/gate-20261215-202258): ok, 355 projects / 355 Win32 FMX+VCL+WEB targets, 0 failed.
  Before: 359 .dpr (356 gate keys); after: 356 .dpr (355 keys: WEB Chat Server is a VCL program and shares the key
  of VCL Chat Server). Brand check: 0 left in harness and both demo repositories.

## Decisions taken (recommended option)
- Shared Code keeps the `Form Unit` level (board S1: "the same tree under Shared Code/Form Unit"); Business Logic and
  Resources stay where they are (shared by many demos).
- Filter View: kept both FMX projects (different subjects), see above.

## Findings for others
- Gate demos step keys results by `<fw>/<slug>`: `WEB/Messages and feedback/Chat Server` is a VCL program and gets
  the same key as the VCL Chat Server, so one result hides the other (before the move 3 such pairs, now 1).
- `tools/brand_rename.py` (COMPANIES) does not know car makers; adding the real makers to its check would keep them out.
- Images of other older demos (NavigationPanel, TreeView, ...) were not looked at for brand pictures.

## Lessons
- A path fixer for moved projects must skip deploy targets: `<RemoteDir>` values in .dproj are not file-system paths;
  rewriting them broke 517 entries until they were restored from HEAD. Check moved paths with a resolver that
  reports missing targets before committing.
- Keep history readable: commit the moves as pure renames first (stage the old blobs at the new paths with
  `git update-index --index-info`, bytes input, `mode blob sha<TAB>path`; text-mode stdin on Windows adds CR and
  git ignores the lines), then the path fixes in a second commit.
- Demos found by folder break on the first restructure; harness scripts should search projects at any depth
  (`rglob("*.dpr")`, skipping Win32/Win64 output folders) and filter by slug or path.
- A full gate with engine + demos can queue over an hour for the engine lock when other lanes run; start it early.
