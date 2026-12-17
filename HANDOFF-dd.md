# HANDOFF - lane DD: Data and grid demos on the demo frame (R-20)

Engine: Claude (Luna, Sonnet 5.5). Branch `work/demos-data` in `E:/Delphi/tms.fnc.uipack.demos-theming-dd`, from the
local -rev head a7fd779. Not pushed, not merged. Hand-over material: keep this file out of the merge.

Checks per demo: D13 compile FMX + VCL (win32, win64) and WEB through `democheck.py compile` (against the -rev Core and
UI Pack), then the clip check (FMX + VCL, 96 and 144 PPI, 6 windows each; About-state occlusion at negative x is
accepted). Controls line of the demo's README written with the harness `controls()` only (no `demo_readmes.py` run, R-54).

## State

| Demo | Commit | Compile (frameworks) | Warnings/hints of the demo | Clip check 96 + 144 PPI |
|---|---|---|---|---|
| App Shell | 9c0a9d9 | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| DataNavigator | 6317e88 | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Mobile Field Service | 60b735a | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Orders Data Form | 5cb59fb | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Project Board | 5520f71 | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Database Editing | f23060c | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Import | d07d53d | FMX/VCL ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Grid | 1e8ce26 | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| SpreadGrid Workbook | 582620e | FMX/VCL ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Master-Detail Explorer | 2525ef1 | FMX/VCL/WEB ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |
| Service Desk Details | 1c86603 | FMX/VCL ok | 0 | 24 windows, 0 clipped text, 0 clipped controls |

All 11 done. Clip remainder = About pane items only (frame limits, see Findings) and scrolled-content edge texts.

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

For the frame / shared code owner (not fixed here, Demo Frame is not lane DD):
- About pane: a list under `## Also see` (`- [name](path)`) is printed as raw markdown; only `## Same family: x` is a list.
- About pane has a fixed height (about 544 px): a long family list plus Also see overflows it (Orders Data Form, DataNavigator,
  Master-Detail Explorer, Service Desk Details, Database Editing, Import).
- `ShowLastAction` text wraps to two lines at about 50 characters: shorter messages are needed.
- Hidden TTMSFNCSpreadGrid at start (Visible = False on the Rates sheet) gave "Circular reference B5" from the formulas of the
  Budget sheet: both sheets are visible at load now and the segmented control hides one (possible spread grid bug: a
  hidden grid does not calculate the sheet reference).
- `demo_readmes.py` needs an `--only <demo>` switch (R-54 makes the whole-repo run forbidden).
- New shared file: `Shared Code/Business Logic/Demo Data/UDemoData.pas` (TDemoDataSet, NewDemoDataSet, OpenDemoDataSet,
  NewDemoSource): the data helpers of UDemoLayout for demos on the frame; wired into the data demos' .dpr/.dproj.
- Design observation: Orders Data Form shows 2 columns by default, Total/Done/Paid scroll sideways.

## Lessons

- A form file saved by the IDE carries design-session state (colours, enabled, padding, collapsed rows): clean it
  before it is the master; compile alone does not find an `OnTimer` handler that does not exist, the clip run does.
- `RLINK32: Error opening file ...UDemo.fmx` is a form file that does not parse (here a missing `end`).
- `fmx2dfm.py` cannot read a string split over lines with `+` and stops on `Bitmaps = <>` inside a collection.
- WEB (pas2js) compiles the DFM: every component of the form must be a published field of the unit, graphics types
  (`WEBLib.TMSFNCGraphicsTypes`) must be in uses, VCL-only classes (popup menus, TFDMemTable) are made in code.
- A VCL `TTMSFNCEdit` in a DFM needs `AutoSize = False` or it is squashed to the font height.
- `OnCreate = FormCreate` must be in the form file (the form is not created through the IDE's saved events).
- A control that changes its place at run time (a detail view beside / below) lives in fixed host panels with one
  splitter each; the control changes its Parent: no run-time `Align` juggling, same result in FMX and VCL.
- Self-review against code-quality.md: no UDemoLayout left in the 11 demos, no dead code, sample data only, one form
  file master (FMX) with the DFM generated; large generator scripts are not committed (scratch only).
