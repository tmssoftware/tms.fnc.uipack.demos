# HANDOFF - lane R20e: Chat demos on the frame (R-20), R-128 .. R-131

Engine: Claude (Opus 5.5, medium). Not pushed, not merged. Hand-over material: keep this file out of the merge.

Branches (all `work/r20e`, from the local -rev heads):
- demos `E:/Delphi/tms.fnc.uipack.demos-theming-r20e` (from 6498a6a): 783770d, 8f3ee34, 6b75638 (+ this file)
- UI Pack `E:/Delphi/tms.fnc.uipack-theming-r20e` (from 7a5d5871b): 0a321c53, 21d87fbe
- harness `C:/Users/piete/tms.environment-r20e` (from fix/revision-pass 8cd04971): 3df36728, e70080d9, 680d318b, 25610316

## State

Compile = D13 FMX / VCL win32 + win64, WEB (pas2js). Click = democheck at 96 and 144 PPI. WEB run = web_run.py.
The demo clicks after the product fixes ran against the UI Pack r20e worktree.

| Item | Cause | Fix | Check | Commit |
|---|---|---|---|---|
| Chat Client (FMX, VCL, WEB) | - | one shared frame form; transport made in code per framework (Indy TCP + timer, TWebSocketClient on WEB); messages instead of ShowMessage go to the last action | compile all ok; click FMX / VCL 96 + 144: 0 errors, 0 warnings; WEB run: page up, 0 exceptions, 0 console errors | demos 8f3ee34 |
| Chat Server (FMX, VCL, WEB folder = VCL WebSocket server) | - | one shared form; `WEBSOCKETSERVER` define in the WEB folder's project picks the WebSocket server; no listening at start, Start server / Stop server | compile all ok (WEB server win32 + win64); click FMX / VCL / WEB-VCL 96 + 144: 0 errors, 0 warnings | demos 6b75638 |
| Network in the click check | - | chosen: leave the network actions out (scenarios `chat-client.txt` skip Connect, `chat-server.txt` skip Start server). No outside network, nothing listens, no port open after the run; the chat input stays off unconnected, so Send is not reachable. A loopback the demo starts itself was not taken: it adds a server to the client demo only for the check | step lists checked: Connect / Start server never clicked | harness 25610316 |
| Chat (product) | VCL: DoEnter focused the disabled input memo after DisableInputControls (EInvalidOperation 'Cannot focus a disabled or invisible window', 3 per Chat Client click) | DoEnter only when the memo is enabled; VCL / WEB / LCL copies regenerated | Chat Client VCL click 0 errors | UI Pack 21d87fbe |
| R-128 Timetable 24 x 'List index out of bounds (0)' | product: TTMSFNCTimeline Tab / Shift+Tab with a selected section read `FIndicators[I]` (InternalGetNextItem / InternalGetPreviousItem section overloads); GetNextSection / GetPreviousSection looped over the indicator count | FMX master + VCL / WEB copies (no LCL timeline); history line under 1.1.0.0 | click FMX 96 + 144: 0 errors, 0 warnings | UI Pack 0a321c53 |
| R-129 Theming in Code VCL EPNGOutMemory | harness, not a PNG: DemoShot kept the main form's HWND from the start; the form gets a new window (theme / VCL style switch), GetClientRect on the dead handle gave a 6000 x 4000 capture | DemoShot reads the window when used (MainWnd function) | click FMX + VCL 96 + 144: 0 errors | harness 680d318b |
| R-130 Styles VCL 'Unable to load styles' | demo: Demo.res carried its own VCLSTYLE copies (WINDOWS, WINDOWSDARK, AQUALIGHTSLATE) next to Custom_Styles | VCLSTYLE resources removed from Demo.res (as Theme Studio, Theming in Code) | starts (also EPNGOutMemory gone with the DemoShot fix); FMX 0 errors; VCL 1 error left, see Findings | demos 783770d |
| R-130 styles_check.py | wrote into `<demos>/<FW>/Styles/output` | captures in `self-check/` next to the compile JSON; unused `--demos` dropped (README) | `--help` | harness e70080d9 |
| R-131 rewire.py | framework from the folder | framework from the project via democheck.Project; 3 unit tests (VCL in WEB folder, WEB, FMX in VCL folder); used for the WEB Chat Server | rewire_test.py 8/8 | harness 3df36728 |

Gate (push tier, api + docs + packages, Core -rev + UI Pack r20e): all three true (scratchpad r20e/gate.log).
Chat has no unit version / history block, so no history line there.

## Findings

- Styles VCL: the click walk's 'type' on TTMSFNCGrid with the inplace editor open under a VCL style raises
  EInvalidOperation 'Cannot focus a disabled or invisible window' (96 and 144). Stack: DemoShot.SetTheme pumps
  messages -> TCustomForm.WndProc -> SetActiveControl of an active control that is no longer focusable (the grid's
  hidden editor stays the form's ActiveControl). Grid (maintenance); not fixed here.
- TTMSFNCCustomChat.DisableInputControls sets `FAttachmentButton.Enabled := True` (looks like it should be False).
- The Timetable form streams an indicator ('Social Media') that the adapter removes at load (DBKey ''); harmless.

## Lessons

- A stack for an exception the click walk logs without one: a scratch DemoShot with
  Exception.GetExceptionStackInfoProc (a scan of the stack for code addresses) and a -GD build, addresses resolved
  with the .map (scratchpad r20e/dbgclick.py, resolve.py). Found both product bugs of this lane in one run each.
- A dcu cache per source tree: a click against another UI Pack worktree needs its own `--work`, or the cached DCUs of
  the unchanged checkout are linked.
- A VCL form changes its window on a style change: a harness that keeps an HWND must read it again.

Scratchpad `r20e/` keeps the scripts (gen.py, util.py, check.sh with UIPACK / WORKDIR, webrun.sh, f_client.py,
f_server.py, dbgclick.py, resolve.py) and `out/` (click and WEB results); build folders were removed.
