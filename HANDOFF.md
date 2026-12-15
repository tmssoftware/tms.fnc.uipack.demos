# HANDOFF D3: demo rows O-Demos-5..8

Agent: terra (Claude Opus 5.5). Branch `work/d3` in Demos (`tms.fnc.uipack.demos-theming-d3`) and UI Pack
(`tms.fnc.uipack-theming-d3`), from work/revision batch 13. Not pushed, not merged.

## State

| Row | State |
|---|---|
| O-Demos-6 UDemoLayout (WEB) AddText rows above captions | fixed in the product (UI Pack HTML text); demo workaround tried and reverted |
| O-Demos-8 DASH_VCL template differs from UDemo.dfm | already solved on the base: build_templates.py output equals the committed res |
| O-Demos-7 WEB Dashboard scrolled at load / pop-up not re-centred | in progress |
| O-Demos-5 Orders Data Form clipped | to check |

## Done

### O-Demos-6
- Cause: WEB `TTMSFNCHTMLText.ApplyAutoSize` called `SetBounds(Left, Top, ...)`; in TMS WEB Core `SetBounds` also
  sets the private `FOrigTop` / `FOrigLeft` that `AlignControls` sorts aligned controls by, so an auto sized aligned
  text took its current aligned top as order position at every text change and moved above siblings placed after
  it with a larger order position (the code-built demo layouts place at 100000 + n * 1000).
- Fix (UI Pack c3bcbbfb): the CMNWEBLIB branch sets `Width` / `Height` only (WEB `SetHeight` realigns through
  `DoBoundsChange` without touching the order position). FMX master + fresh VCL / WEB / LCL conversion.
- Measured (headless Edge, Surface Materials WEB, 1280x800, probe of the alTop children of the settings panel,
  the window chip and the photo card): before 0/3 in creation order (status text on top, card text above its
  title); with the product fix and the demo workaround removed 3/3, and still in order after the status texts
  change (long, short); heights follow the text.
- A demo-side workaround (UDemoLayout WEB top rows starting at the bottom of the rows above, 4173fa4) also worked;
  reverted (05c49ef) as unneeded with the product fix, to keep the demo simple.
- Other WEB auto-size paths with the same `SetBounds(Left, Top, ...)` pattern (not changed, no test case here):
  UI Pack `TTMSFNCCustomToolBar.UpdateControls` (FMX.TMSFNCToolBar ~6388, auto width / height of a toolbar
  button), `TTMSFNCCustomDockPanel.UpdateControls` (~9689, the dock panel's height: an aligned dock panel re-keys its
  order on WEB at every update), Core `TTMSFNCMenuView.DoAlignControls` (FMX.TMSFNCPopupMenu ~3663). Others
  (CategoryList, Switch, ScrollBar orientation swap, Ribbon resize, ToolBar scale) are not auto size.

### O-Demos-8
`build_templates.py` (harness rev) applied to the d3 Demos gives DASH_VCL, DASH_FMX and DM byte-equal to the
committed `TMSFNCUIPackWizard.res` (scratch `dashdiff.py`). Solved earlier (UI Pack 783b869d / db401014 rebuilt
the res after the Demos renames). Nothing changed.

## Product history lines
- UI Pack: Fixed : HTML text: an aligned auto sized text in TMS WEB Core moved above the controls aligned after it

## Findings for others

## Lessons
- The coordinator named Core for the HTML text; the unit is in UI Pack: check where a unit lives before planning.
