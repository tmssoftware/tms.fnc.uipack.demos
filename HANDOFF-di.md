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
| Touch Keyboard | open | |

## Findings

## Lessons
- demo_readmes.py touches all READMEs of the repository: revert the ones that are not the demo's.
