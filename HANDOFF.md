# Handoff: D2, the theme parts (Apply, Corners, Shadows, Edges) in the Surface Materials demo

Branch `work/d2` of the UI Pack Demos (`<Delphi>/tms.fnc.uipack.demos-theming-d2`), from local `work/revision`
20a2c44. Engine: Claude Fable (terra). Nothing pushed, nothing merged. Needs `work/g21` (Core, UI Pack) merged first:
the demo uses `TTMSFNCThemeManager.Aspects / Corners / Shadows / Edges` and `TTMSFNCTheme.AspectsPresets`.

## State

DONE. Four commits on top of 20a2c44: c26868c (the strip), 7cad21f (What shows wording), 6287248 (form height 888),
77391ac (code review fixes), then this handoff. Ready to merge once `work/g21` is merged. One thing to look at in the
coordinator's live set first: "Glass only" on a dark glass theme (see "Findings for others", 1).

## What was built (plain words)

- A strip above the pane and the journal, designed in the form files (`UDemo.fmx`, `UDemo.dfm`; WEB compiles the
  dfm): `DemoContent` (the content area, was made in code by `TDemoLayout.AddContentPanel`) holds `DemoParts` with
  four captions and drop-down lists, `ApplyCombo`, `CornersCombo`, `ShadowsCombo`, `EdgesCombo`, and the edit
  `PhotoSearch`. Captions are the 13 px bold of the settings column; the words are those of the theme manager's
  Quick setup (Apply, Corners, Shadows, Edges; Theme / Square / Small / Large, Theme / None / Subtle / Strong,
  Theme / None / Soft).
- Code (`UDemo.pas`): `ShowParts` fills Apply from `TTMSFNCTheme.AspectsPresets` and sets the four lists to what the
  theme manager has; the four `...ComboItemSelected` handlers set the manager's property (`AspectsPreset(index)`, or
  the enumeration value of the index: the items stand in the order of the type). No other call: every themed control
  follows.
- The journal and the swell chart draw themselves: they already took the radii from the resolved theme
  (`Metrics`), so Corners reaches them; new is `DemoInk`, their colors: the theme's where `taColors` is in the
  resolved theme's `Aspects`, else their own (opaque white, black, grey, three swell colors), so under "Glass only"
  they match the controls around them, which keep their own colors.
- An edit to show the parts on: `PhotoSearch` ("Find a photo") glides the journal to the first photo with the text
  in its title (`FindPhoto`, `TDemoJournal.PhotoOffset`, `GlideTo`, shared with the click on a day); the journal
  waits there and the card names that photo until the search is cleared. Without a match the journal glides on.
- "What shows": under a set without the materials (Colors only) the window line says that Apply leaves them out
  (`LimitReason`), not that the theme has none.
- README (shared form unit, FMX, VCL, WEB) and the unit's header comment say what the strip does.
- No DataGrid or other data control shows Aspects.

## Why the strip is above the content, not in the settings column

The settings column was full: at 840 px form height it ended about 20 px above the bottom. Four more rows need 120
to 170 px. The strip costs the journal 68 px of height and leaves the column as it was. The column itself stays
built in code (the conversion of the whole demo is the DEMO-FINAL pass); the new controls are all in the form files.

## Intended differences against the previous state

- The pane and the journal start 68 px lower (strip 56 + gap 12).
- The form is 888 high (was 840). Found on the way, in the previous state: the longest "What shows" texts (a theme
  without a window material with Reduce motion; a Glass backdrop with every preference on) ran about 40 px out of
  the settings panel. 888 fits them, and fits a 1440 px screen at 150 %.
- While a photo that was searched for is shown, the journal does not glide on by itself.
- Under a set without `taColors` the journal and the chart draw in their own colors, opaque (before: always the
  theme's).

## Checks (all on the content of 77391ac; evidence in the scratchpad, never committed)

- Compile: D13 Win32 FMX + VCL ok, D12 Win32 FMX + VCL ok, WEB (TMSWebCompiler) ok; no hint or warning names
  `UDemo.pas` in any of the five build logs.
- Scenario + click-through on the hidden desktop, FMX + VCL at 96 and 144 DPI: 108 / 108 / 107 / 107 steps,
  0 errors, 0 warnings (before the 888 height: 1 warning each, the cut-off status text). Info only: at the 80 % size
  two texts of the settings column run out of their panel (a size below the design size; the layout of the
  column is not part of this change).
- Outcome probe (a scratch unit linked into a harness build; sets the lists as a pick does, under Glass Light,
  Glass Dark and Fluent Light, and reads the controls): FMX 906 checks, VCL 906 checks, 0 failed. Glass Light card:
  radius 14, Square 0, Small 6, Large 21, Theme 14 again; shadow opacity 0.06, None 0, Subtle 0.03, Strong 0.225;
  border light 0.3, None 0 (rim 0), Soft 0.15; Colors only: radius 0 (the card's own), solid, the theme's fill;
  Colors + glass: glass kept, own shape; Glass only: own fill, glass. Search: "fog" and "breakwater" (a photo of the
  right column) hold the journal at their row and the card names them; "zzz", spaces and an empty text let it glide.
- Shots viewed (hidden desktop): the strip at 96 and 144 in both frameworks, light and dark, every Apply set, Corners
  Square, the three longest status texts at 96 and 144: nothing clipped.
- Code review skill (medium) on 20a2c44..6287248: 7 findings. Fixed in 77391ac: the journal froze on a text without
  a match; the card named the left photo for a right-column match; a glide restarted on every key; the own surface
  was a veil over a dark glass window; Corners / Shadows / Edges lists were not set from the theme manager at the
  start; the ink was resolved several times per paint. Answered: the search edit narrows with the window (Align
  Client); at the 80 % size it is still usable, and the demo sets no size limits anywhere. 77391ac itself had my own
  review of its diff, not a second run of the skill.
- Self-review against code-quality.md: `GlideTo` extracted (was inline in the day click), `FindPhoto` and
  `LimitReason` as small functions, the ink passed instead of resolved per call, no hard-coded item lists in code
  (Apply comes from the theme, the others are in the form files in type order). No secrets in the diff (scanned).

## Findings for others (product and harness; 1 to 4 were sent to the coordinator during the job)

1. Glass Dark + "Glass only" is not presentable: the window keeps the theme's dark veil while the texts on the form
   keep their own black color (header, strip captions, radio captions unreadable); `TTMSFNCEdit` stays dark-themed
   in both frameworks, `TTMSFNCButton` is dark on FMX and light on VCL. Glass Light + Glass only looks right.
2. Core `TTMSFNCCustomControl.ThemeShadowMargins` exits when `ThemeRadius <= 0`: Corners Square also removes the
   card shadow although Shadows says Theme (probe: shadow margin 0, opacity unchanged).
3. Core `sTMSFNCWindowBackdropNoMaterial` says the theme has no window material also when the theme has one but
   `taMaterials` is not applied. The demo words that case itself (`LimitReason`); the text belongs in Core.
4. Harness `demos/democheck.py smoke`: printing an `error.txt` that starts with a BOM dies with UnicodeEncodeError
   on a cp1252 console.
5. VCL `TTMSFNCEdit`, Glass Light with a glass window: the text hint ("Find a photo") is absent in the hidden-desktop
   captures (PaintTo); it shows under Glass Dark, without a window backdrop and unthemed, and on FMX. The probe reads
   themed = True, hint color 5E6068, not focused, so the state is right. Not determined whether the real screen
   shows it: look at it in the live set.
6. Under a set without `taMetrics` / `taShape` the combo box and the edit show their unthemed look (text tight to
   the border, a dotted focus rectangle). Their own values, as designed; not pretty.
7. Shadows Strong is 3.75 times the theme's card shadow (0.06 to 0.225), as G21 decided; it reads heavy on a light
   theme.

## For the coordinator

- New, uncommitted in the harness (`~/tms.environment-rev`): `workspaces/delphi/harness/demos/scenarios/
  surface-materials.txt`, the scenario of this demo (every list value, the search, the longest status texts, light
  and dark). To commit there, or to drop.
- Scratchpad `<scratchpad>/d2`: `out/` (click runs with shots, probe-fmx.txt, probe-vcl.txt, logs), `scripts/`
  (probe.py, probe_check.py, crop.py, stack.py and the edit scripts), `probe/DemoProbe.pas`. Removed: `work/` (the
  build folders and the DCU cache) and the earlier run folders.

## Lessons

- `sed -i` in Git Bash writes LF: it stripped the CR of three CRLF files. Edit form and unit files with a byte-level
  script, and check with `git ls-files --eol`, not with a grep for CR.
- VCL `TTMSFNCEdit` has no `OnChangeTracking` (FMX has); a form file that binds it fails at start-up with EReadError,
  not at compile time. A compile of a form file proves nothing about its event bindings: run a smoke start per
  framework after every form file change.
- `democheck.py` keys its DCU cache by compiler / framework / platform only: a lane that builds against other
  product worktrees needs its own `--work`.
- "0 errors" hid three things the outcome checks found: the journal froze on a search without a match, the card
  named the wrong photo, and the status text ran out of its panel (a warning, not an error). A probe that reads the
  controls after each pick, and a look at the longest text, found them.
- The brief asked for a designer-built UI "consistent with the existing settings panel", while that panel is built
  in code and was full: say in the brief where a new part can go, or that the lane decides.
- Commands over about three minutes are moved to the background by the tool: start long runs as background tasks
  with a result line in a log, and wait on that line.
