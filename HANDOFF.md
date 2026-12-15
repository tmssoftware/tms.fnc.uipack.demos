# HANDOFF D3: demo rows O-Demos-5..8

Agent: terra (Claude Opus 5.5). Branch `work/d3` in Demos (`tms.fnc.uipack.demos-theming-d3`) and UI Pack
(`tms.fnc.uipack-theming-d3`), from work/revision batch 13. Core `tms.fnc.core-theming-d3` unused (clean, 863e8d6).
Not pushed, not merged.

## State

| Row | Found | Done |
|---|---|---|
| O-Demos-5 Orders Data Form record form | clipped: editors ran from border to border of the card, under its right border (VCL + FMX, 96 / 144, light + dark) | fixed (Demos ed30403, 842f194) |
| O-Demos-6 UDemoLayout (WEB) AddText rows | reproduced (0/3 parents in order) | fixed in the product: UI Pack HTML text (c3bcbbfb, 50f30bd2); demo workaround tried and reverted |
| O-Demos-7 WEB Dashboard | (1) scrolled load: not reproducible; (2) pop-up not re-centred: confirmed | (1) nothing to fix; (2) left as is (TMS WEB Core limitation, see Findings), coordinator's decision |
| O-Demos-8 DASH_VCL template | already solved on the base | nothing changed |

## Done

### O-Demos-5
- Click-through (democheck click, VCL + FMX, 96 / 144 PPI, Fluent Light + Dark, rev Core + d3 UI Pack): the editors
  of the record form filled the scroll box from the card's left border to under its right one; the stack was 300 wide
  in a 300-wide card. Fix: the scroll box keeps the 16 px margin of the section captions (`FormMargin`), the stack is
  `FormWidth - 2 * FormMargin` wide, the field labels have no margins of their own (in line with the editors), no
  horizontal scrolling. After: editors and labels in line with the "Order" caption, inside the card, VCL + FMX,
  96 / 144, light + dark (own pictures in the scratchpad, judged). The form scrolls vertically as before (overlay
  scroll bars, auto hide). Only info-level issues left: "small" step, the settings texts of the left column outside
  their panel at the shrunken window (not the record form).

### O-Demos-6
- Cause: WEB `TTMSFNCHTMLText.ApplyAutoSize` called `SetBounds(Left, Top, ...)`; TMS WEB Core's `SetBounds` also sets
  the private `FOrigTop` / `FOrigLeft` that `AlignControls` sorts aligned controls by, so an auto sized aligned text
  took its current aligned top as order position at every text change and moved above siblings placed after it.
- Fix (UI Pack c3bcbbfb): the CMNWEBLIB branch sets `Width` / `Height` only (WEB `SetHeight` / `SetWidth` realign
  through `DoBoundsChange` without touching the order position). FMX master + fresh VCL / WEB / LCL conversion;
  unit history line under v1.2.0.0 (unreleased, no bump).
- Measured (headless Edge, Surface Materials WEB, 1280x800, probe of the alTop children of the settings panel, the
  window chip and the photo card): before 0/3 parents in creation order (status text on top, card text above its
  title); with the product fix and no demo workaround 3/3, still in order after the status texts change (long, then
  short), heights follow the text.
- A demo-side workaround (UDemoLayout WEB top rows starting at the bottom edge of the rows above, 4173fa4) worked
  too; reverted (05c49ef) as not needed with the product fix.
- Other WEB auto-size paths with the same `SetBounds(Left, Top, ...)` pattern, not changed (no test case here):
  UI Pack `TTMSFNCCustomToolBar.UpdateControls` (FMX.TMSFNCToolBar ~6388, toolbar auto width / height),
  `TTMSFNCCustomDockPanel.UpdateControls` (~9689, the dock panel's height: an aligned dock panel re-keys its order at
  every update), Core `TTMSFNCMenuView.DoAlignControls` (FMX.TMSFNCPopupMenu ~3663). CategoryList, Switch,
  ScrollBar, Ribbon and the ToolBar scale call it for orientation / resize / scale, not auto size.
- Not covered by any fix: WEB sorts alBottom by `FOrigTop + Height` and alRight by `FOrigLeft + Width`, so a bottom
  or right aligned control that changes size changes its key whatever sets it (WEB Core design).

### O-Demos-7
- "WEB Dashboard" is the wizard's generated WEB Dashboard. WizGen (rev Extras) `web_dash_none`, built against rev
  Core + d3 UI Pack, headless Edge 1280x800 and 1280x720: scrollY 0 at load and after a reload (focus on the header
  button at y 100). The O14 case had sample data and New FNC forms; the WEB target offers data "none" only now
  (`TTMSFNCThemedAppGenerator.WebData`), so that combination cannot be generated.
- Pop-up: the New FNC form generator (`WebFormModule`, FMX.TMSFNCUIPackWizardDE) places the pop-up once in
  FormCreate. Re-centring on resize was built and measured (OnResize, a window resize listener, SetBounds, size
  restore): centring works (dx 0) but TMS WEB Core shrinks the pop-up at every move (Findings). Reverted; nothing
  committed in the wizard unit.

### O-Demos-8
`build_templates.py` (harness rev) on the d3 Demos gives DASH_VCL, DASH_FMX and DM byte-equal to the committed
`TMSFNCUIPackWizard.res` (scratch `dashdiff.py`); solved by UI Pack 783b869d / db401014. Nothing changed, so no
wizard rebuild check was needed.

## Checks
- D13 + D12 Win32: VCL and FMX Orders Data Form ok; WEB Orders Data Form and Surface Materials ok (TMS WEB Core),
  against rev Core + d3 UI Pack.
- Click-through Orders Data Form VCL + FMX, 96 / 144: 0 errors, 0 warnings, before and after.
- WEB probes: row order 4/4 (above); dashboard scrollY 0; pop-up measurements (Findings).
- Gate (push tier, d3 Core + d3 UI Pack, D13, rev Extras tests, results/gate-20261215-080951): api 0 removed or
  changed, naming, lclapi, ai, ai-eval (35/35, 18/18), packages (D13 + older IDEs, units 0 problems), web
  (228 units), lcl, xcompile, ports, copies (byte-equal), clones, engine build D13 FMX + VCL: green. Not run: the
  engine test run (queued behind two other gates' engine runs for over 20 min; stopped) and the later steps
  after it; secrets skipped in that run (the first run's whole-tree secret scan ran over an hour) and run on the
  changed folders instead: 1976 files, 0 findings. HTML text comment shortened after the gate (50f30bd2,
  fresh conversion; VCL + WEB recompiled ok).
- Code review (medium) of both branch diffs: 9 findings, handled below.
- Self-review against code-quality.md: shortened the HTML text comment, reworded the Orders constant comment,
  removed the demo workaround (not needed).

### Code review findings
- WEB SetHeight caps alLeft / alRight / alClient heights at the window: those get their height from the alignment
  anyway (the realign after it sets it), so the final size is as before. No change.
- alBottom / alRight keys include the size: noted above (WEB Core design, unchanged by either version).
- VCL / LCL now set Width and Height separately (two realigns when both auto sizes are on): same final bounds, one
  code path kept; comment shortened.
- Orders: stack under a vertical scroll bar: the bars are overlay (auto hide) and the stack is narrower than the
  scroll box (pictures: 13 dp between the editors and the card's inner right border at 144); no change.
- Orders VCL margins of the editors: the pictures show labels and editors at the same x on VCL and FMX; no change.
- Other SetBounds auto-size paths: listed above (pre-existing).
- Comments: shortened / reworded.
- HANDOFF.md on the branch: kept out of the merge by the coordinator (agent rules).

## Product history lines
- UI Pack: Fixed : HTML text: an aligned auto sized text in TMS WEB Core moved above the controls aligned after it

## Findings for others
- TMS WEB Core (WEBLib.Forms): any Left / Top change of a shown pop-up form with Border fbDialog runs
  `TCustomForm.Resize` (pas2js: the reintroduced Resize is what `TControl.SetLeft` → `InternalResize` calls), and
  `UpdateControlSize` sets the pop-up span to the client size, so the pop-up shrinks by its frame (2 px wide,
  caption + 2 = 24 px high) at every move. Measured on the generated Detail pop-up, 1280 → 900 → 1600: centring in
  OnResize collapses it to 386x16 at once (feedback loop); a window resize listener shrinks it 616x448 → 614x424 →
  612x400 per resize event; SetBounds or restoring Width / Height after the move: the same. Dragging the caption
  moves the span by style and does not shrink. Blocks re-centring generated pop-ups on resize.
- UI Pack ToolBar / DockPanel and Core MenuView: the same SetBounds re-keying on WEB (above), for their owners.

## Lessons
- Check where a unit lives before planning: the HTML text is a UI Pack unit, not Core.
- WizGen and wizard_matrix use the test folder of the default Extras checkout; with the rev sources set
  `FNC_THEMING_TESTS` to the rev Extras test folder or WizGen does not compile against the newer generator.
- The WEB target of the wizard offers data "none" only now: WizGen's `forms` option (New FNC forms, sample data)
  no longer generates anything; a pop-up form needs a small generator of its own (scratch PopGen.dpr).
- Do not wrap a gate in `timeout` or stop its shell: the orphaned gate's children then fail to start
  (0xC0000142, every later step red with no detail). Start it as a tracked background task from the start.
- A push gate waits for the machine's engine lock: with other gates queued that is an hour or more; ask for
  `--skip engine` up front when the brief names the steps that must be green.
- `build_wizgen` compiles in the given work folder: I used a scratchpad folder once before noticing rule 18.
