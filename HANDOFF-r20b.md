<!-- HANDOFF-r20b.md of demos, branch work/r20b -->
# HANDOFF - lane R20b: older demos on the demo frame, part 2 (R-20)

Engine: Claude (Opus 5.5, medium). Branch `work/r20b` in `E:/Delphi/tms.fnc.uipack.demos-theming-r20b`, from -rev
531d84d. Not pushed, not merged. Hand-over material: keep this file out of the merge. Recipe and scripts as in
handoff-r20a.md (copies with the r20b paths in the session scratchpad `r20b/`: gen.py, rewire.py, check.sh, webrun.sh,
one f_<demo>.py spec per demo). No harness change was needed (demo_families.json unchanged; the r20b environment
worktree was removed unused).

## Done

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB (pas2js). Click = democheck at 96 and 144 PPI, FMX and VCL.

| Demo | Compile | Click 96 + 144 | WEB run | Commit |
|---|---|---|---|---|
| Input and editing / TrackBar | ok / ok / n/a | 0 errors, 0 warnings, no issues | n/a | 0231313 |
| Input and editing / Object Inspector | ok / ok / n/a | 0 errors, 0 warnings; info: Planner outside the preview at the smallest window | n/a | ae67551 |
| Input and editing / Memo Sources | ok / ok / ok | 0 errors; warn: Tab stays in the memo (code editor, expected); infos: open / save dialogs (closed by the walk) | ok: page up, 0 exceptions, 0 console errors | de87efa |
| DataGrid / Filtering / Filter Dialog (FireDAC) | ok / ok / n/a | 0 errors; FMX warn: filter dialog window not closed by the walk (Findings 1); warn: Tab stays in the grid | n/a | b31af2e |

Design notes: TrackBar shows track bar and range slider side by side (image skin + standard each), the options as
check boxes and combo boxes (the radio pairs did not fit the settings panel at 96 PPI). Object Inspector has the six
inspected controls on the form (none created in code), the combo picks the visible one. Memo Sources starts with three
sample sources (Pascal, JSON, HTML); open / save use TTMSFNCUtils.SelectFile / SaveFile, hidden on WEB (no file
system); WEB dproj now deploys README.md. Filter Dialog (FireDAC) opens the table at start; navigator and the unused
Expand / Collapse button dropped. LCL twins (TrackBar, Object Inspector) keep their own LCL form, as in R20a.

## Left (my groups, not started)

- Input and editing: Control Picker (M; custom TButtonEx picker content, native list box per framework, WEB form differs),
  Memo (M), Memo Language and Theme (M), PassLock (M), RichEditor (L), Pickers (LCL only: LCL frame exists
  (UDemoFrame.lfm) but no LCL demo uses it yet and Lazarus is not on this machine to compile; same decision as R20a:
  LCL twin keeps its form).
- Data binding and forms: XData Board (M; needs an XData server?).
- DataGrid / Databases: ClientDataSet (L), ClientDataSet Filtering and Sorting (L), FireDAC SQLite (M), StellarDS (L;
  cloud service, check zero live calls first).
- DataGrid / Export and print: Export without a Grid (S; needs a design for what shows on screen).
- DataGrid / Filtering: Filter Dialog (ClientDataSet) (L; same layout as the FireDAC one, f_fdfd.py is the model),
  Filter View (L), Filter View (data grid) (M).
- Graphics, HTML, PDF and printing: HotSpotImage (L), PDF BMI Calculator (L), Printing (M), SVG Images (L).
- Grids and spreadsheets: SpreadGrid (M).

## Findings

1. FMX TTMSFNCDataSetFilterDialog: the democheck walk could not close the dialog window ("window did not close after
   modal", FMTTMSFNCCustomDialogForm "Filter"); VCL closes. Probably no Escape / close handling in the FMX dialog
   form. Reproduce: Filter Dialog (FireDAC) FMX, democheck click. Control owner, not fixed here.
2. rewire.py adds README.md to the WEB deployment only when the page is index.html; Memo Sources uses Project4.html
   (patched by hand). A WEB project with another page name needs the same.

## Lessons

- The settings panel holds about 14 rows at 96 PPI with the last-action line: plan settings for that; a pair of radio
  buttons fits better as one combo box whose item text carries the label ("Step 1", "Tick mark every 5").
- A spec that copies image blocks from the original form must read them from git (`git show HEAD:<path>`): rewire.py
  removes the originals, so a rerun of the spec after rewiring fails otherwise.
- webrun.sh needs an absolute js folder (it changes into the harness folder) and the page name of the project
  (WEBSourcesDemo.html, not the TMSWebHTMLFile name).
