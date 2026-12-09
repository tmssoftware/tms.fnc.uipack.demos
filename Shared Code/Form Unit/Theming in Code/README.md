# TMS FNC UI Pack - Theming in Code

Shared form for the [VCL](../../../VCL/Theming%20in%20Code) and [FMX](../../../FMX/Theming%20in%20Code)
demos. Two themes are registered in code (`RegisterAcmeThemes` in `UDemo.pas`, called from the
unit's `initialization`): Acme Light and Acme Dark extend Modern Light and Modern Dark with the
Acme red accent, a 6 px control radius and the data grid's column headers in the accent.

Everything else is set in the designer:

- `ThemeManager`: `Scope` tsApplication, `Theme` 'Modern Light', `FollowSystem` True;
  it recolors the platform style of the standard controls with every theme.
- The FNC tree view, planner and data grid with their data; the grid shows the `Projects`
  memory table, stored in the form (`ResourceOptions.Persistent`), through `ProjectsSource`.
- Delphi's own `TButton`, `TCheckBox`, `TEdit` and `TListBox`: they follow the theme through the
  platform style the manager recolors.
