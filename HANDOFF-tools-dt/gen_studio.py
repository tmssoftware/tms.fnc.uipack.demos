from formlib import Form, items, strings

f = Form("Theme Studio", "Theming and styles",
         "Theme, accent, density and title bar; one control its own way; edit and save a theme",
         on_create=True)
s = f.settings
s.caption("ThemeCaption", "Theme", top=12)
s.add("ThemeList", "TTMSFNCThemeSelector", "Top", h=32, m=(14, 4, 14, 0), props=[
    "ThemeManager = ThemeManager", "AllThemes = True", "OnAfterApplyTheme = ThemeApplied"])
s.check("FollowCheck", "Light or dark as Windows is", top=4)
s.caption("AccentCaption", "Accent")
s.add("AccentPicker", "TTMSFNCAccentSelector", "Top", h=36, m=(14, 4, 14, 0), props=[
    "ThemeManager = ThemeManager", "ShowSystemAccentItem = True", "OnAfterApplyAccent = AccentApplied"])
s.caption("DensityCaption", "Density and title bar")
s.add("DensitySegmented", "TTMSFNCSegmentedControl", "Top", h=32, m=(14, 4, 14, 0), props=[
    items("Items", [["Text = 'Compact'"], ["Text = 'Normal'", "Selected = True"], ["Text = 'Roomy'"]]),
    "StretchItems = True", "OnChange = SettingChange"])
s.add("TitleBarSegmented", "TTMSFNCSegmentedControl", "Top", h=32, m=(14, 6, 14, 0), props=[
    items("Items", [["Text = 'System bar'", "Selected = True"], ["Text = 'Theme bar'"]]),
    "StretchItems = True", "OnChange = SettingChange"])
s.check("FocusCheck", "Focus ring of the theme", checked=True, top=4)
row = s.panel("EditRow", "Top", h=32, m=(14, 12, 14, 0))
row.add("EditButton", "TTMSFNCButton", "Left", w=124, props=["Text = 'Edit the theme...'", "Default = True", "OnClick = EditClick"])
row.add("SaveButton", "TTMSFNCButton", "Client", m=(8, 0, 0, 0), props=["Text = 'Save...'", "OnClick = SaveClick"])
print("settings free", s.free)

c = f.content
# column 1: a form of the application
col = c.panel("AppColumn", "Left", w=300, m=(0, 0, 16, 0))
col.text("AppCaption", "Your application", h=20, bold=True)
card = col.panel("CustomerCard", "Client", m=(0, 4, 0, 0), plain=False)
card.text("CustomerCaption", "New customer", h=20, m=(16, 12, 16, 0), bold=True)
card.add("NameEdit", "TTMSFNCEdit", "Top", h=32, m=(16, 8, 16, 4), props=["Text = 'Larkhaven Traders'"])
card.add("MailEdit", "TTMSFNCEdit", "Top", h=32, m=(16, 4, 16, 4), props=["TextPrompt = 'E-mail address'"])
card.add("KindCombo", "TTMSFNCComboBox", "Top", h=32, m=(16, 4, 16, 4), props=[
    strings("Items", ["Retail", "Wholesale", "Government"]), "ItemIndex = 1"])
card.check("NewsletterCheck", "Send the newsletter", checked=True, on=None, side=16, top=4)
card.radio("InvoiceRadio", "Pay by invoice", "Pay", checked=True, on=None, side=16)
card.radio("CardRadio", "Pay by card", "Pay", on=None, side=16)
act = card.panel("ActiveRow", "Top", h=32, m=(16, 4, 16, 4))
act.add("ActiveSwitch", "TTMSFNCSwitch", "Left", w=56, m=(0, 4, 8, 4), props=["State = ssOn"])
act.text("ActiveText", "Active account", "Client", m=(0, 6, 0, 0))
card.add("ScoreProgress", "TTMSFNCProgressBar", "Top", h=20, m=(16, 8, 16, 4), props=["Value = 65"])
card.add("LimitTrackBar", "TTMSFNCTrackBar", "Top", h=32, m=(16, 4, 16, 4), props=["Value = 40"])
btns = card.panel("SaveRow", "Bottom", h=32, m=(16, 8, 16, 16))
btns.add("SaveCustomerButton", "TTMSFNCButton", "Right", w=90, m=(8, 0, 0, 0), props=["Text = 'Save'", "Default = True"])
btns.add("CancelCustomerButton", "TTMSFNCButton", "Right", w=90, m=(8, 0, 0, 0), props=["Text = 'Cancel'"])

# column 2: one control its own way
col = c.panel("OwnColumn", "Left", w=240, m=(0, 0, 16, 0))
col.text("OwnCaption", "One control, its own way", h=20, bold=True)


def card2(name, title, h):
    k = col.panel(name, "Top", h=h, m=(0, 4, 0, 8), plain=False)
    k.text(name.replace("Card", "Caption"), title, h=20, m=(16, 8, 16, 0), bold=True)
    return k


k = card2("ThemedCard", "Follows the theme", 92)
k.button("ThemedButton", "A themed button", None, side=16, top=8)
k = card2("ClassicCard", "Keeps the classic look", 92)
k.button("ClassicButton", "A classic button", None, side=16, top=8)
k = card2("DarkCard", "Always Fluent Dark", 132)
k.prop("ThemeName = 'Fluent Dark'")
k.add("DarkEdit", "TTMSFNCEdit", "Top", h=32, m=(16, 8, 16, 4), props=["Text = 'ThemeName on the card'"])
k.button("DarkButton", "Inside the card", None, side=16, top=4)
k = card2("OwnColoursCard", "Out of theming", 92)
k.add("OwnColoursText", "TTMSFNCHTMLText", "Top", h=32, m=(16, 8, 16, 4), props=[
    "TabStop = False", "ThemingEnabled = False", "Font.Size = 13", f.color("Font.Color", 51, 51, 51),
    "HorizontalTextAlign = gtaCenter", "Trimming = gttCharacter", f.color("Fill.Color", 255, 214, 102),
    "Stroke.Kind = gskNone", "Text = 'My own colours'"])

# column 3: the framework's own controls (created in code on desktop: the form file is shared with WEB)
col = c.panel("PlatformColumn", "Client")
col.text("PlatformCaption", "Standard controls", h=20, bold=True)
k = col.panel("PlatformCard", "Client", m=(0, 4, 0, 0), plain=False)
k.note("PlatformNote", "TEdit, TButton, TCheckBox and TListBox of the framework, no FNC controls, follow the theme "
       "through the platform style.", h=76, top=12, side=16)
f.dfm_subs.append(("TextPrompt = ", "TextHint = "))
f.write()
