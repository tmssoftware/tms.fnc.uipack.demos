# HANDOFF - lane DL: Lists, trees and boards / Messages and feedback / Graphics, HTML, PDF and printing demos on the demo frame (R-20)

Engine: Claude (Sonnet 5.5). Branch `work/demos-lists` in `E:/Delphi/tms.fnc.uipack.demos-theming-p3`, from origin/work/revision
7d00eb2. Not pushed, not merged. Hand-over material: keep this file out of the merge.

Recipe and files per demo: as HANDOFF-dn.md of lane DN (work/demos-nav): form (FMX + DFM), unit, FMX / VCL / WEB projects,
README Controls line, compile FMX + VCL (win32, win64) + WEB, clip check FMX + VCL at 96 and 144 PPI, one commit.

## State

| Demo | State | Compile FMX / VCL (win32, win64) / WEB | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|
| Kanban Board | open | | |
| ListBox | open | | |
| ListView | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion and the Also-see line only) |
| Repeater | done | ok / ok / ok | 24 windows, 0 clipped (About-pane "Also see" line only, see Findings) |
| TreeView Database | open | | |
| Avatar | open | | |
| Skeleton | open | | |
| Toast | open | | |
| HTML in the UI | open | | |

## Findings

- Demo frame (not mine): the About pane does not wrap the "Also see" line of a README that has one (Lists family:
  `[Project Board](...)` text 450 wide in 252, FMX and VCL, 96 and 144 PPI, dark-about state). Every demo whose README
  has an "Also see" section shows it.
- FMX: `TTMSFNCAvatar` publishes its own `Size` (a preset), which hides `TControl.Size`: a form file cannot hold
  `Size.Width` / `Size.Height` for an avatar (AutoSize and the preset give the size).

## Lessons

- WEB (pas2js) needs every component of the form file as a field of the form class (VCL / FMX do not): the demo unit
  lists them all (scratch `fields.py` prints them from the FMX file).
