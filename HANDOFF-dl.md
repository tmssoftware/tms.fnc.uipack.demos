# HANDOFF - lane DL: Lists, trees and boards / Messages and feedback / Graphics, HTML, PDF and printing demos on the demo frame (R-20)

Engine: Claude (Sonnet 5.5). Branch `work/demos-lists` in `E:/Delphi/tms.fnc.uipack.demos-theming-p3`, from origin/work/revision
7d00eb2. Not pushed, not merged. Hand-over material: keep this file out of the merge.

Recipe and files per demo: as HANDOFF-dn.md of lane DN (work/demos-nav): form (FMX + DFM), unit, FMX / VCL / WEB projects,
README Controls line, compile FMX + VCL (win32, win64) + WEB, clip check FMX + VCL at 96 and 144 PPI, one commit.

## State

| Demo | State | Compile FMX / VCL (win32, win64) / WEB | Clip check FMX + VCL, 96 + 144 |
|---|---|---|---|
| Kanban Board | done | ok / ok / ok | 24 windows, 0 clipped; 'cut by the surface' only for cards at the scroll edge of a column and the Also-see line |
| ListBox | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion and the Also-see line only) |
| ListView | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion and the Also-see line only) |
| Repeater | done | ok / ok / ok | 24 windows, 0 clipped (About-pane "Also see" line only, see Findings) |
| TreeView Database | done | ok / ok / ok | 24 windows, 0 clipped (VCL ellipsis / tab text see Findings) |
| Avatar | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion only) |
| Skeleton | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion only) |
| Toast | done | ok / ok / ok | 24 windows, 0 clipped (About-pane occlusion only) |
| HTML in the UI | done | ok / ok / ok | 24 windows, 0 clipped text, 0 clipped controls |

Zero warnings / hints (user 2026-12-17): the compiler logs of all 9 demos (FMX win32/win64, VCL win32/win64, WEB) hold no
hint or warning for UDemo.pas, the projects or the frame; the only ones are inside the control sources (Core / UI Pack
`Source`), not mine.

## Findings

- Demo frame (not mine): the About pane does not wrap the "Also see" line of a README that has one (Lists family:
  `[Project Board](...)` text 450 wide in 252, FMX and VCL, 96 and 144 PPI, dark-about state). Every demo whose README
  has an "Also see" section shows it.
- FMX: `TTMSFNCAvatar` publishes its own `Size` (a preset), which hides `TControl.Size`: a form file cannot hold
  `Size.Width` / `Size.Height` for an avatar (AutoSize and the preset give the size).

- Kanban Board (R-52, control bug, not fixed): with swimlanes on, a white strip shows behind the column scroll bars and the
  cards sit left of their lane header. In the clip check at 144 PPI the lane headers ("Expedite (1)", "Planned (1)") and
  cards in a lane report "cut by the surface" with 0 px visible.
- Kanban Board: the clip check lists cards at the scroll edge of a column as "cut by the surface" (a scrolled list shows
  half a card at its edge); no text or control is clipped.
- FMX names the placeholder of `TTMSFNCEdit` `TextPrompt`, VCL and WEB `TextHint` (WEB does not know `TextPrompt`): the
  form generator writes `TextPrompt` and renames it for the DFM.

- TreeView Database (VCL, not fixed): `CatalogTree.Columns[0].Width := 240` is honoured in FMX, but in VCL the catalog
  columns stay about 94 px wide (96 PPI): "Business Subscription", "Consulting hour" end in an ellipsis. The tab captions of the
  `TTMSFNCTabSet` report "text 20 high in 17" in VCL at 96 PPI (also with the tab set 40 px high).
- Demo frame (candidate): the data demos need the in-memory dataset helpers that `TDemoLayout` had (`NewDataSet`,
  `OpenDataSet`, `NewSource`); TreeView Database has them as three private methods now. The Data lanes (DD) need the same:
  one shared unit in the Demo Frame folder would remove the copies.

## Lessons

- WEB (pas2js) needs every component of the form file as a field of the form class (VCL / FMX do not): the demo unit
  lists them all (scratch `fields.py` prints them from the FMX file).
