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
