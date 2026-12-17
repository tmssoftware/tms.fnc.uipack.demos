<!-- HANDOFF-r20d.md of demos, branch work/r20d -->
# HANDOFF - lane R20d: R-20 rest (Filter View, XData Board, RichEditor, SVG Images), R-118 Memo WEB, walk fix

Engine: Claude (Opus 5.5, medium). Not pushed, not merged. Keep this file out of the merge.

## Branches (all `work/r20d`, from the -rev heads)

| Repo | Worktree | Commits |
|---|---|---|
| demos | `E:/Delphi/tms.fnc.uipack.demos-theming-r20d` | 864b1b6 Filter View, 5a0f4ee XData Board, 96b4d50 RichEditor, b9064c4 SVG Images, cbb2ba8 Memo WEB, + this file |
| UI Pack | `E:/Delphi/tms.fnc.uipack-theming-r20d` | 4b62a566 ComboBox + Memo (FMX master + VCL / WEB / LCL copies, history lines) |
| Extras | `E:/Delphi/tms.fnc.uipack.extras-theming-r20d` | 58f4517b WEB form file test (web/dfmload): combo box item index |
| harness | `C:/Users/piete/tms.environment-r20d` (from fix/revision-pass) | 18079d98 democheck run copy keeps shared resources, 8e374ca3 DemoShot modal close, 25b5f334 dfmload check |

Merge order: UI Pack before the demos (the framed WEB Memo needs the ComboBox fix: without it LookChange reads an
empty combo text at FormCreate). Branch work/r20b-wip is deleted (its content is in the first four demo commits).

## Done

Compile = D13 FMX win32 + win64 / VCL win32 + win64 / WEB. Click = democheck at 96 and 144, FMX and VCL.

| Demo | Compile | Click 96 + 144 | WEB run |
|---|---|---|---|
| DataGrid / Filtering / Filter View (data set) | ok | 0 errors; warn: Tab stays in the grid | n/a |
| Data binding and forms / XData Board | ok | 0 errors, no issues | n/a |
| Input and editing / RichEditor | ok | 0 errors; info: FormatToolBar wider than its panel at the smallest window | n/a |
| Graphics, HTML, PDF and printing / SVG Images | ok / ok / ok | 0 errors, no issues | page up, 0 exceptions, 0 console errors |
| Input and editing / Memo (WEB now framed) | ok / ok / ok | 0 errors; warn: Tab stays in the memo | page up, 0 exceptions, 0 console errors |
| Graphics, HTML, PDF and printing / HotSpotImage (walk recheck) | ok | 0 errors; FMX 144 editor window no longer reported | - |

- VCL forms: the blocks the FMX-to-DFM conversion cannot carry come from the original VCL DFM (scratch helper
  vclswap.py): XData Board OrdersGrid + TasksBoard whole; RichEditor tool bars, ruler, editor, PDF / print IO;
  Filter View NamePanel Header.*, Footer.*, ButtonsAppearance.* (FMX PNG streams, StyleExt).
- SVG Images: democheck's run copy now keeps the project's place below the repository root next to a copy of
  `Shared Code/Resources` (the run copy lacked it); UBL expands the icon folder to a full path (the relative form
  passed the file name length limit in the deep run folder).
- R-118 cause: on WEB TTMSFNCComboBox lost the ItemIndex of the form file (the list is not built yet when it is
  read), so the Memo demo's LookChange did StrToInt('') in FormCreate; pas2js then freed the half-made form and
  TTMSFNCMemo.Destroy raised (Lines after FLines was freed, from TTMSFNCWebBrowser.SetParent), which replaced the
  first exception. Fixes: ComboBox.Loaded selects the streamed index on WEB (no events); Memo Begin/EndUpdate skip
  the lines once freed. Test: web/dfmload (Extras page + harness run.py) fails before (-1, '') and passes after
  (22/22). Gate push steps api, docs, packages, web, lcl, copies: all ok.
- Walk: B12's change is in the Extras interaction walk (ThemingInteraction.dpr), not in democheck's DemoShot, so it
  did not cover this. The editor did close (its modal loop ends when the watchdog returns); DemoShot no longer
  reports a modal form whose modal result is set.

## Left

- PDF BMI Calculator and StellarDS stay as they are (brief).
- versionhistory.txt lines (coordinator): `Fixed : Issue with ItemIndex and Text of the form file not selected in
  TMS WEB Core in TTMSFNCComboBox`; `Fixed : Issue with an exception while TTMSFNCMemo is freed in TMS WEB Core`.

## Findings

1. democheck click runs the exe from a per-DPI copy outside the repository: the frame's README lookup (FolderWith
   from the exe folder) never finds the README there ("This demo has no README next to its project" in the About
   pane of every click run). Harness owner.
2. democheck's WEB build does not deploy the project's `<None>` files (SVG Images' icons, README.md): the WEB run
   proves the page and controls, not the loaded icons.
3. fmx2dfm.py converts colours and StyleExt only on top-level lines; inside collections (xFF colours, cla names,
   DisableFocusEffect, FMX PNG streams) it writes FMX values. Blocks from the original VCL DFM are the workaround.

## Lessons

- A WEB form that fails while it is made shows nothing: pas2js frees it and an exception in a destructor replaces
  the first one. Recreate the form in an eval with try / catch (`TForm1.$create('Create$5', ['body', ref])`) to read
  the real exception.
- A WEB-only product difference shows up only in a WEB run: a form-file value read back in FormCreate is worth a
  check in web/dfmload.
