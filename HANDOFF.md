# Handoff: D2, the theme parts (Apply, Corners, Shadows, Edges) in the Surface Materials demo

Branch `work/d2` of the UI Pack Demos (`<Delphi>/tms.fnc.uipack.demos-theming-d2`), from local `work/revision`
20a2c44. Engine: Claude Fable (terra). Nothing pushed, nothing merged. Needs `work/g21` (Core, UI Pack) merged first:
the demo uses `TTMSFNCThemeManager.Aspects / Corners / Shadows / Edges` and `TTMSFNCTheme.AspectsPresets`.

## State

IN PROGRESS: built, FMX verified (scenario at 96 DPI, outcome probe 444 / 444); VCL probe, 144 DPI runs, D12, WEB,
code review and the commit of the final state still to do. See "Checks" for what ran.

## What was built (plain words)

- A strip above the pane and the journal, designed in the form files (`UDemo.fmx`, `UDemo.dfm`; WEB compiles the
  dfm): `DemoContent` (the content area, was made in code by `TDemoLayout.AddContentPanel`) holds `DemoParts` with
  four captions and drop-down lists, `ApplyCombo`, `CornersCombo`, `ShadowsCombo`, `EdgesCombo`, and the edit
  `PhotoSearch`. Captions are the 13 px bold of the settings column; the words are those of the theme manager's
  Quick setup (Apply, Corners, Shadows, Edges; Theme / Square / Small / Large, Theme / None / Subtle / Strong,
  Theme / None / Soft).
- Code (`UDemo.pas`): `FillApplyCombo` fills Apply from `TTMSFNCTheme.AspectsPresets` and selects
  `AspectsPresetIndex(ThemeManager.Aspects)`; the four `...ComboItemSelected` handlers set the manager's property
  (`AspectsPreset(index)`, or the enumeration value of the index: the items stand in the order of the type). No
  other call: every themed control follows.
- The journal and the swell chart draw themselves: they already took the radii from the resolved theme
  (`Metrics`), so Corners reaches them; new is `DemoInk`, their colors: the theme's where `taColors` is in the
  resolved theme's `Aspects`, else their own (white, black, grey, three swell colors), so under "Glass only" they
  match the controls around them, which keep their own colors.
- An edit to show the parts on: `PhotoSearch` ("Find a photo") glides the journal to the first photo with the text
  in its title (`TDemoJournal.PhotoOffset`, `GlideTo`, shared with the click on a day); while it holds text the
  timed glide waits.
- README (shared form unit, FMX, VCL, WEB) and the unit's header comment say what the strip does.

## Why the strip is above the content, not in the settings column

The settings column is full: at 840 px form height it ends about 20 px above the bottom, and the form only just
fits at 150 % on a 1440 px screen. Four more rows need 120 to 170 px. The strip costs the journal 68 px of height and
leaves the column and the form size as they were. The column itself stays built in code (the conversion of the
whole demo is the DEMO-FINAL pass); the new controls are all in the form files.

## Intended differences against the previous state

- The pane and the journal start 68 px lower (strip 56 + gap 12); the journal viewport is that much shorter.
- With text in "Find a photo" the journal does not glide on by itself.
- Under a set without `taColors` the journal and the chart draw in their own colors (before: always the theme's).

## Lessons

- (to be completed)
