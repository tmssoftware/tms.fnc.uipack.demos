<!-- HANDOFF-r20b.md of demos, branch work/r20b -->
# HANDOFF - lane R20b: older demos on the demo frame, part 2 (R-20)

Engine: Claude (Opus 5.5, medium). Branch `work/r20b` in `E:/Delphi/tms.fnc.uipack.demos-theming-r20b`, from -rev
531d84d. Not pushed, not merged. Hand-over material: keep this file out of the merge. Recipe and scripts as in
handoff-r20a.md (copies with the r20b paths in the session scratchpad `r20b/`: gen.py, rewire.py, check.sh, webrun.sh,
one f_<demo>.py spec per demo, fmx2dfm.py with nested collections). No harness change was needed (demo_families.json unchanged; the r20b environment
worktree was removed unused).

## Done

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB (pas2js). Click = democheck at 96 and 144 PPI, FMX and VCL.

| Demo | Compile | Click 96 + 144 | WEB run | Commit |
|---|---|---|---|---|
| Input and editing / TrackBar | ok / ok / n/a | 0 errors, 0 warnings, no issues | n/a | 0231313 |
| Input and editing / Object Inspector | ok / ok / n/a | 0 errors, 0 warnings; info: Planner outside the preview at the smallest window | n/a | ae67551 |
| Input and editing / Memo Sources | ok / ok / ok | 0 errors; warn: Tab stays in the memo (code editor, expected); infos: open / save dialogs (closed by the walk) | ok: page up, 0 exceptions, 0 console errors | de87efa |
| DataGrid / Filtering / Filter Dialog (FireDAC) | ok / ok / n/a | 0 errors; FMX warn: filter dialog window not closed by the walk (Findings 1); warn: Tab stays in the grid | n/a | b31af2e |
| Input and editing / Control Picker | ok / ok / ok | 0 errors, no issues | ok, 0 exceptions | b589774 |
| Input and editing / Memo Language and Theme | ok / ok / ok | 0 errors; warn: Tab stays in the memo | ok, 0 exceptions | 97ccea6 |
| Input and editing / PassLock | ok / ok / ok | 0 errors, no issues | ok, 0 exceptions | ec7cb5b |
| Graphics, HTML, PDF and printing / Printing | ok / ok / ok | 0 errors; warn: Tab stays in the grid (print buttons are never clicked by the walk) | ok, 24 rows | 825da63 |
| Grids and spreadsheets / SpreadGrid | ok / ok / n/a | 0 errors; FMX 144 warn: Tab stays in the sheet | n/a | b004762 |
| DataGrid / Export and print / Export without a Grid | ok / ok / ok (first run) | 0 errors (first run); fix after it: open-after-export follows the check box (was on: CSV / HTML opened) | NOT RUN: the recheck failed to build in the -rev UI Pack (DataGridMasterDetail.pas(4345) ShowCount undeclared, R113 merge vs Core) | e488099 |

Design notes: TrackBar shows track bar and range slider side by side (image skin + standard each), the options as
check boxes and combo boxes (the radio pairs did not fit the settings panel at 96 PPI). Object Inspector has the six
inspected controls on the form (none created in code), the combo picks the visible one. Memo Sources starts with three
sample sources (Pascal, JSON, HTML); open / save use TTMSFNCUtils.SelectFile / SaveFile, hidden on WEB (no file
system); WEB dproj now deploys README.md. Filter Dialog (FireDAC) opens the table at start; navigator and the unused
Expand / Collapse button dropped. LCL twins (TrackBar, Object Inspector) keep their own LCL form, as in R20a.

## Left (my groups, not started)

- To finish: Export without a Grid: rerun check.sh (FMX / VCL / WEB) + one WEB run (page WEB `NonVisualDataExport.html`,
  copy train.csv and README.md next to it) once the -rev Core and UI Pack build together again.
- Input and editing: Memo (M; three pages with tool bars and images), RichEditor (L), Pickers (LCL only: no Lazarus on
  this machine; the LCL twin keeps its form).
- Data binding and forms: XData Board (M).
- DataGrid / Databases: ClientDataSet (L), ClientDataSet Filtering and Sorting (L), FireDAC SQLite (M), StellarDS (L;
  cloud service, check zero live calls first).
- DataGrid / Filtering: Filter Dialog (ClientDataSet) (L; f_fdfd.py is the model), Filter View (L), Filter View (data
  grid) (M).
- Graphics, HTML, PDF and printing: HotSpotImage (L), PDF BMI Calculator (L), SVG Images (L).

## Findings

1. FMX TTMSFNCDataSetFilterDialog: the democheck walk could not close the dialog window ("window did not close after
   modal", FMTTMSFNCCustomDialogForm "Filter"); VCL closes. Probably no Escape / close handling in the FMX dialog
   form. Reproduce: Filter Dialog (FireDAC) FMX, democheck click. Control owner, not fixed here.
2. rewire.py adds README.md to the WEB deployment only when the page is index.html; Memo Sources uses Project4.html
   (patched by hand). A WEB project with another page name needs the same.

3. Harness fmx2dfm.py: nested collections (Nodes = < ... Values = < ... end> ...) end at the first `end>`; fix: count
   the `<` / `>` levels (as in the scratchpad copy r20b/fmx2dfm.py, two lines).

## Lessons

- Commit with a pathspec (`git commit -- <paths>`): rewire.py stages the removal of the old form files, so a plain
  commit after the next demo's rewire takes that demo's removals along (happened once, split again before the hand-over).
- fmx2dfm.py ends a `<` collection at the first `end>`: nested collections (tree view nodes with Values) break the
  DFM. The r20b copy of fmx2dfm.py counts the levels; the harness copy needs the same fix (Findings 3).
- WEB: a picker (and any control that reparents another while the form loads) needs the reparented control on the
  form itself, not in a panel that is still loading (exception in TControl.Loaded otherwise).

- The settings panel holds about 14 rows at 96 PPI with the last-action line: plan settings for that; a pair of radio
  buttons fits better as one combo box whose item text carries the label ("Step 1", "Tick mark every 5").
- A spec that copies image blocks from the original form must read them from git (`git show HEAD:<path>`): rewire.py
  removes the originals, so a rerun of the spec after rewiring fails otherwise.
- webrun.sh needs an absolute js folder (it changes into the harness folder) and the page name of the project
  (WEBSourcesDemo.html, not the TMSWebHTMLFile name).
