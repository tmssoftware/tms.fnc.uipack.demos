# HANDOFF: W2b (O-Wow-2), FNC Showcase, round 2

Branch `work/w2` in `E:/Delphi/tms.fnc.uipack.demos-theming-w2`, local `work/revision` (batch 11, demos beb4e7f)
merged in. Built against the read-only trees Core `-theming-rev` 9349e65 and UI Pack `-theming-rev` 8de50270.
Not pushed: the coordinator merges and pushes. Engine: Claude (Fable 5.2).

## State: IN PROGRESS

Done
- Round-2 WIP reviewed and committed (a633315): lookups and Mark as shipped through cursors of their own, a card
  without a due date, the archive keeps cards added after it, Next stop follows the last stop visited, `//` notes.
- `work/revision` merged (34ba4e7), D13 Win32 FMX + VCL compile against batch 11: ok, no hints from the demo units.
- `brand_rename.py --check` on the worktree: 0 brand names left ('Microsoft 365' is an allowed theme family).

Found, being fixed
- Ask the grid without a model failed for every example ("The AI request failed: Needs a model: add a profile to
  Profiles..."): the first thing a visitor without a key sees at stop 4. Fix: a scripted demo model (the AI service
  asks a transport of the demo that answers the three examples, nothing leaves the computer); a real model only
  after the user chooses one in AI settings, its key read by name then. No key is read at start-up any more.
- The theme panel has no window glass level yet (Subtle / Standard / Clear, `ThemeManager.WindowGlass`).

Next steps (if this stops here)
1. Unit `UShowcaseModel` (Business Logic), answers in `showcase.json`, `UDemo` uses it; texts of the Ask page.
2. `GlassSegmented` in the theme panel (fmx + dfm) + handler.
3. Scenario (below) FMX + VCL at 96 and 144, D12 compile, code review.

## Lessons

- The round-1 scenario lived only in a scratchpad and was gone: a scenario belongs in the harness
  (`demos/scenarios/fnc-showcase.txt`) or in the handoff.
