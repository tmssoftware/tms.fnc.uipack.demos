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

## Clip check round 2 (VCL 144 PPI and Input Forms hang)
Clip check per demo, FMX + VCL at 96 and 144 (windows with drawn text that does not fit; only the About-state occlusion with the
About pane over the content remains, which is accepted): Buttons and Toggles 0 (4 About windows), MaskEdit 0 (4), NumberBox 0 (4,
About only), TagEdit 0 (6 About-state texts: the pane covers them), Input Forms 0 (4 About windows), Touch Keyboard FMX 0 and VCL 96 0,
VCL 144: 'Caps Lock' 69 in 67 and 'Menu' 40 in 37 (control, see Findings), Label Maker: see Findings (spinner / transparent image, not the form).
- Buttons and Toggles, Touch Keyboard: the wrapped hint of the form was one line higher in the VCL font: heights 58.
- MaskEdit: radio text 'Shown while focused' (one line in the VCL font).
- Touch Keyboard: the keyboard was 512 wide and the keys ran off its edge: fields on top (Align Top), keyboard full width under them,
  design size 600 x 210; description shortened (it ended in an ellipsis).
- Input Forms hang: the form file held `RemoteSwitch.Checked = True` (public, not published): EReadError on load, the error dialog
  never closes under the probe. Set in DoShow now. VCL TTMSFNCEdit: AutoSize = False in the DFM (else its height follows the font and the
  32 px edits drew 16 px); the About text of Input Forms is shorter (README, 4 files) so that the About pane holds it.
- Form generation: mkdfm.py (scratchpad di2) = fmx2dfm + TextPrompt -> TextHint, Password = True -> PasswordChar = '*', AutoSize = False
  for TTMSFNCEdit.

## Findings (round 2)
- demo_families.json (harness, coordinator): the Input Forms `about` text is shorter in the four READMEs now; copy the same sentence into the
  table or `demo_readmes.py --check` will differ: "One validated form with every FNC input: edits with a clear button, a lookup and a
  password reveal, mask, IP and directory edits, number box, spin edit, knob, tag edit, switch, radio and check groups."
- VCL TTMSFNCTouchKeyboard at 144 PPI: the key size stays in pixels (key 'Caps Lock' 67 px wide) while the key font is scaled 1.5:
  'Caps Lock' needs 69, 'Menu' 40 in 37, and the two-line keys crowd. Repro: Touch Keyboard demo VCL, PROBE_PPI=144. AutoZoom never
  scales the keys of a keyboard that is larger than its design size.
- VCL TTMSFNCSpinner draws the items beyond its view (rectangle 10000 x 10000, visible part 0): the clip check reports them as cut
  (Label Maker 96 and 144: '12'..'15', 'Label roll'); FMX draws only the visible ones. Not visible to a user.
- Label Maker VCL: the transparent TTMSFNCImage (LabelIcon) makes the parent label paint its HTML text into the image's DC (clip 40 x 40 at
  -272): reported as cut, not visible. Setting an own white fill on the image did not change the report.
- Label Maker VCL under the clip probe only: the six icons of the icon selector are also painted at the window's top left (probe artifact,
  the unprobed run via democheck shoot draws them in the selector).
- TagEdit VCL About state: 'urgent', 'docs', '3/6' are reported cut by the surface although the pane starts to their right (probe).
