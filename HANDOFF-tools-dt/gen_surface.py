from formlib import Form, Box

OLD = r"C:\Users\piete\AppData\Local\Temp\claude\s\274589858761\scratchpad\dt\surface-old.fmx"


class Raw(Box):
    """Form file lines taken over as they are (the parts bar of the old form)."""

    def __init__(self, lines):
        super().__init__("Raw", "", 0, 0)
        self.lines = lines

    def emit(self, out, level):
        out += self.lines


f = Form("Surface Materials", "Theming and styles",
         "Glass, frosted cards and window backdrops of the themes, live over a journal that scrolls and a chart that moves",
         settings_width=300, last_action=False, on_create=True)
f.form_props = ["OnDestroy = FormDestroy"]
s = f.settings
s.caption("BackdropCaption", "Window backdrop", top=12)
for i, (n, t) in enumerate([("None", "None"), ("Auto", "Auto: the backdrop of the theme"), ("Mica", "Mica"),
                            ("MicaAlt", "Mica Alt"), ("Acrylic", "Acrylic"), ("Glass", "Glass")]):
    s.radio(f"Backdrop{n}Radio", t, "Backdrop", checked=(n == "Auto"), on="BackdropClick", h=28,
            top=4 if i == 0 else 0, props=[f"Tag = {i}"] if i else [])
s.caption("GlassCaption", "Window glass")
row = s.panel("GlassRow", "Top", h=32, m=(14, 4, 0, 0))
for i, (n, w) in enumerate([("Subtle", 84), ("Standard", 100), ("Clear", 84)]):
    p = ["GroupName = 'Glass'", f"Text = '{n}'", "OnChange = GlassClick"]
    if n == "Standard":
        p.insert(0, "Checked = True")
    if i:
        p.insert(0, f"Tag = {i}")
    row.add(f"Glass{n}Radio", "TTMSFNCRadioButton", "Left", w=w, props=p)
s.caption("PreferencesCaption", "System preferences")
s.note("PreferencesNote", "As if the system had them on.", h=20)
# the tags are the TTMSFNCSystemPreference values
for n, t, tag in [("Transparency", "Reduce transparency", 1), ("Contrast", "Increase contrast", 2),
                  ("Motion", "Reduce motion", 0)]:
    s.check(f"{n}Check", t, on="PreferenceClick", h=28, props=[f"Tag = {tag}"] if tag else [])
s.caption("ShowsCaption", "What shows")
s.note("WindowStatus", "", h=40)
s.note("SurfaceStatus", "", h=116)
print("settings free", s.free)

lines = open(OLD, encoding="utf-8").read().splitlines()
a = next(i for i, l in enumerate(lines) if l.strip() == "object DemoParts: TTMSFNCPanel")
b = next(i for i in range(a + 1, len(lines)) if lines[i] == "    end")
block = lines[a:b + 1]
block = [l.replace("Size.Width = 1148.000000000000000000", f"Size.Width = {f.content.w}")
          .replace("Size.Width = 596.000000000000000000", f"Size.Width = {f.content.w - 552}") for l in block]
f.content.kids.append(Raw(block))
# the glass themes are what the demo is about
f.extra.append(Box("ThemeManager", "TTMSFNCThemeManager", 0, 0, head="inherited", props=["Theme = 'Glass Light'"], geo=False))
f.dfm_subs += [("TextPrompt = ", "TextHint = "), ("OnChangeTracking = PhotoSearchChange", "OnChange = PhotoSearchChange")]
f.write()
