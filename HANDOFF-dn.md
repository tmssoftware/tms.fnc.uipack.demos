# HANDOFF - lane DN: the "Navigation and layout" demos on the demo frame (R-20, O-Demos-1)

Engine: Claude (Terra, Fable). Branch `work/demos-nav` in `E:/Delphi/tms.fnc.uipack.demos-theming-p1`, from
origin/work/revision 7d00eb2. Not pushed, not merged. This file is hand-over material: keep it out of the merge.

## What the job is (said back)

Each of the twelve demos below is rebuilt as the Knob pilot: the form file starts with `inherited Form1: TForm1`, the
settings are children of `SettingsPanel`, the subject children of `DemoContent`, the unit is
`class(TDemoFrameForm)` with published fields, event handlers and sample data only; `UDemoLayout` is gone from the
unit and the FMX / VCL / WEB projects. Done per demo = form (FMX + DFM), unit, three projects, README, compile
FMX + VCL (win32, win64) + WEB, clip check FMX + VCL at 96 and 144 PPI, one commit.

Files per demo (only these): `Shared Code/Form Unit/Navigation and layout/<demo>/UDemo.pas|fmx|dfm|README.md`,
`FMX|VCL/Navigation and layout/<demo>/Demo.dpr|dproj|README.md`,
`WEB/Navigation and layout/<demo>/TMSWeb_FNC*.dpr|dproj|README.md`.

## State

| Demo | State | Commit | Compile FMX / VCL (win32, win64) / WEB | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|---|
| Breadcrumb | done | this commit | ok / ok / ok | 24 windows, 0 clipped |
| CardPanel | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| Divider | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| GroupBox and Expander | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| HeaderControl | done | this commit | ok / ok / ok | 24 windows, 0 clipped (table wider than its window: Orders cut at the edge on purpose) |
| MenuBar | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| PageSlider | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| ScrollBox | done | this commit | ok / ok / ok | 24 windows, 0 clipped (tiles scrolled out of the box report as cut by the surface: expected) |
| SplitView | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| StackPanel and FlowPanel | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| Stepper | done | this commit | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| ToolBar Family | done | this commit | ok / ok / no WEB project | 24 windows, 0 clipped, 0 drawn text that does not fit; FMX and VCL only (no WEB rich editor) |

## How a demo is made here

1. A generator script per demo (scratchpad, not kept: the form files are the source) writes `UDemo.fmx` with plain
   numbers computed from the alignment; `harness/demos/frame/fmx2dfm.py` makes `UDemo.dfm` and the float form.
2. The projects: `UDemoLayout` replaced by `UDemoThemes` + `UDemoFrame` in the `.dpr` and `.dproj` (the Knob
   projects are the pattern); WEB also deploys `README.md`.
3. README: `demo_readmes.py --uipack <worktree>`; only the "Controls" line of this demo's four READMEs is kept (the
   Core demos checkout is read only for this lane, so the tool cannot resolve the Core links: every other README it
   rewrote is restored).
4. Checks: `democheck.py compile` (win32, win64, WEB) through `heavy.py`, and DF's clip check (`frame/clip.py`):
   it starts the FMX and VCL builds on the hidden desktop at 96 and 144 PPI, so it also proves that the form file
   loads (every property exists). The About states of VCL list the content texts the pane covers: occlusion.

## Intended differences against the old demos

- Every demo: the event log of the settings panel is now the frame's "Last action" line (one line, the last event).
- The header description is one line (about 90 characters fit): longer ones are shortened; the README keeps the
  full text.
- Breadcrumb: the narrow breadcrumb gets its segments as items in the form (`Path` is not published); the keyboard
  note says "F4 or Ctrl+L edits the path" (the old text said F2, which the control does not handle).

- HeaderControl: the wide table is wider than its window on purpose (OffsetX scroll); the clip check names 'Orders' cut at the edge.
- MenuBar: the four drop-down menus are still built from sample data, now in FormCreate (the form file has `OnCreate = FormCreate`);
  the bar and its four items are in the form.
- PageSlider: the pages are containers in the form (`Pages` = four empty items and four `TTMSFNCPageSliderContainer` children with `PageIndex`);
  page content sits below the 40 px header and above the 40 px footer (stack margins 48), which the old code let overlap.
- ScrollBox, SplitView, Stepper, StackPanel and FlowPanel: all controls are in the form (16 fields with captions, 24 tiles, 14 chips); only the
  chips of the Add button are created in code. ScrollBox keeps its 'Position' text in the settings (state, not an event).
- ToolBar Family: the Highlight and Picture pickers lost their Text (it never fitted, see Findings); the dock is two rows high (editor bars, then
  the bar with the pickers); the font pickers take their selection in FormCreate (see Findings).

## Findings

- TTMSFNCToolBarFontNamePicker / TTMSFNCToolBarFontSizePicker: `SelectedFontName = 'Segoe UI'` / `SelectedFontSize = 11` in the form file make the
  FMX form hang at load (the demo never shows, no error, 3 minutes). Same values set after the load, in code, work. Repro: add the two lines to the
  pickers of ToolBar Family's CustomBar in UDemo.fmx.
- TTMSFNCToolBarColorPicker / TTMSFNCToolBarBitmapPicker with a `Text`: the clip check reports the text with a negative width ('Picture' in -23, ends in
  an ellipsis, VCL 96 and 144 PPI): the text area is smaller than the picker's own swatch and arrow at any width given. Repro: Text = 'Picture' on the picker.
- TTMSFNCRichEditor: the sample text of ToolBar Family shows at about 7 px with orange and blue marks on VCL (the font bar says 8 pt); the editor keeps
  its content outside the form file, so the demo sets it in FormCreate. Not investigated.

## Lessons

- `demo_readmes.py` without `--core` drops the links to the Core demos from every family list, and with `--core` it
  writes into the Core demos checkout: a lane that owns one family needs a `--only <family>` switch (candidate for
  the harness).
- `git show HEAD:<file>` gives LF for a file that is CRLF in the working tree (autocrlf): compare and rewrite with
  the line ends normalised.

- A form that has code in FormCreate needs `OnCreate = FormCreate` in the form file: the compile does not notice a missing hookup (MenuBar went in
  without it and was caught in the ToolBar Family screenshot, then fixed in its own commit). The generator now has `Form(..., on_create=True)`.
- Controls that arrange their children (dock panel, tool bars, scroll box, stack panel) need the children's real sizes in the form file; the
  one clip-check screenshot of a PNG (the tool writes them next to the JSON) is the quickest way to see a dock or a tool bar overflow.
- `clip.py` waits 180 s for a window that never closes: a form that hangs on load costs three minutes; a 45 s copy (`tools/clip45.py`) finds
  which property hangs by bisecting the form.

## Tools (lane DN, scratchpad `.../scratchpad/dn/gen`, not kept)

`gen/formlib.py` (form writer), `gen/gen_<demo>.py`, `putpas.py`, `wire.py` (projects), `readme.py`, `check.sh` (compile), `clip2.sh` (clip check), `commit.sh`; clip check needs `probe/DFClip.pas` beside `clip.py` (copy of the DF HANDOFF-tools in `.../scratchpad/clipt`).
Pattern per demo: generator script -> UDemo.fmx -> `fmx2dfm.py` (dfm and `--floats`) -> install -> compile -> clip -> commit.
