# HANDOFF - lane DI: "Input and editing" demos on the demo frame (R-20)

Worktree tms.fnc.uipack.demos-theming-p2, branch work/demos-input. Tools: E:/Delphi/tms.fnc.uipack.demos-theming-df/HANDOFF-tools.
Compile: democheck.py compile through heavy.py with --core tms.fnc.core-theming-rev --uipack tms.fnc.uipack-theming-rev.
README: demo_readmes.py rewrites every README of the repository; run it, then revert all READMEs except the demo's own.

| Demo | Form/unit/projects/README | Compiled (FMX+VCL win32/win64, WEB) |
|---|---|---|
| Buttons and Toggles | done | ok |
| MaskEdit | done | ok |
| NumberBox | done | ok |
| TagEdit | done | ok |
| Input Forms | done | ok |
| Label Maker | done | ok |
| Touch Keyboard | done | ok |

## Findings
- Not run: no demo was started or clip-checked (compile only); the new forms are unseen. Input Forms: the FNC Scroll Box takes the two column panels as non-aligned children (no precedent in the repository), check its content size when walked.
- Input Forms: the Directory Edit does not exist on WEB, so it is created in DoShow on desktop only (the one control made in code); ShowClearButton and PasswordReveal of TTMSFNCEdit are set in code under IFNDEF WEBLIB as before.
- Label Maker: icons, spinner columns, paper colours and Checked[] selections are set in DoShow (collections with nested items and non-published properties); sizes set in code go through PixelSize (VCL DPI).

## Lessons
- A missing `end` in a generated form file shows as RLINK32 E2161 'Error opening file UDemo.fmx/.dfm' in the compile.
- Published vs public: Empty (NumberBox), SelectedCustomIndex (Spinner column), Checked[] (check groups), Memo.Text are not in the form file; Placeholder of TTMSFNCEdit is public only: use TextPrompt (FMX) / TextHint (VCL, WEB) and let the DFM be written from the FMX with TextPrompt renamed.
- demo_readmes.py touches all READMEs of the repository: revert the ones that are not the demo's.
