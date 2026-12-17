# HANDOFF - lane R20e: Chat demos on the frame (R-20), R-128 .. R-131

Engine: Claude (Opus 5.5, medium). Not pushed, not merged. Hand-over material: keep this file out of the merge.

Branches (all `work/r20e`, from the local -rev heads):
- demos `E:/Delphi/tms.fnc.uipack.demos-theming-r20e` (from 6498a6a)
- UI Pack `E:/Delphi/tms.fnc.uipack-theming-r20e` (from 7a5d5871b)
- harness `C:/Users/piete/tms.environment-r20e` (from fix/revision-pass 8cd04971)

## State

| Item | Cause | Fix | Check | Commit |
|---|---|---|---|---|
| R-128 Timetable 24 x 'List index out of bounds (0)' | product: TTMSFNCTimeline Tab with a selected section read `FIndicators[I]` (InternalGetNextItem / InternalGetPreviousItem section overloads); GetNextSection / GetPreviousSection looped over the indicator count | FMX master + VCL / WEB copies (no LCL timeline); history line under 1.1.0.0 | click FMX 96 + 144: 0 errors, 0 warnings | UI Pack 0a321c53 |
| R-129 Theming in Code VCL EPNGOutMemory | harness: DemoShot kept the main form's HWND from the start; the form gets a new window (VCL style / theme switch), GetClientRect on the dead handle gave a 6000 x 4000 capture | DemoShot reads the window when used (MainWnd function) | click VCL + FMX 96 + 144: 0 errors | harness 680d318b |
| R-130 Styles VCL 'Unable to load styles' | demo: Demo.res carried its own VCLSTYLE copies next to Custom_Styles | VCLSTYLE resources removed from Demo.res (as Theme Studio, Theming in Code) | starts; FMX 0 errors; VCL 1 error left, see Findings | demos 783770d |
| R-130 styles_check.py | wrote into `<demos>/<FW>/Styles/output` | captures in `self-check/` next to the compile JSON; unused `--demos` dropped (README) | `--help` | harness e70080d9 |
| R-131 rewire.py | framework from the folder | framework from the project via democheck.Project; 3 unit tests | rewire_test.py 8/8 | harness 3df36728 |
| Chat Client / Chat Server | | in progress | | |

## Findings

- Styles VCL: the click walk's 'type' on TTMSFNCGrid (inplace editor open, a VCL style active) raises
  EInvalidOperation 'Cannot focus a disabled or invisible window' (96 and 144). Grid (maintenance) under VCL styles;
  not fixed here.

## Lessons

- A stack for an exception the click walk logs without one: a scratch DemoShot with
  Exception.GetExceptionStackInfoProc (stack scan) and a -GD build, addresses resolved with the .map
  (scratchpad r20e/dbgclick.py, resolve.py).
