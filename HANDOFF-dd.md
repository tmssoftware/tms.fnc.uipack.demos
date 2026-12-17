# HANDOFF - lane DD: Data and grid demos on the demo frame (R-20)

Engine: Claude (Luna, Sonnet 5.5). Branch `work/demos-data` in `E:/Delphi/tms.fnc.uipack.demos-theming-dd`, from the
local -rev head a7fd779. Not pushed, not merged. Hand-over material: keep this file out of the merge.

Checks per demo: D13 compile FMX + VCL (win32, win64) and WEB through `democheck.py compile` (against the -rev Core and
UI Pack), then the clip check (FMX + VCL, 96 and 144 PPI, 6 windows each; About-state occlusion at negative x is
accepted). Controls line of the demo's README written with the harness `controls()` only (no `demo_readmes.py` run, R-54).

## State

| Demo | State | Compile FMX / VCL / WEB | Clip check |
|---|---|---|---|
| App Shell | done (audit below) | ok / ok / ok | 24 windows, 0 clipped (About-state occlusion only) |
| DataNavigator | open | | |
| Mobile Field Service | open | | |
| Orders Data Form | open | | |
| Project Board | open | | |
| Database Editing | open | | |
| Import | open | | |
| Grid | open | | |
| SpreadGrid Workbook | open | | |
| Master-Detail Explorer | open | | |
| Service Desk Details | open | | |

## Audit of the App Shell WIP (a4f9967, work/df)

The WIP was an IDE-saved form with the state of a design session in it. Found and fixed:
- The three menus were designed as `TTMSFNCCustomPopupMenu` objects: WEB has no such class (pas2js stops). They are
  built in code now (`NewMenu`, as the MenuBar demo of lane DN), the menu bar items get them in `FormCreate`.
- `OnTimer = LoadTimer` while the handler is `LoadTimerTimer`: the form would not load. Fixed in both form files.
- `ShowInTaskBar` in the DFM (unknown to WEB), run-time state in the saved form: `Font.Color` / `OldFontColor` /
  `Enabled = False` on the stepper buttons, `Padding` of the split view and of the group boxes, `Visible = False` on
  the accordion rows (a collapsed group would never show them), `ItemCount` of the team list: all removed.
- Content wider than the page: cards 220 px (three need 684 px, the page has about 570 px), the project columns
  (660 px) and the team template; now 2 x 270 px cards, columns 230 / 120 / 110 / 90, badge at 440. The "Groups"
  caption of the settings was missing (the field was declared but no component); the description was longer than the
  header line (ellipsis): shortened.
- The form files are one pair: FMX is the master, the DFM is made from it with `fmx2dfm.py` (long strings on one line).

## Findings

(none yet)

## Lessons

- A form file saved by the IDE carries design-session state (colours, enabled, padding, collapsed rows): clean it
  before it is the master; compile alone does not find an `OnTimer` handler that does not exist, the clip run does.
- `RLINK32: Error opening file ...UDemo.fmx` is a form file that does not parse (here a missing `end`).
- `fmx2dfm.py` cannot read a string split over lines with `+` and stops on `Bitmaps = <>` inside a collection.
