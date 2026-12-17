# HANDOFF - lane DT: the "Theming and styles" demos, the Core demo forms, the LCL and Core WEB frames (R-20, R-64)

Engine: Claude (Terra, Opus 5.5 / medium). Branch `work/demos-theming` in `E:/Delphi/tms.fnc.uipack.demos-theming-p5`
(from 9c86ba7) and `E:/Delphi/tms.fnc.core.demos-theming-dt` (from fa9a2a3). Not pushed, not merged. Hand-over
material: keep this file out of the merge.

Recipe per demo: as HANDOFF-dn.md (lane DN): form (FMX + DFM) from a generator script, unit, FMX / VCL / WEB projects,
the README Controls line (computed as demo_readmes.py does, written into this demo's READMEs only, R-54), compile
FMX + VCL (win32, win64) + WEB with 0 hints / warnings from demo units, clip check FMX + VCL at 96 and 144 PPI, one
commit. Compiled against Core / UI Pack -rev (UI Pack 1f10d05 after the R-49 revert).

## State

| Item | State | Compile FMX / VCL (win32, win64) / WEB | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|
| R-64 About pane 'Also see' line (UI Pack frame) | done 1db3e52 | via Repeater: ok / ok / ok, 0 hints | Repeater 24 windows, 0 clipped |
| Theme Pickers | done 7c09a49 | ok / ok / ok, 0 hints | 24 windows, 0 clipped; About-state occlusion only |
| Theme Studio | done d349be1 | ok / ok / ok, 0 hints | 24 windows, 0 clipped; About-state occlusion only |
| Brand Studio | done 7146dcf | ok / ok / ok, 0 hints | 24 windows, 0 clipped; About-state occlusion only (1) |
| Surface Materials | done 807d0d2 | ok / ok / ok, 0 hints | 24 windows, 0 clipped (2) |
| Core frame: R-64, theme colours for demo texts; WEB; ThemeOf / DemoPixelFont | done 86d3c15, bcc9da8 | via the 4 Core demos | |
| Core Styles Manager | done d4c35ee | ok / ok / - (no WEB project), 0 hints | 16 windows, 0 findings |
| Core Theme Your Own Control | done 6f74666 | ok / ok / ok, 0 hints | 16 windows, 0 clipped; About-state occlusion only |
| Core DataLink CSV and JSON | done cf395b4 | ok / ok / -, 0 hints | 16 windows, 0 findings |
| Core AI Menu Studio | done 3b91cbe | ok / ok / - (no AI on WEB), 0 hints | 16 windows, 0 clipped; About-state occlusion only |
| LCL frame: zero hints | done d87e36d | lazbuild 4.4 probe: 0 warnings, 0 hints | LCL has no clip probe |
| demodesign tool | not restored (harness, tms.environment); the generators of this lane are in `HANDOFF-tools-dt/` | | |

(1) VCL About states: the drawn progress text "30,00%" of the booking card under the About pane (positive x, the pane
covers it). (2) VCL 144 light / dark: journal entries 0 px visible at negative y: the journal scrolls (Tick), entries
scrolled out of its view, not cut text.

## Decisions

- Surface Materials: the settings and the parts of the theme are in the form; the journal, the lens pane, the glass
  presets, the window chip, the pop-up and the dialog stay made in code with TDemoLayout placing them, because their
  class gives them their surface role (`TTMSFNCSurfaceMaterials.RegisterRole(TDemoBar, ...)`): a form file cannot hold
  a class of the demo unit. UDemoLayout stays in its projects for that reason. The demo starts on Glass Light.
- Theme Studio: the framework's own controls (TEdit, TButton, TCheckBox, TListBox) are made in code on desktop: the
  form file is shared with WEB, which has none of them. The classic-look button gets `Look := lkClassic` in code (WEB
  TTMSFNCButton is a TWebButton without Look).
- Core demos: settings are native combo boxes and buttons (no native check box or radio button: VCL draws their text
  black on a dark card). Demo texts and cards take the theme colours through the frame's new protected
  `ThemeChanged` (virtual) + `ColorTexts` / `ColorCards`. `ThemeOf` and `DemoPixelFont` moved from UDemoLayout into
  the Core frame for demos that paint their own control (UDemoLayout keeps its copy for the demos not converted yet).
- Core WEB frame: no second unit. The WEB classes TPanel, TLabel, TButton and TComboBox have the VCL names, so VCL and
  WEB share `UDemoFrame.dfm`; it holds only properties both publish, and `SetPanelLook` (DoShow) sets the rest (VCL
  bevel, parent background and colour; WEB border none, colour none). WEB reads the README with TWebHttpRequest and
  hides "Open the README". The README must be deployed next to the page (as in the UI Pack WEB projects).
- Core DataLink CSV and JSON: records and file text in two read-only Consolas memos (the HTML table of the old
  TDemoText needs an FNC label Core does not have); the current record is marked with `>`.
- Core AI Menu Studio: the AI controls (prompt edits, drop zone, choice cards, plan view, preview lens) are in the
  form; the menu card (a class of the unit) and the service with the demo model as its Transport are made in code.
  The Last action line is hidden: the status text under Plan is the demo's status line (the settings need the room).
- Core Theme Your Own Control: TStatusCard (a class of the unit) is made in code into CardRow; its title row now
  takes the height of the title text (the VCL title font is in points and was cut at 96 PPI).

## Findings

- UI Pack -rev DV merge 51deb26e (R-49, `VCL.TMSFNCPanel.pas` OnParentEdge) raised a range check error at the load
  of every VCL demo; reported, reverted by the coordinator (8dc3c074).
- UI Pack frame: LastActionText is 36 px high for a 12 px font; two lines need 39 in VCL, so a two-line last action
  is cut. Demos keep it to one line; the frame could make it 40.
- TTMSFNCSwatchSelector does not wrap: six swatches in 272 px cut the last one (Theme Pickers shows five).
- Core WEB frame: compiled, not run in a browser (no browser walk in this lane).

## Lessons

- A property that is public but not published (`TTMSFNCSwitch.Checked`; use `State = ssOn`) in a form file stops
  the load with an error dialog: on the hidden desktop that looks like a hang (clip.py times out). Check that a
  property is published before writing it into a form file.
- FMX.Objects declares a TPath shape: a unit that uses it after System.IOUtils gets the shape for `TPath.Combine`;
  qualify it (`System.IOUtils.TPath`) or list System.IOUtils later.
- The Core frame clip check needs `--define CORE_FRAME` for DFClip.pas (it has no theme pop-up).
