# HANDOFF - lane R22: the demos still missing (R-22, O-Demos-4)

Engine: Claude (Sonnet 5.5, medium). Branch `work/demos-missing` in `E:/Delphi/tms.fnc.uipack.demos-theming-r22`, from the
local -rev head 1f10d05 (UI Pack 84f690b9, Core -rev). Not pushed, not merged. Keep this file out of the merge.

## State

| Demo | State | Frameworks | Compile | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|---|
| Pickers (Input and editing) | done | FMX, VCL, WEB (new) | ok x 5 | 24 windows x 4 pages, 0 clipped |
| SpreadGrid Functions (Grids and spreadsheets, new) | done, DBV needs the control fix (Findings 1) | FMX, VCL (no WEB: Findings 3) | ok x 4 | 24 windows, 0 clipped (run with the overlay of Findings 1) |
| Lookup Editor (Input and editing, new) | done | FMX, VCL, WEB | ok x 5 | 24 windows, 0 clipped |

## demo_families.json entries (for the coordinator; R-54 runs demo_readmes.py)

Pickers: exists ("input"); about changes to "Time, fill and stroke, colour, date and font pickers and the selectors that
show the choice inline." and its frameworks become FMX, VCL, LCL, WEB (the LCL project is unchanged).
New: {"repo": "uipack", "name": "Lookup Editor", "family": "input", "about": "Support tickets with an Assignee lookup: a list of people with a second line and a New link in a grid cell, and a lookup edit that stores the key."}
New: {"repo": "uipack", "name": "SpreadGrid Functions", "family": "grids", "about": "Database, conversion, finance, misc and string functions in the formulas of a spread grid, and a sheet that reads another."}

## Findings

1. Control bug, `TGridFormula.DoFunc` (`*.TMSFNCFormulaParser.pas`, the branch of `HandlesStrFunction`): `ErrType` and
   `ErrParam` are not set to 0 before `CalcStrFunction` (the numeric branch above it does). With `TTMSFNCDBMathLib` the cell
   `=DBV("Name";0)` shows "Error" and `OnFormulaError` reports "No formula" (garbage in ErrType). Repro: SpreadGrid Functions
   demo, column A..C of the Order sheet. Fix (verified with an overlay of the unit, all DBV cells then calculate): two lines
   `ErrParam := 0; ErrType := 0;` before `resstr := ...CalcStrFunction(...)`, in the FMX master, converted to VCL / WEB / LCL.
2. Control bug, same unit: a string function followed by an operator ignores the operator: `=DBV("WeightKg";0)*D2` gives the
   weight without the `*D2`. The demo uses a helper column (`=F2*D2`) instead.
3. WEB: `WEBLib.TMSFNCSpreadGridTypes.pas(29)` `class operator Equal` is not known to pas2js, so no spread grid demo compiles
   for WEB (the Workbook demo has no WEB project either).

## Intended differences against the old demos

- Pickers: one tab per kind of choice instead of one 1100 x 880 page; the hard-coded appearance colours of the old form are gone (the
  pickers follow the theme); the interval edit of the digital selector is the unit radios with a fixed interval of 5; the font
  choice is a FontNamePicker (with search) plus bold / italic, the font dialog stays on the desktop (hidden on WEB); the colour
  selector and picker have the palette "Colours of the theme" (csmTheme). The groups, group pickers, bitmap selector and spinner of
  plan row C1 are in Label Maker already. LCL Pickers is unchanged (compile only).
- SpreadGrid Functions and Lookup Editor are new; TreeView lookup editor is in TreeView Database already (UseLookupEditor, lane DL).

## Checks

- democheck compile through heavy.py against Core / UI Pack -rev: Pickers FMX, VCL win32 + win64, WEB; SpreadGrid Functions FMX, VCL win32 + win64;
  Lookup Editor FMX, VCL win32 + win64, WEB: all ok, no warning or hint names a demo unit (build logs grepped).
- Clip check (scratchpad clipt/clip.py, FMX + VCL, 96 + 144 PPI, 6 windows each): Pickers once per tab (4 x 24 windows), SpreadGrid
  Functions, Lookup Editor: 0 clipped texts, 0 clipped controls; the only "does not fit" lines are the About-pane occlusion (the 4th tab
  caption under the pane in VCL). SpreadGrid Functions was checked with an overlay of the patched parser (Findings 1) so the DBV cells
  hold their real texts; without the fix they show "Error".
- Formula results read from the drawn texts (clip JSON): totals 183,80, PMT 31,08, KGTOLB 17,81, GEOMEAN 2,46, CAPITALIZE ok.
- Not done: WEB runs (compile only, as every WEB demo), a click-through of the lookup list (the control has Extras tests).

## Self-review

Diffs read against code-quality.md: no dead code left (a leftover `if False` line in a scratch generator was removed), one
`csLoading` guard per change handler that fires at load, the dataset code follows the TreeView Database pattern, the unit of the
SpreadGrid demo has no WEB branches because the grid cannot compile for WEB. Nothing changed after the review except the grid row
count of SpreadGrid Functions (15) so no half row is cut at the bottom.

## Lessons

- democheck / clip: the clip driver printed only the last 6000 characters of the clip_check report, so with many findings the state
  lines were cut and clipfilter crashed; fixed in my copy of clip.py (print it whole).
- A VCL / WEB form file needs colours as BGR numbers: fmx2dfm.py leaves `xFFRRGGBB` as it is (VCL compiles, the form fails at load;
  WEB does not compile). My generator converts them; fmx2dfm.py should do it.
- `TDemoFrameForm` demos with tabs: the clip check only sees the tab shown at start; a generator parameter for the first tab and one
  clip run per tab covers all of them. TTMSFNCTabSet reports "text 20 high in 17" in every window (known, DL finding): the segmented
  control has no such report.
- A string function of a math library (`DBV`) loses its error state: read the parser (`DoFunc`) before building a demo on a library
  that no test covers.
