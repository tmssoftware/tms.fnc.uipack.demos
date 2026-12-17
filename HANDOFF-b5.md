# HANDOFF lane B5 (R-74, R-76, R-79, R-80, R-75) - Sonnet / medium

Branches `work/b5` (all from the -rev heads of 2026-12-17):
- UI Pack demos `tms.fnc.uipack.demos-theming-b5`: R-74/R-76 frame, R-74 WEB, R-75 README.
- Core `tms.fnc.core-theming-b5` 17b784d: R-79 TTMSFNCScrollBar.
- Core demos `tms.fnc.core.demos-theming-b5` df3c317: R-79 Core demo frame on WEB.
- Harness `C:/Users/piete/tms.environment-b5` (work/b5 on fix/revision-pass): R-80 and R-75 json.
- Extras `tms.fnc.uipack.extras-theming-b5`: untouched (worktree made for the test folder only; remove it).

## Done
- R-74: raw markdown links were already fixed (R-64, 1db3e52 on -rev). The About text now sits in a
  TTMSFNCScrollBox (AboutScroll, not on LCL), AboutText sizes its height from its lines (AutoSize, AutoHeight),
  ReadmeLoaded calls AboutScroll.UpdateContent. Seen scrolling on VCL and FMX (a 20-line family added to the README).
- R-76: LastActionText is alTop with AutoSize height; ShowLastAction sets the panel height to its heading plus the
  text (a three-line text at 96 and 144 PPI shows whole, VCL and FMX). The frame's fixed 544 px was the stored size
  of an alClient control, not a limit.
- R-74 (WEB, found while proving the frame): on WEB the anchors of AboutPane moved it by the whole page size
  (Left 2028, Height 1416); ShowAbout now clears them and places the pane at the right edge of DemoContent.
  Proven on WEB Knob (About open, README, scroll box, last action).
- R-79: Core WEB demo "Theme Your Own Control" built and run with web_run.py. Found and fixed: (1) Core
  TTMSFNCScrollBar.SetKind swapped Width and Height while a WEB form loaded (the scroll bar was 18 wide, 748
  high); WEB now skips the swap while loading like VCL/FMX (FMX master + the three copies, byte-equal to a fresh
  TMSConvert run); (2) the About pane anchors (as above); (3) combo boxes and buttons kept black text on the dark
  theme (ColorNativeControls, WEB only). Checks in light and dark: selects readable, scroll bar 18 high, About
  README shown, setting change reaches Last action.
- R-80: the page was fine. At 420 px the theme selector shows its drop-down (DropDownMode auto), so
  ItemPoint('Themes', i) hit nothing and the open list then swallowed the swatch clicks. The walk now opens the
  drop-down and picks the next theme with ArrowDown / ArrowUp; the selectors scene is 330 high so the list opens
  downwards. new_controls_d_web.py: 19/19 in Fluent Light and Fluent Dark.
- R-75: WEB Core has no MasterSource datasets (RTL db.pas has none; Master-Detail Explorer also leaves its database
  page out on WEB), and the demo is about two links on such datasets, so no WEB project. The framework list comes
  from the folders (README already said FMX, VCL); the about text in demo_families.json now says why; READMEs of the
  three folders regenerated.

## Checks
- Clip check (harness clip.py, scratch copy with a long last action and a long README line): Knob VCL + FMX at 96 and
  144 PPI and ScrollBox VCL: 0 clipped controls, 0 windows with clipped text (drawn texts that do not fit are the
  scrolled-away tiles / the hint under the About pane, as before).
- WEB runs: Core Theme Your Own Control, UI Pack Knob (both built with TMSWebCompiler, run in headless Edge).
- Gate push tier, steps api, docs, packages on Core b5 + UI Pack rev: docs true, packages true (D10.1 to D13),
  api FALSE with 2 REMOVED OR CHANGED that are not in my diff (see Findings). Engine tests not run: the SetKind change
  is the same code as before on VCL/FMX/LCL.
- Self-review: Round() in ShowLastAction keeps one code path for FMX Single and VCL Integer; no hard-coded header
  height (taken from panel minus text before the change); LCL keeps its pane without a scroll box (no scroll box on LCL).

## For the merge
- versionhistory.txt (Core): `Fixed : TTMSFNCScrollBar: Kind set while a WEB form loads swapped the stored Width and Height` (the unit has no history block).
- Harness: demos/demo_families.json and tools/new_controls_d_web.py are in the harness b5 commits.

## Findings for others
- gate api on UI Pack -rev: REMOVED OR CHANGED FMX.TMSFNCFormulaParser TGridFormula.Calc(var r: variant) and
  FMX.TMSFNCSpreadGrid TTMSFNCSpreadGrid.DoFormatCell(AValue: Variant).
- demo_readmes.py --check: 9 broken links (e.g. VCL Ask the Grid README -> ../../../../README.md#ai), not mine.
- demos/frame/clip.py of the harness points at a missing `probe` folder (DFClip.pas sits next to it) and at
  the -rev harness; a scratch copy was used.
- Extras test page NewControlsDShowWEB documents ItemPoint for the theme selector as segments; it works only when
  the selector is wide enough for them.

## Lessons
- A WEB form on a page is not the design size: anchors (akRight/akBottom) move a control by the whole page size;
  place such a pane from the geometry of its neighbour.
- web_run.py build/run through heavy.py takes seconds; probing the DOM (ids are Form_Class<N>) finds layout bugs
  faster than screenshots.
