# HANDOFF R-99 (branch work/r99, demos)

Done
- Avatar forms: `Size = avz...` -> `AvatarSize = avz...` for all 25 TTMSFNCAvatar objects (Repeater 1, Avatar 11, App Shell 13) in the shared .fmx and .dfm (50 lines; 6 files; WEB uses the shared forms).
- TreeView Database (shared UDemo.pas): `ColumnsAppearance.StretchAll := False; StretchColumn := 1` (Vendor) after the 240 Name width; FMX, VCL and WEB share the unit.

Checks (Core -rev, UI Pack work/b1, D13)
- democheck smoke FMX + VCL: Avatar, App Shell, Repeater, TreeView Database: all ok (no error dialog, form loads).
- WEB compile TreeView Database: ok.
- click 96 + 144 PPI TreeView Database: VCL 0 errors (only info "SettingsNote outside parent"); FMX: EAccessViolation (see Findings).

Findings for others
- FMX TreeView Database click-through crashes with EAccessViolation (96: at start; 144: clicking CatalogTree). Same crash on the unchanged demos -rev checkout against UI Pack b1, so not caused by R-99; needs a look (Core -rev + b1 FMX tree view).
- info: TTMSFNCHTMLText SettingsNote outside its parent (FMX 144, VCL 96/144).

Lessons: none.
