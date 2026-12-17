# TMS FNC UI Pack - Surface Materials

[UI Pack demos](../../../README.md) / [Theming and styles](../../../README.md#theming-and-styles) / Surface Materials

Glass, frosted cards and window backdrops of the built-in themes, live over real content. A travel journal scrolls
under a glass bar and a frosted card, next to a glass pane whose selected day is a lens of clear glass. The three glass
presets (Clear, Tinted, Frosted: `SurfaceMaterial` `sfmGlassClear`, `sfmGlass`, `sfmGlassFrosted`) lie over a swell
chart that a native paint box draws; after every frame the demo calls `TTMSFNCSurfaceScene.Changed` for the paint box,
the call for content the glass cannot see change by itself. Around them the window shows its backdrop.

Pick Glass Light or Glass Dark (glass on the window, bars, panes, pop-ups and dialogs, frosted cards, clear controls),
Fluent Light or Dark (a Mica window, solid surfaces) or the Material 3 Expressive themes in the header, a window
backdrop, the window glass (Subtle, Standard or Clear: how much of what is behind the glass shows) and the system
preferences on the left. *What shows* names the backdrop asked for and the one shown, and for every surface the
material it draws, the canvas it draws it on (Direct2D, GPU, GDI+ or GDI) and why it falls back to solid (a system
preference, a high contrast theme, or a paint slower than a frame). Pause stops the motion; under Reduce motion the
journal jumps instead of gliding.

Above the journal are the parts of the theme. *Apply* lists the ready-made sets of `TTMSFNCTheme.AspectsPresets`
(Full theme, Colors only, Colors + glass, Glass only) and sets the one picked on `TTMSFNCThemeManager.Aspects`;
*Corners* (Theme, Square, Small, Large), *Shadows* (Theme, None, Subtle, Strong) and *Edges* (Theme, None, Soft) set
the properties of the same name. No call is needed after a change: the cards, panels, buttons, lists and the edit
follow at once, and a part that is not applied leaves each control its own values. The journal and the chart draw
themselves and follow too: they take the corner radii from the resolved theme (`Metrics`) and draw in their own
colors when `taColors` is not in its `Aspects`. *Find a photo* glides the journal to the first photo with the text in
its title and keeps it there until the search is cleared.

## Controls

`TTMSFNCRadioButton`, `TTMSFNCComboBox`, `TTMSFNCCheckBox`, `TTMSFNCEdit`, `TTMSFNCGraphics`, `TTMSFNCPopup`

## Same family: Theming and styles

- [Brand Studio](../Brand%20Studio/README.md)
- [Styles](../../../FMX/Theming%20and%20styles/Styles/README.md)
- Styles Manager (Core demos)
- [Theme Pickers](../Theme%20Pickers/README.md)
- [Theme Studio](../Theme%20Studio/README.md)
- Theme Your Own Control (Core demos)
- [Theming in Code](../../../FMX/Theming%20and%20styles/Theming%20in%20Code/README.md)

Frameworks: FMX, VCL, WEB
