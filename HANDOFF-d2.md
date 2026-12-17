# Lane D2 (demo fixes): R-72, R-73, R-78, R-102

Engine: Claude Sonnet 5.5 (medium). Worktree `E:/Delphi/tms.fnc.uipack.demos-theming-d2`, branch `work/d2` (from -rev f0a1c3c). One commit per row.

| Row | Change |
|---|---|
| R-72 | AI Companion / AI Data Desk (shared UDemo.pas): `DisplayUnitSize := Px(PlannerUnitSize)`, `Px` as in the other demos (MulDiv with CurrentPPI on VCL, value on FMX); VCL uses Winapi.Windows |
| R-73 | MasterDetailLink FormCreate: `CustomersLate` / `CustomersOrderCount` DisplayWidth 6 (constant `CountColumnWidth`), the customer column keeps the width |
| R-78 | Theme Pickers PaletteSelector `Wrap = True`, Height 96 (.fmx + .dfm), Density caption / control moved down 32 |
| R-102 | TreeView Database settings: option texts one line (tao names moved into Hint), SettingsNote removed (its sentence is the hint of the delete button), stack re-laid out: ends at 354 of the 402 px a 476 px panel leaves above Last action (frame untouched, no scroll) |

## Checks
- D13 Win32 compile: FMX + VCL of all five demos ok, WEB Theme Pickers ok (compile only).
- democheck click, 96 and 144 PPI, FMX + VCL: no error dialog, issues.json without clipped / outside / overlap entries
  for all five except FMX TreeView Database: EAccessViolation in CatalogTree click, also on the unchanged -rev base
  (reproduced there) - not from this lane. FMX AI Companion: warn "tab key does not move the focus (DeliveryPlanner)", not from this lane.
- R-102 by arithmetic and one VCL shot of the new settings stack (no wrapped option, stack ends 354 < 402); no 80 % walk run.
- clip_check.py cannot read the democheck JSON (needs the probe JSON), so the clip claim rests on democheck's issues.json.

## Findings
- FMX TreeView Database Demo.exe: AV while clicking CatalogTree at 96 or 144 PPI (base too).
- FMX AI Companion: planner does not take Tab focus (warning).

## Lessons
- `MulDiv` on VCL needs Winapi.Windows in the unit's uses; the 5 demos with `Px` already have it.
