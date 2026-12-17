<!-- HANDOFF-r20b.md of demos, branch work/r20b -->
# HANDOFF - lane R20b: older demos on the demo frame, part 2 (R-20)

Engine: Claude (Opus 5.5, medium). Branch `work/r20b` in `E:/Delphi/tms.fnc.uipack.demos-theming-r20b`, rebased on
the -rev demos head 46acd36 (R113 merged; no conflicts). Not pushed, not merged. Hand-over material: keep this file out
of the merge. Recipe and scripts as in handoff-r20a.md (copies with the r20b paths in the session scratchpad `r20b/`:
gen.py, rewire.py, rewire2.py (projects that already use a shared UDemo), strip.py, check.sh, webrun.sh, one
f_<demo>.py spec per demo).

Harness: fmx2dfm.py fixes on branch `work/r20b` of the worktree `C:/Users/piete/tms.environment-r20b` (from
fix/revision-pass): dfdb10ce nested collections (tree nodes with values, empty `<>`), 6542041c binary data blocks
(`{ ... }`, e.g. a TClientDataSet's PersistDataPacket); unit tests in fmx2dfm_test.py (11 pass). Not merged.

## Done

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB (pas2js). Click = democheck at 96 and 144 PPI, FMX and VCL.

| Demo | Compile | Click 96 + 144 | WEB run | Commit |
|---|---|---|---|---|
| Input and editing / TrackBar | ok / ok / n/a | 0 errors, 0 warnings, no issues | n/a | 9963c22 |
| Input and editing / Object Inspector | ok / ok / n/a | 0 errors, 0 warnings; info: Planner outside the preview at the smallest window | n/a | fc616f0 |
| Input and editing / Memo Sources | ok / ok / ok | 0 errors; warn: Tab stays in the memo (code editor, expected); infos: open / save dialogs (closed by the walk) | ok: page up, 0 exceptions, 0 console errors | f39b7c8 |
| DataGrid / Filtering / Filter Dialog (FireDAC) | ok / ok / n/a | 0 errors; FMX warn: filter dialog window not closed by the walk (Findings 1); warn: Tab stays in the grid | n/a | 82850e8 |
| Input and editing / Control Picker | ok / ok / ok | 0 errors, no issues | ok, 0 exceptions | a06683b |
| Input and editing / Memo Language and Theme | ok / ok / ok | 0 errors; warn: Tab stays in the memo | ok, 0 exceptions | 3339eb3 |
| Input and editing / PassLock | ok / ok / ok | 0 errors, no issues | ok, 0 exceptions | dfeb3b6 |
| Graphics, HTML, PDF and printing / Printing | ok / ok / ok | 0 errors; warn: Tab stays in the grid (print buttons are never clicked by the walk) | ok, 24 rows | f7de643 |
| Grids and spreadsheets / SpreadGrid | ok / ok / n/a | 0 errors; FMX 144 warn: Tab stays in the sheet | n/a | f413358 |
| DataGrid / Export and print / Export without a Grid | ok / ok / ok | 0 errors; open-after-export follows the check box | ok (recheck on 46acd36: compile ok, click 0 errors / 0 warnings at 96 + 144, no export files left in the project folders) | ok, 0 exceptions, 0 console errors | dc3276b |
| DataGrid / Filtering / Filter View (data grid) | ok / n/a / n/a (FMX only) | 0 errors; warn: Tab stays in the grid | n/a | 2abe04a |
| DataGrid / Databases / FireDAC SQLite | ok / ok / n/a | 0 errors, no issues | n/a | 092dea2 |
| DataGrid / Filtering / Filter Dialog (ClientDataSet) | ok / ok / n/a | 0 errors, no issues | n/a | 98ce6ae |
| DataGrid / Databases / ClientDataSet | ok / ok / n/a | 0 errors, no issues | n/a | 1ef7edb |
| DataGrid / Databases / ClientDataSet Filtering and Sorting | ok / ok / n/a | 0 errors, no issues | n/a | 8a62098 |
| Input and editing / Memo | ok / ok / WEB keeps its old form | 0 errors; warn: Tab stays in the memo | the framed WEB form failed (Findings 4); WEB rewire reverted | 2aea2f4 |
| Graphics, HTML, PDF and printing / HotSpotImage | ok / ok / ok | 0 errors; FMX 144: editor window not closed by the walk (Findings 5); info: HelpText below the panel at the smallest window | ok, 0 exceptions, 0 console errors | 1d3b069 |

Design notes: TrackBar shows track bar and range slider side by side (image skin + standard each), the options as
check boxes and combo boxes (the radio pairs did not fit the settings panel at 96 PPI). Object Inspector has the six
inspected controls on the form (none created in code), the combo picks the visible one. Memo Sources starts with three
sample sources (Pascal, JSON, HTML); open / save use TTMSFNCUtils.SelectFile / SaveFile, hidden on WEB (no file
system); WEB dproj now deploys README.md. Filter Dialog (FireDAC) opens the table at start; navigator and the unused
Expand / Collapse button dropped. LCL twins (TrackBar, Object Inspector) keep their own LCL form, as in R20a.

## Left (my groups)

- Work in progress, NOT on work/r20b: branch `work/r20b-wip` (one commit on top of work/r20b) holds Filter View,
  XData Board, RichEditor and SVG Images. FMX compiles and clicks clean for Filter View, XData Board and RichEditor
  (RichEditor info: FormatToolBar wider than its panel at the smallest window). VCL does not load: the FMX-to-DFM
  conversion of nested sub-properties fails (Filter View `NamePanel.Header.Font.StyleExt`, XData Board
  `OrdersGrid.CellAppearance.FixedLayout.Fill.Color` xFF colours, RichEditor `EditToolBar.DisableFocusEffect`). Next
  step: take these blocks from the original VCL DFM as f_hsi.py does for the map (or teach fmx2dfm the sub-property
  forms). SVG Images compiles; its click cannot run because UBL loads the icons from `..\..\..\Shared Code\Resources\SVG`
  relative to the exe, which the democheck work folder does not have (pre-existing; needs a path from the exe folder).
- PDF BMI Calculator: not done; its UBL needs TMSFNCWidgetGauge (not in the -rev UI Pack / Core checkouts: F2613 unit
  not found on FMX, VCL and WEB, also before this change). The frame change (InitPDFLibBMI with the frame's settings
  panel and content) was written and reverted unverified.
- StellarDS (L): not started; it signs in to the cloud service (OAuth) on Connect: needs a decision on how the walk
  avoids a live sign-in before it is rebuilt.
- Memo WEB: the framed form fails on WEB (Findings 4); the WEB project keeps its own form.
- Pickers (LCL only): no Lazarus on this machine; the LCL twin keeps its form.

## Findings

1. FMX TTMSFNCDataSetFilterDialog: the democheck walk could not close the dialog window ("window did not close after
   modal", FMTTMSFNCCustomDialogForm "Filter"); VCL closes. Probably no Escape / close handling in the FMX dialog
   form. Reproduce: Filter Dialog (FireDAC) FMX, democheck click. Control owner, not fixed here.
2. rewire.py adds README.md to the WEB deployment only when the page is index.html; Memo Sources uses Project4.html
   (patched by hand). A WEB project with another page name needs the same.

3. Harness fmx2dfm.py: nested collections and binary blocks; fixed on the harness branch work/r20b (see top).
4. WEB TTMSFNCMemo in the demo frame: the page never shows the form; the only exception is in TTMSFNCMemo.Destroy
   (GetLines on a nil, from TTMSFNCWebBrowser.SetParent), so the form is destroyed after an earlier silent failure
   while it loads. Memo Sources (same control, no Lines in the form, no font) works. Not found within the time box.
5. FMX TTMSFNCHotSpotImageEditor: the walk could not close the editor window (same kind as Findings 1).

## Lessons

- Commit with a pathspec (`git commit -- <paths>`): rewire.py stages the removal of the old form files, so a plain
  commit after the next demo's rewire takes that demo's removals along (happened once, split again before the hand-over).
- fmx2dfm.py ends a `<` collection at the first `end>`: nested collections (tree view nodes with Values) break the
  DFM. The r20b copy of fmx2dfm.py counts the levels; the harness copy needs the same fix (Findings 3).
- WEB: a picker (and any control that reparents another while the form loads) needs the reparented control on the
  form itself, not in a panel that is still loading (exception in TControl.Loaded otherwise).

- The settings panel holds about 14 rows at 96 PPI with the last-action line: plan settings for that; a pair of radio
  buttons fits better as one combo box whose item text carries the label ("Step 1", "Tick mark every 5").
- FMX-only streams do not read in VCL / WEB: Icons.*.PNG / SVG, Padding.*, Font.Family, float Font.Size, TBitmap PNG
  streams (HotSpotImage pictures). strip.py drops the first ones; pictures come from the original VCL / WEB DFM.
- A WEB form that streams VCL colour and charset names (clWindowText, DEFAULT_CHARSET) needs WEBLib.Graphics in uses.
- A spec that copies image blocks from the original form must read them from git (`git show HEAD:<path>`): rewire.py
  removes the originals, so a rerun of the spec after rewiring fails otherwise.
- webrun.sh needs an absolute js folder (it changes into the harness folder) and the page name of the project
  (WEBSourcesDemo.html, not the TMSWebHTMLFile name).
