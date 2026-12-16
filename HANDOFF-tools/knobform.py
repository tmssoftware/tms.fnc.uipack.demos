"""Writes the FMX form of the Knob pilot (plain numbers; fmx2dfm.py --floats and the DFM follow)."""
import sys

out = []
def w(level, line): out.append("  " * level + line)

def text(level, name, text, align, h, y, size=13, role=None, bold=False, center=False, x=0, width=200, margins=None, wrap=False):
    w(level, f"object {name}: TTMSFNCHTMLText")
    w(level + 1, f"Align = {align}")
    for k, v in (margins or {}).items():
        w(level + 1, f"Margins.{k} = {v}")
    w(level + 1, f"Position.X = {x}"); w(level + 1, f"Position.Y = {y}")
    w(level + 1, f"Size.Width = {width}"); w(level + 1, f"Size.Height = {h}"); w(level + 1, "Size.PlatformDefault = False")
    w(level + 1, "TabStop = False")
    if role: w(level + 1, f"TextRole = {role}")
    w(level + 1, f"Font.Size = {size}")
    w(level + 1, "HorizontalTextAlign = " + ("gtaCenter" if center else "gtaLeading"))
    if wrap:
        w(level + 1, "VerticalTextAlign = gtaLeading"); w(level + 1, "WordWrapping = True")
    else:
        w(level + 1, "Trimming = gttCharacter")
    w(level + 1, "Fill.Kind = gfkNone"); w(level + 1, "Stroke.Kind = gskNone")
    w(level + 1, "Text = " + ("'<b>" + text + "</b>'" if bold else "'" + text + "'"))
    w(level, "end")

def panel(level, name, align, h, y, x=0, width=780, margins=None, plain=True, extra=()):
    w(level, f"object {name}: TTMSFNCPanel")
    w(level + 1, f"Align = {align}")
    for k, v in (margins or {}).items():
        w(level + 1, f"Margins.{k} = {v}")
    w(level + 1, f"Position.X = {x}"); w(level + 1, f"Position.Y = {y}")
    w(level + 1, f"Size.Width = {width}"); w(level + 1, f"Size.Height = {h}"); w(level + 1, "Size.PlatformDefault = False")
    w(level + 1, "TabStop = False")
    for e in extra: w(level + 1, e)
    w(level + 1, "Header.Visible = False")
    if plain:
        w(level + 1, "Fill.Kind = gfkNone"); w(level + 1, "Stroke.Kind = gskNone")

def knob(level, name, h, mn, mx, val, fmt=None, dec=0, step=None, ticks=None, minor=None, center=False, labels=True, events=(), hint=""):
    w(level, f"object {name}: TTMSFNCKnob")
    w(level + 1, "Align = Top")
    w(level + 1, "Position.X = 0"); w(level + 1, "Position.Y = 0")
    w(level + 1, "Size.Width = 180"); w(level + 1, f"Size.Height = {h}"); w(level + 1, "Size.PlatformDefault = False")
    w(level + 1, f"Hint = '{hint}'")
    w(level + 1, f"Min = {mn}"); w(level + 1, f"Max = {mx}"); w(level + 1, f"Value = {val}")
    if step is not None: w(level + 1, f"Step = {step}")
    w(level + 1, f"ResetValue = {val}")
    if dec: w(level + 1, f"Decimals = {dec}")
    if fmt: w(level + 1, f"ValueFormat = {fmt}")
    if labels: w(level + 1, "ShowLabels = True")
    if ticks is not None: w(level + 1, f"TickCount = {ticks}")
    if minor is not None: w(level + 1, f"MinorTickCount = {minor}")
    if center: w(level + 1, "ArcOrigin = kaoCenter")
    w(level + 1, "OnChange = KnobChange")
    for e in events: w(level + 1, e)
    w(level, "end")

def check(level, name, caption, y, checked, h=28):
    w(level, f"object {name}: TTMSFNCCheckBox")
    w(level + 1, "Align = Top")
    w(level + 1, "Margins.Left = 14"); w(level + 1, "Margins.Right = 14")
    w(level + 1, "Position.X = 14"); w(level + 1, f"Position.Y = {y}")
    w(level + 1, "Size.Width = 232"); w(level + 1, f"Size.Height = {h}"); w(level + 1, "Size.PlatformDefault = False")
    if checked: w(level + 1, "Checked = True")
    w(level + 1, f"Text = '{caption}'")
    w(level + 1, "WordWrapping = True")
    w(level + 1, "OnChange = SettingChange")
    w(level, "end")

def radio(level, name, caption, y, checked, h):
    w(level, f"object {name}: TTMSFNCRadioButton")
    w(level + 1, "Align = Top")
    w(level + 1, "Margins.Left = 14"); w(level + 1, "Margins.Right = 14")
    w(level + 1, "Position.X = 14"); w(level + 1, f"Position.Y = {y}")
    w(level + 1, "Size.Width = 232"); w(level + 1, f"Size.Height = {h}"); w(level + 1, "Size.PlatformDefault = False")
    if checked: w(level + 1, "Checked = True")
    w(level + 1, "GroupName = 'DragMode'")
    w(level + 1, f"Text = '{caption}'")
    w(level + 1, "WordWrapping = True")
    w(level + 1, "OnChange = SettingChange")
    w(level, "end")

M = {"Left": 14, "Right": 14}
w(0, "inherited Form1: TForm1")
w(1, "Caption = 'TMS FNC UI Pack - Knob'")
w(1, "inherited DemoHeader: TTMSFNCPanel")
w(2, "inherited DemoTexts: TTMSFNCPanel")
for n, v in (("DemoCrumb", "UI Pack / Input and editing"), ("DemoTitle", "Knob"),
             ("DemoDescription", "Ticks, labels and value formats, pointer styles and drag modes; turn a knob or use the keyboard")):
    w(3, f"inherited {n}: TTMSFNCHTMLText"); w(4, f"Text = '{v}'"); w(3, "end")
w(2, "end")
w(1, "end")
w(1, "inherited SettingsPanel: TTMSFNCPanel")
y = 12
text(2, "PointerCaption", "Pointer", "Top", 20, y, bold=True, x=14, width=232, margins={"Left": 14, "Top": 12, "Right": 14}); y += 20
w(2, "object PointerSegmented: TTMSFNCSegmentedControl")
for l in ["Align = Top", "Margins.Left = 14", "Margins.Top = 4", "Margins.Right = 14", "Position.X = 14", f"Position.Y = {y+4}",
          "Size.Width = 232", "Size.Height = 32", "Size.PlatformDefault = False", "Items = <"]:
    w(3, l)
for i, n in enumerate(("Dot", "Line", "None")):
    w(4, "item"); w(5, f"Text = '{n}'")
    if i == 0: w(5, "Selected = True")
    w(4, "end" + (">" if i == 2 else ""))
w(3, "OnChange = SettingChange")
w(2, "end"); y += 36
text(2, "DragCaption", "Drag mode", "Top", 20, y + 14, bold=True, x=14, width=232, margins={"Left": 14, "Top": 14, "Right": 14}); y += 34
radio(2, "RotaryRadio", "Rotary: follow the pointer around the knob", y + 4, True, 44); y += 48
radio(2, "VerticalRadio", "Vertical: drag up and down", y, False, 28); y += 28
text(2, "ScaleCaption", "Scale", "Top", 20, y + 14, bold=True, x=14, width=232, margins={"Left": 14, "Top": 14, "Right": 14}); y += 34
check(2, "TicksCheck", "Ticks", y + 4, True); y += 32
check(2, "LabelsCheck", "Labels at the major ticks", y, True); y += 28
check(2, "ValueCheck", "Value in the centre", y, True); y += 28
check(2, "ReadOnlyCheck", "Read only", y, False); y += 28
w(2, "object ResetButton: TTMSFNCButton")
for l in ["Align = Top", "Margins.Left = 14", "Margins.Top = 14", "Margins.Right = 146", "Position.X = 14", f"Position.Y = {y+14}",
          "Size.Width = 100", "Size.Height = 32", "Size.PlatformDefault = False", "Text = 'Reset all'", "OnClick = ResetButtonClick"]:
    w(3, l)
w(2, "end")
w(1, "end")
w(1, "inherited DemoContent: TTMSFNCPanel")
panel(2, "MixerPanel", "Client", 616, 0, width=804, plain=False)
panel(3, "MixerHeader", "Top", 40, 0, x=16, width=772, margins={"Left": 16, "Top": 4, "Right": 16})
text(4, "MixerChannel", "Studio A, channel 3", "Right", 40, 0, role="gtrSecondary", x=572, width=200)
w(4, "  ")  # placeholder removed below
text(4, "MixerCaption", "Mixer", "Client", 40, 0, size=14, bold=True, width=572)
w(3, "end")
panel(3, "MainRow", "Top", 256, 44, x=8, width=788, margins={"Left": 8, "Right": 8}, extra=["ChildLayout = pclEqualColumns"])
mains = [("Volume", "0 to 100 %", dict(mn=0, mx=100, val=72, fmt="'%.0f %%'", ticks=11), []),
         ("Gain", "-20 to +20 dB, from the centre", dict(mn=-20, mx=20, val=6, fmt="'%.1f dB'", dec=1, step=0.5, ticks=9, minor=1, center=True), ["OnGetValueText = GainValueText", "OnGetLabelText = GainValueText"]),
         ("Balance", "L 50 to R 50", dict(mn=-50, mx=50, val=-10, ticks=5, minor=4, center=True), ["OnGetValueText = BalanceValueText", "OnGetLabelText = BalanceValueText"]),
         ("Room", "10 to 30 \u00b0C", dict(mn=10, mx=30, val=21.5, fmt="'%.1f '#176'C'", dec=1, step=0.5, ticks=5, minor=1), [])]
for i, (n, rng, kw, ev) in enumerate(mains):
    panel(4, n + "Group", "Left", 256, 0, x=i * 197, width=197)
    knob(5, n + "Knob", 200, events=ev, hint=n, **kw)
    text(5, n + "Name", n, "Top", 22, 204, bold=True, center=True, width=197, margins={"Top": 4})
    text(5, n + "Range", rng.replace("\u00b0", "'#176'"), "Top", 18, 226, size=12, role="gtrSecondary", center=True, width=197)
    w(4, "end")
w(3, "end")
panel(3, "EffectsHeader", "Top", 36, 300, x=16, width=772, margins={"Left": 16, "Top": 8, "Right": 16})
text(4, "EffectsSend", "Effects send", "Right", 36, 0, role="gtrSecondary", x=572, width=200)
text(4, "EffectsCaption", "Compact", "Client", 36, 0, size=14, bold=True, width=572)
w(3, "end")
panel(3, "EffectsRow", "Top", 160, 344, x=104, width=596, margins={"Left": 104, "Right": 104}, extra=["ChildLayout = pclEqualColumns"])
for i, (n, v) in enumerate((("Reverb", 40), ("Delay", 15), ("Chorus", 65), ("Flanger", 0))):
    panel(4, n + "Group", "Left", 160, 0, x=i * 149, width=149)
    knob(5, n + "Knob", 128, mn=0, mx=100, val=v, ticks=5, hint=n)
    text(5, n + "Name", n, "Top", 20, 132, size=12, center=True, width=149, margins={"Top": 4})
    w(4, "end")
w(3, "end")
text(3, "HintText", "Hover a knob and use the mouse wheel, or focus it and use the arrow keys; a double click resets it.",
     "Bottom", 34, 578, size=12, role="gtrSecondary", x=16, width=772, margins={"Left": 16, "Right": 16, "Bottom": 4})
w(2, "end")
w(1, "end")
w(0, "end")
lines = [l for l in out if l.strip()]
sys.stdout.reconfigure(encoding="utf-8")
open(sys.argv[1], "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")
