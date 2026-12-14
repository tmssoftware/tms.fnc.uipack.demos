# TMS FNC UI Pack - Surface Materials

Glass, frosted cards and window backdrops of the built-in themes, live over real content. A travel journal scrolls
under a glass bar and a frosted card, next to a glass pane whose selected day is a lens of clear glass. The three glass
presets (Clear, Tinted, Frosted: `SurfaceMaterial` `sfmGlassClear`, `sfmGlass`, `sfmGlassFrosted`) lie over a swell
chart that a native paint box draws; after every frame the demo calls `TTMSFNCSurfaceScene.Changed` for the paint box,
the call for content the glass cannot see change by itself. Around them the window shows its backdrop.

Pick Glass Light or Glass Dark (glass on the window, bars, panes, pop-ups and dialogs, frosted cards, clear controls),
Fluent Light or Dark (a Mica window, solid surfaces) or the Material 3 Expressive themes in the header, a window
backdrop, the window glass (Subtle, Standard or Clear: how much of what is behind the glass shows) and the system
preferences on the left. *What shows* names the backdrop asked for and the one shown, and for every surface the
material it draws, how it is drawn and why it falls back to solid (a system preference, a high contrast theme, or a
paint slower than a frame). Pause stops the motion; under Reduce motion the journal jumps instead of gliding.

On the web the page is the window: the form takes the color of the window backdrop, and glass and acrylic surfaces
blur what is behind them live (CSS backdrop-filter, in every current browser); the dialog opens on the page.
