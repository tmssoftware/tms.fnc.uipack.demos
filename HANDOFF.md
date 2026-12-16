# HANDOFF - lane DF: the P0 demo frame and the Knob pilot (O-Demos-1 part 1, U4)

Engine: Claude (Terra). Branch `work/df` in `tms.fnc.uipack.demos-theming-df` (from ed7cfef) and
`tms.fnc.core.demos-theming-df` (from b63bee1). Not pushed, not merged. This file and `HANDOFF-tools/` are hand-over
material for the coordinator: move the scripts into the harness and drop both before the branch is merged.

## 1. The frame API

### UI Pack: `Shared Code/Business Logic/Demo Frame/`

| File | What |
|---|---|
| `UDemoFrame.pas` | `TDemoFrameForm`, the base form every demo inherits (FMX, VCL, WEB, LCL) |
| `UDemoFrame.fmx` / `.dfm` / `.lfm` / `.html` | its form for FMX, for VCL and WEB (one file), for LCL, the WEB page template |
| `UDemoThemes.pas` | the theme family code (families, apply, show, pop-up placement); the FNC Showcase uses it too |

A demo:

1. declares `TForm1 = class(TDemoFrameForm)` (uses `UDemoFrame`), its form file starts with `inherited Form1: TForm1`;
2. sets in its form file only: `Caption` (`TMS FNC UI Pack - <name>`), `DemoCrumb.Text` (`UI Pack / <family>[ /
   <group>]`), `DemoTitle.Text`, `DemoDescription.Text` (one line: about 90 characters fit at 1100 px), its settings
   as children of `SettingsPanel` (Align Top, margins 14 left and right; a section caption is a `TTMSFNCHTMLText`
   with `<b>...</b>` at 13 px), its subject as children of `DemoContent`;
3. optionally: `SettingsPanel.Width = 224` (the narrow boards P7, P8, P12), `LastActionPanel.Visible = False` (the
   boards without the line: P4, P6, P8, P11, P12);
4. calls `ShowLastAction(text)` from its event handlers. Nothing else: no FormCreate, no layout code.

What the frame does by itself: window 1100 x 700 at 96 DPI, centred; header 72 px; the crumb's parts open the root
README (WEB: the About pane); "About this demo" shows the demo's README in a 340 px pane over the right of the
content (description, controls, the family as a wrapped list with this demo in place, links to the siblings' READMEs
and "Open the README" on desktop; WEB reads the deployed README.md); the theme family button opens the FNC
Showcase's theme panel (pop-up with Glass / Fluent / Microsoft 365 / Material 3, kept in the mode in effect) and the
`TTMSFNCThemeSelector` (Kind tskModes) gives Light / Dark / Auto; `ThemeManager` starts on Fluent Light and follows
the system. LCL has no theme manager: there the theme parts are left out (class and `.lfm`).

Project wiring (the Knob projects are the example):
- `.dpr`: `UDemoThemes in '..\..\..\Shared Code\Business Logic\Demo Frame\UDemoThemes.pas',` and
  `UDemoFrame in '...\UDemoFrame.pas' {DemoFrameForm},` (WEB: `{DemoFrameForm: TWebForm} {*.html}`) before UDemo;
  `UDemoLayout` goes.
- `.dproj`: `DCCReference` for both, UDemoFrame with `<Form>DemoFrameForm</Form><FormType>fmx|dfm</FormType>`
  (WEB also `<DesignClass>TWebForm</DesignClass>`); WEB: `<None Include="README.md"/>` and a `DeployFile` for
  README.md (see `WEB/Input and editing/Knob/TMSWeb_FNCKnob.dproj`).
- LCL (`.lpi`): add the Demo Frame folder to `OtherUnitFiles`; the LCL unit keeps `{$mode delphi}` or objfpc as now.

### Core: `tms.fnc.core.demos-theming-df/Shared Code/Business Logic/Demo Frame/UDemoFrame.pas` + `.fmx` / `.dfm`

The same parts, names and sizes, made of native controls (Core has no FNC label, button or combo box): DemoCrumb,
DemoTitle, DemoDescription, LastActionText ... are `TLabel` (FMX `Text`, VCL `Caption`), the theme switch is two
combo boxes (`ThemeFamilyCombo`, `ThemeModeCombo` Light / Dark / Auto, the selector's behaviour), the cards are
`TRectangle` / `TPanel`. The frame colours the native texts and cards from the theme in effect. The About pane is
plain text plus an "Open the README" button. FMX and VCL only (gap 4).

## 2. Recipe for the P lanes (one demo)

1. Read its board in `plans/demos-mockups.html`: subject, settings, captions, narrow panel or not, Last action or
   not. Keep the demo's own subject and data.
2. If the demo builds its UI in code, get the components with their values: `demodesign.py dump` (handoff-ddt.md;
   the tool is only in the dangling commit 1b1bbfc, see gap 6) or read the code.
3. Write the FMX form with a small generator script of your own on the pattern of `HANDOFF-tools/knobform.py`
   (helpers `text`, `panel`, `knob`, ...): `inherited Form1: TForm1`, the inherited header texts, the settings in
   `inherited SettingsPanel`, the subject in `inherited DemoContent`. Plain numbers are fine.
4. `python -I HANDOFF-tools/fmx2dfm.py UDemo.fmx UDemo.dfm` (VCL and WEB), then
   `python -I HANDOFF-tools/fmx2dfm.py UDemo.fmx --floats` (the FMX numbers in the IDE's form). For an LCL twin:
   `fmx2dfm.py UDemo.fmx udemo.lfm --lcl --drop ThemeManager,ThemeModeSelector,ThemeFamilyButton,ThemePopup,ThemePanel`
   (and drop the demo's own controls LCL does not have).
5. The unit: `class(TDemoFrameForm)`, a published field per component, event handlers and sample values only.
6. The project files as in 1; run `demo_readmes.py` (harness) so the README lists the new controls.
7. Checks: `democheck.py compile` (win32, win64, WEB); the clip check (`HANDOFF-tools/clip.py <project dirs>
   --out <dir>`: builds the demo with `DFClip.pas` + UProbeDpi, writes light, dark, About and theme pop-up states at
   96 and 144 PPI, runs `tools/clip_check.py`); `democheck.py shoot --modes "Fluent Light" "Fluent Dark"`.
   In the About states VCL reports the content texts under the pane as "cut by the surface": that is the overlay
   covering them, not clipping.

## 3. Files and commits

UI Pack demos (`work/df`): 63cea7f frame + Showcase on UDemoThemes; ccb0187 Knob pilot (form, unit, FMX / VCL /
WEB projects, READMEs); 81e6309 README pane family entries without links, no hints; bfdd49a LCL frame; this
HANDOFF. Core demos (`work/df`): 5194d7b the Core frame.

- Frame: `Shared Code/Business Logic/Demo Frame/UDemoFrame.pas|fmx|dfm|lfm|html`, `UDemoThemes.pas`
- Showcase: `Shared Code/Form Unit/Start here/FNC Showcase/UDemo.pas`, `FMX|VCL/Start here/FNC Showcase/Demo.dpr|dproj`
- Knob: `Shared Code/Form Unit/Input and editing/Knob/UDemo.pas|fmx|dfm|README.md`, `FMX|VCL/Input and
  editing/Knob/Demo.dpr|dproj|README.md`, `WEB/Input and editing/Knob/TMSWeb_FNCKnob.dpr|dproj|README.md`
- `HANDOFF-tools/`: `fmx2dfm.py` (FMX to DFM / LFM), `knobform.py` (the Knob generator, the pattern), `clip.py` +
  `DFClip.pas` (clip check of a frame demo), `coreframe.py` (the Core frame's form files)

## 4. Checks (D13, local -rev heads of Core / UI Pack)

| Check | Result |
|---|---|
| Compile Knob FMX, VCL win32 + win64, WEB | ok, ok, ok, ok, ok; no hint or warning from a demo unit |
| Compile FNC Showcase FMX, VCL win32 + win64 (uses UDemoThemes) | ok x 4 |
| Compile Core frame (scratch probe inheriting it) FMX, VCL win32 + win64, Core sources only | ok x 4 |
| LCL frame (scratch probe, lazbuild 4.4 against the LCL packages of the -rev heads) | ok: 0 warnings, 3 hints (unused Sender of event handlers); compile only, LCL has no DemoShot / clip probe |
| Clip check Knob FMX + VCL, 96 and 144 PPI, 6 windows each (light, dark, light+About, light+pop-up, its pop-up form, dark+About) | 24 windows: 0 clipped texts, 0 clipped controls; 4 VCL About windows list 5 content texts each that the pane covers (occlusion) |
| Clip check Core frame FMX + VCL, 96 and 144, 4 states | 16 windows, 0 findings |
| DemoShot Knob, Fluent Light / Fluent Dark | FMX 0 / 0 low contrast; VCL 1 / 0: HintText (12 px secondary on the white card) 2.99:1 in Fluent Light, the theme's own secondary text colour |
| DemoShot Core probe, Light / Dark | 0 / 0 low contrast; 14 native controls (expected in Core) |

Shots for the coordinator: `C:/Users/piete/AppData/Local/Temp/claude/s/185026894052/scratchpad/df-shots/`
(Knob FMX and VCL in Fluent Light and Fluent Dark, the Core frame FMX light and VCL dark). democheck has no WEB shot
(WEB is compile only), so there is none for WEB.

## 5. Gaps against the boards P0-P13

1. Knob Pointer "Triangle" (board P0) does not exist: `TTMSFNCKnobPointerStyle` is Dot / Line / None; the pilot
   offers those three.
2. The mode segment says "Auto" (the selector's own resourcestring, as in the FNC Showcase); the board says
   "System". Changing it is a UI Pack resourcestring decision (coordinator).
3. LCL: there is no Knob in LCL (no `LCLTMSFNCKnob.pas`), so no LCL Knob demo; and no theme manager in LCL, so the
   LCL frame has no theme switch.
4. Core WEB: the Core frame is FMX + VCL. A WEB form file with native controls needs the `TWeb*` classes, which
   publish other properties than VCL (no BevelOuter / ParentBackground; BorderStyle defaults differ, which an IDE
   save would strip), so it cannot share `UDemoFrame.dfm`. The 5 Core WEB demos need a WEB-only frame unit (same
   component names) when a P lane converts one.
5. Boards with a status bar under the subject (`gfoot`: P0 hint line, P4, P6): that is demo content, a bottom
   aligned text or panel in DemoContent (the Knob hint line is the example). P3's tabs in the settings are demo
   content too.
6. The generator: `demodesign.py` / `DemoFormDump.pas` exist only in the dangling commit 1b1bbfc of the UI Pack demos
   repository and do not write inherited forms. Restore it into the harness (coordinator) or use the pattern of
   step 3; `fmx2dfm.py` covers the DFM / LFM half.
7. The About pane covers the right 340 px of the content instead of reflowing it (as on the board); the theme
   panel sits at 676,528 in the inherited designers (it is the pop-up's content and is hidden at run time).

## 6. Decisions

- Frame by visual form inheritance; the demo data are texts of inherited components (custom published properties
  on a base form need RegisterCustomModule in the IDE). The hook is `DoShow` (the demo's OnCreate / OnShow stay free).
- The theme family pop-up is the FNC Showcase's, moved to `UDemoThemes` and shared (no copy).
- The About pane is an overlay anchored right; the family is a comma separated list so the largest family fits.

## 7. Lessons (candidates for the digest)

- TMS WEB Core does not know `DEFAULT_CHARSET`: a DFM shared with WEB must not have `Font.Charset`.
- `TTMSFNCCustomPopup.ClosePopup` is protected: close a popup with `IsOpen := False`.
- A 12 px `TTMSFNCHTMLText` with anchors needs a 22 px line (the underline); 18 px clips at 144 PPI.
- A native-control form file cannot be shared between VCL and WEB (`TWeb*` publish other properties).
- Free Pascal: a local variable called `name` in a form method is a duplicate of `TComponent.Name` (rule 33).
- `GetFormImage` of a VCL form misdraws native control fonts; judge looks only from DemoShot (BitBlt of the window).
- A demo frame probe needs `DCC_Define` FMX / VCL in its dproj, or the IFDEF'd uses clauses are empty (E2029).
- Free Pascal: a `#$203A` character in a string constant is a UnicodeString (warnings 4104 / 4105 on every use); in
  LCL code write the UTF-8 bytes. `System.IOUtils` / `TNetEncoding` have no FPC twin: `IncludeTrailingPathDelimiter`,
  `TStringList.LoadFromFile(f, TEncoding.UTF8)` and `httpprotocol.HTTPDecode` work in both.
