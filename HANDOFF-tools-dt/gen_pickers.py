from formlib import Form, items, stack

f = Form("Theme Pickers", "Theming and styles",
         "Theme, accent, palette and density pickers and the theme logo, on one theme manager",
         settings_width=300, on_create=True)
s = f.settings
s.caption("ThemeCaption", "Theme", top=12)
s.add("AllThemesSelector", "TTMSFNCThemeSelector", "Top", h=36, m=(14, 4, 14, 0), props=[
    "ThemeManager = ThemeManager", "AllThemes = True", "ShowFollowSystem = True", "OnAfterApplyTheme = ThemeApplied"])
s.note("ThemeNote", "The header switch offers the theme family and Light / Dark / Auto; this selector lists every "
       "registered theme.", h=60)
s.caption("AccentCaption", "Accent")
s.add("AccentSelector", "TTMSFNCAccentSelector", "Top", h=40, m=(14, 4, 14, 0), props=[
    "ThemeManager = ThemeManager", "OnAfterApplyAccent = AccentApplied"])
s.caption("PaletteCaption", "Accent palette")
sw = [("Ocean", 0x0F, 0x6C, 0xBD), ("Leaf", 0x13, 0xA1, 0x0E), ("Clay", 0xCA, 0x50, 0x10), ("Plum", 0x87, 0x64, 0xB8),
      ("Teal", 0x03, 0x83, 0x87)]
s.add("PaletteSelector", "TTMSFNCSwatchSelector", "Top", h=64, m=(14, 4, 14, 0), props=[
    items("Items", [[f.color("Color", r, g, b), f"Text = '{t}'"] for t, r, g, b in sw]),
    "Shape = sssRounded", "TextPosition = sstpBottom", "OnChange = PaletteChange"])
s.caption("DensityCaption", "Density")
s.add("DensitySegmented", "TTMSFNCSegmentedControl", "Top", h=32, m=(14, 4, 14, 0), props=[
    items("Items", [["Text = 'Compact'"], ["Text = 'Normal'", "Selected = True"], ["Text = 'Roomy'"]]),
    "StretchItems = True", "OnChange = DensityChange"])
print("settings free", s.free)

c = f.content
c.text("LogoCaption", "The logo of the theme in effect", h=20, bold=True)
c.add("ThemeLogo", "TTMSFNCThemeLogo", "Top", h=64, m=(0, 4, 0, 4))
c.note("LogoNote", "The built-in themes have no logo: pick Brightvale Light or Dark in the Theme list "
       "to see one (the dark logo in dark mode).", h=36, side=0, top=0)
card = c.add("PreviewCard", "TTMSFNCCardPanel", "Top", h=300, m=(0, 16, 0, 0), props=[
    "Header.Text = 'Preview'", "Header.Description = 'Every control follows the pickers on the left'",
    "Header.Height = 56"])
card.inset(16, 60, 16, 16)
st = stack(card, "PreviewStack", "Client", alignment="lpaStart")
st.add("SampleEdit", "TTMSFNCEdit", w=320, h=32, props=["Text = 'An edit with the accent as its focus colour'"])
st.add("PrimaryButton", "TTMSFNCButton", w=320, h=32, props=["Text = 'A primary button in the accent colour'", "Default = True"])
st.add("StandardButton", "TTMSFNCButton", w=320, h=32, props=["Text = 'A standard button'"])
st.add("SampleCheck", "TTMSFNCCheckBox", w=320, h=28, props=["Checked = True", "Text = 'A checked check box'"])
st.add("SampleSwitch", "TTMSFNCSwitch", w=48, h=24, props=["State = ssOn"])
st.add("SampleProgress", "TTMSFNCProgressBar", w=320, h=20, props=["Value = 66"])
print("stack bottom", st.cur, "of", st.h)
f.write()
