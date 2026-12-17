from formlib import Form

f = Form("Brand Studio", "Theming and styles",
         "Light and Dark themes from brand material; CSS design tokens in, a theme file out",
         on_create=True)
s = f.settings
s.caption("BrandCaption", "Theme from brand", top=12)
s.add("SampleList", "TTMSFNCListBox", "Top", h=200, m=(14, 4, 14, 0), props=[
    "Header.Visible = False", "Look = lkModern", "ItemsAppearance.HeightMode = lihmFixed",
    "ItemsAppearance.FixedHeight = 28", "OnItemSelected = SampleSelected"])
s.check("TitleCheck", "Title bar in the accent colour", checked=True, top=4)
s.caption("MakeCaption", "Make it yours")
s.button("TokensButton", "Import CSS design tokens", "TokensClick", top=4, props=["Default = True"])
s.button("OpenButton", "Open a theme file...", "OpenClick", top=8)
s.button("SaveButton", "Save the themes as...", "SaveClick", top=8)
print("settings free", s.free)

c = f.content
b = c.panel("BoardColumn", "Left", w=330, m=(0, 0, 16, 0))
b.text("LogoCaption", "Logo", h=20, bold=True)
b.add("BrandLogo", "TTMSFNCThemeLogo", "Top", h=56, m=(0, 4, 0, 4), props=["HorizontalAlign = gtaLeading"])
b.text("ColoursCaption", "Colours", h=20, m=(0, 12, 0, 0), bold=True)
for n in ("Accent", "Info", "Success", "Warning", "Error"):
    b.add(n + "Swatch", "TTMSFNCHTMLText", "Top", h=30, m=(0, 4, 0, 0), props=[
        "TabStop = False", "ThemingEnabled = False", "Font.Size = 13", "HorizontalTextAlign = gtaLeading",
        "VerticalTextAlign = gtaCenter", "Trimming = gttCharacter", "Fill.Kind = gfkSolid", "Stroke.Kind = gskSolid",
        "Text = '" + n + "'"])
b.note("ThemeInfo", "", h=150, top=12, side=0)
a = c.panel("AppCard", "Client", plain=False)
bar = a.panel("AppBar", "Top", h=52, m=(0, 0, 0, 8), plain=False)
bar.add("AppLogo", "TTMSFNCThemeLogo", "Left", w=240, m=(12, 8, 12, 8), props=["HorizontalAlign = gtaLeading"])
bar.text("AppTitle", "Table booking", "Client", m=(16, 8, 0, 8), bold=True, props=["VerticalTextAlign = gtaCenter"])
a.text("BookCaption", "Book a table", h=20, m=(16, 8, 16, 0), bold=True)
a.add("DateEdit", "TTMSFNCEdit", "Top", h=32, m=(16, 8, 16, 4), props=["Text = 'Friday, 8 pm'"])
a.add("GuestEdit", "TTMSFNCEdit", "Top", h=32, m=(16, 4, 16, 4), props=["TextPrompt = 'Your name'"])
a.check("WindowCheck", "Window seat", checked=True, on=None, side=16, top=4)
a.check("RemindCheck", "Remind me the day before", on=None, side=16)
a.text("TablesText", "Tables left tonight", h=20, m=(16, 8, 16, 0))
a.add("TablesProgress", "TTMSFNCProgressBar", "Top", h=20, m=(16, 4, 16, 4), props=["Value = 30"])
row = a.panel("BookRow", "Bottom", h=32, m=(16, 8, 16, 16))
row.add("BookButton", "TTMSFNCButton", "Right", w=100, m=(8, 0, 0, 0), props=["Text = 'Book'", "Default = True"])
row.add("LaterButton", "TTMSFNCButton", "Right", w=100, m=(8, 0, 0, 0), props=["Text = 'Later'"])
f.dfm_subs.append(("TextPrompt = ", "TextHint = "))
f.form_props = ["OnDestroy = FormDestroy"]
f.write()
