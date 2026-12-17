# HANDOFF - lane R21: six new UI Pack demos (R-21, O-Demos-2 / -3)

Engine: Claude (Terra, Opus). Branch `work/demos-new` in `E:/Delphi/tms.fnc.uipack.demos-theming-r21`, from the
demos -rev head 1f10d05. Not pushed, not merged. This file is hand-over material: keep it out of the merge.

## What was built

Six new demos on the shared demo frame (`TDemoFrameForm`), designer-built (FMX form file generated first,
`fmx2dfm.py` for the DFM), FMX + VCL projects, README per folder, one commit per demo.

| Demo | Folder | Shows |
|---|---|---|
| N4 ToolBar Customizer | Navigation and layout/ToolBar Customizer | TTMSFNCToolBarCustomizer: popover / window, hide and reorder, layout kept between runs, Reset |
| N3 MasterDetailLink | Master-detail/MasterDetailLink | two TTMSFNCMasterDetailLink set in the designer: grid to grid (target / drill-down), TDataSource to detail view form |
| N1 View Editor | DataGrid/Views and AI/View Editor | TTMSFNCDataGridViewEditor: pages and parts switchable, pane or window, request in words via the grid companion |
| N5 Ask the Grid | DataGrid/Views and AI/Ask the Grid | TTMSFNCAICompanion on a DataGrid: examples, apply or propose, Undo, AI settings (demo model default) |
| N2 AI Companion | AI/AI Companion | one companion type on a Kanban board, a planner and a tree view: surfaces, allow-parts, preview / accept / discard / undo |
| N6 AI Data Desk | AI/AI Data Desk | TTMSFNCAIPlan over grid + board + planner in TTMSFNCAIPlanView: steps with reasons, accept one / all, undo one / all |

AI: zero live calls. N1, N2, N5 answer through `UShowcaseModel` (scripted answers in `showcase.json`); N6 parses
the scripted plan `desk` with `TTMSFNCAIPlan.TryParse` against a registry of `TTMSFNCAICapabilityOperations` that
finds the targets on the form. N5 offers AI settings (`ChooseModel`); a cloud key is read at run time only
(`ProviderKey`: credential store or `<PROVIDER>_API_KEY`), never stored. No WEB projects: N1/N2/N5/N6 are AI demos
(no AI on WEB); N4 and N3 see Findings 9.

Shared code changed (additive): `Shared Code/Business Logic/FNC Showcase/`
- `UShowcaseModel.pas`: `UseDemoModel`, `AsksDemoModel`, `ChooseModel`, `ProviderKey` for the AI demos.
- `UShowcaseData.pas`: `ModelStep` keeps an optional `target` and `title` of a step (needed for N6's plan).
- `showcase.json`: answers `view`, `explain`, `board`, `plan`, `tree`, `desk` (existing answers untouched).
- The FNC Showcase still compiles FMX + VCL win32 / win64 with these changes.

## State

- Commits: 268d965 N4, 14ba7a7 N3, d2dd001 N1 (+ UShowcaseModel, answers view/explain), 31d62c7 N5 (+ N3 note
  heights), then N2 and N6 (+ UShowcaseData, answers board/plan/tree/desk) and this file.
- Compile: all six FMX + VCL win32 / win64 against Core a3ec162 / UI Pack 51deb26e: ok, no hints or warnings in
  the demos' code. FMX smoke start: all ok.
- Clip check (96 + 144 PPI; FMX against -rev, VCL against UI Pack bdf3836d6 because of Findings 1): 0 clipped text
  and 0 clipped controls in every run. What remains under "drawn text that does not fit" is in Findings: the About
  pane README text (frame), partly visible rows / cards / items at the scroll edge of a grid, board or planner
  (scrolling content, not a layout fault), and product issues 3-5.
- Not driven by hand (no interaction walk in this lane): the examples of N1 / N2 / N5 and N6's Plan / Accept /
  Undo. Next owner: one click-through per AI demo.
- README entries for the harness (`demo_families.json` "demos"; I did not touch tms.environment). Each also needs
  its `about`: the first paragraph of the demo's FMX README.

```json
{"repo": "uipack", "name": "ToolBar Customizer", "family": "nav"},
{"repo": "uipack", "name": "MasterDetailLink", "family": "md"},
{"repo": "uipack", "name": "View Editor", "family": "grid", "group": "Views and AI"},
{"repo": "uipack", "name": "Ask the Grid", "family": "grid", "group": "Views and AI", "also": "ai"},
{"repo": "uipack", "name": "AI Companion", "family": "ai"},
{"repo": "uipack", "name": "AI Data Desk", "family": "ai"}
```

  The root and family READMEs are not regenerated (R-54); the next demo_readmes.py run adds the six.

## Findings

1. BLOCKER for VCL starts, UI Pack -rev 51deb26e: every VCL demo on the frame (Knob, ToolBar Family, the new ones)
   shows "Range check error" at start. Not on UI Pack bdf3836d6 (before 45846e2bb "Panel: a card aligned without
   margins ... keeps its rounded corners and shadow", R-49). ExceptAddr maps (map file) to
   `VCL.TMSFNCGraphicsTypes.DrawGradient` line ~2669 (`endr := startr + Round(rstepr*i)`), code that the unit's
   `{$RANGECHECKS ON}` (line 2470, never switched back) range-checks. Repro: build `VCL/Input and editing/Knob`
   against Core a3ec162 / UI Pack 51deb26e and start it.
2. TTMSFNCAIPlanView: `EmptyText` is public, not published: a form file that sets it fails to load ("Property
   EmptyText does not exist"). N6 sets it in code.
3. VCL TTMSFNCPlanner: `TimeLine.DisplayUnitSize` is not scaled with the PPI (144 PPI: time labels 39 px high in a
   28 px slot); FMX is fine. Repro: N2 or N6 VCL at 144 PPI.
4. DataGrid bound to a DataSource, after a theme switch to dark: fields with `Visible = False` come back as narrow
   columns (FMX: a 27 px "Customer" column in N3's orders grid) and VCL 144 column widths shrink (N3 customers grid:
   99 px for 160-244 px names). Light theme is correct. Repro: N3, switch to dark.
5. MasterDetailLink drill-down popup (VCL 96): its grid shows a half row at the bottom - cosmetic.
6. Frame About pane: the README's "Same family" link lines are drawn as raw markdown and do not fit (every demo
   with a README); the clip harness counts them in the about states.
7. Product hints in the build logs (not demo code): FMX.TMSFNCHTMLEngineParts(7730) H2077, FMX.TMSFNCCloudBase(1955)
   H2077, FMX.TMSFNCEditorsTools(6963) H2219, FMX.TMSFNCAIParts(940) H2077 / (2135) H2443,
   FMX.TMSFNCDataGridRenderer(21936) H2077, FMX.TMSFNCTreeView(2683) W1010.
8. The FNC Showcase keeps local copies of the demo-model helpers now in `UShowcaseModel` (`ProviderKey`,
   `UseDemoModel`): it could use the shared ones (not changed: out of scope).
9. No WEB for N3 / N4: the showcase data module is FireDAC (a WEB N3 needs its data built in code, TWebClientDataSet);
   the plan row lists MasterDetailLink as FVW: open for the next owner.
10. N6 uses a scripted plan only. A plan from a real model over several controls needs `TTMSFNCAIAgent` with a
    model and the three targets; not built here (no live AI in this lane).

## Lessons

- A VCL start failure that shows only "Range check error": build with `-GD` and a unit that hooks
  `Application.OnException` and writes `ExceptAddr` plus the address of a known routine; the difference against the
  map file gives the base, then the line. Add `-GD` to the dcc call only, not to brcc32.
- A form that fails while loading its DFM runs the destructor with nil component fields: guard destructor code that
  touches components, otherwise an access violation hides the real EReadError.
- Check that a property is published before setting it in a generated form file (newer FNC properties are often
  public only).
