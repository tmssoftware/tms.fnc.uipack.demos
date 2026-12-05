# TMS FNC UI Pack - Theming in Code

Themes registered in code (Acme Light and Dark) for the FNC controls and Delphi's own
controls. Click *Switch to Acme* / *Switch to Modern* in the header; switch Windows between
light and dark mode: `FollowSystem` picks the light or dark theme, the standard controls follow.

VCL: the project links the 'Windows10' and 'Windows10 Dark' VCL Styles (Project > Options >
Application > Appearance) and the form uses `VCL.TMSFNCThemeStyleRecolor`; the designer adds
both when `SyncPlatformStyle` is on and `PlatformStyleMatch` is psmAllThemes.

The form is shared with the FMX demo: `Shared Code/Form Unit/Theming in Code`.
