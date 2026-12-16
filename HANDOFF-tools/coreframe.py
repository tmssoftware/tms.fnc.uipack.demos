"""Scratch generator of lane DF: the Core demo frame form files (FMX .fmx and VCL .dfm) from one description."""
import sys
from pathlib import Path

# name, class kind, parent, align, (x, y, w, h), margins (l, t, r, b), props
# kinds: box (FMX TLayout / VCL TPanel), card (TRectangle / TPanel), label, button, combo
F = []
def add(name, kind, parent, align, rect, margins=(0, 0, 0, 0), **p):
    F.append(dict(name=name, kind=kind, parent=parent, align=align, rect=rect, margins=margins, p=p))

add("DemoHeader", "box", None, "Top", (0, 0, 1100, 72))
add("ThemeModeCombo", "combo", "DemoHeader", "Right", (972, 20, 112, 32), (8, 20, 16, 20),
    items=["Light", "Dark", "Auto"], index=2, change="ThemeModeComboChange", hint="Light, dark or the mode of the system")
add("ThemeFamilyCombo", "combo", "DemoHeader", "Right", (824, 20, 140, 32), (8, 20, 0, 20),
    items=["Glass", "Fluent", "Microsoft 365", "Material 3"], index=1, change="ThemeFamilyComboChange", hint="Theme family")
add("AboutButton", "button", "DemoHeader", "Right", (680, 20, 136, 32), (16, 20, 0, 20), text="About this demo",
    click="AboutButtonClick")
add("DemoTexts", "box", "DemoHeader", "Client", (24, 0, 640, 72), (24, 0, 0, 0))
add("DemoCrumb", "label", "DemoTexts", "Top", (0, 2, 640, 22), (0, 2, 0, 0), text="Core", size=12, click="DemoCrumbClick",
    hint="The index of the demos")
add("DemoTitle", "label", "DemoTexts", "Top", (0, 24, 640, 27), text="Demo", size=20, semibold=True)
add("DemoDescription", "label", "DemoTexts", "Top", (0, 51, 640, 18), text="What the demo shows, in one line", size=13)
add("SettingsPanel", "card", None, "Left", (12, 72, 260, 616), (12, 0, 0, 12))
add("LastActionPanel", "box", "SettingsPanel", "Bottom", (14, 542, 232, 64), (14, 0, 14, 10))
add("LastActionLine", "card", "LastActionPanel", "Top", (0, 0, 232, 1), line=True)
add("LastActionCaption", "label", "LastActionPanel", "Top", (0, 9, 232, 22), (0, 8, 0, 0), text="Last action", size=13,
    semibold=True)
add("LastActionText", "label", "LastActionPanel", "Client", (0, 31, 232, 33), text="Nothing yet", size=12, wrap=True)
add("DemoContent", "box", None, "Client", (284, 72, 804, 616), (12, 0, 12, 12))
add("AboutPane", "card", None, "None", (748, 72, 340, 616), visible=False, anchors=True)
add("AboutHeader", "box", "AboutPane", "Top", (14, 10, 312, 44), (14, 10, 14, 0))
add("AboutCloseButton", "button", "AboutHeader", "Right", (240, 6, 72, 32), (8, 6, 0, 6), text="Close",
    click="AboutCloseButtonClick")
add("AboutTitle", "label", "AboutHeader", "Client", (0, 0, 232, 44), text="About this demo", size=16, semibold=True)
add("AboutReadmeButton", "button", "AboutPane", "Bottom", (14, 574, 160, 32), (14, 0, 166, 10), text="Open the README",
    click="AboutReadmeButtonClick")
add("AboutText", "label", "AboutPane", "Client", (14, 62, 312, 500), (14, 8, 14, 12), text="", size=13, wrap=True,
    top=True)

FMX_CLASS = dict(box="TLayout", card="TRectangle", label="TLabel", button="TButton", combo="TComboBox")
VCL_CLASS = dict(box="TPanel", card="TPanel", label="TLabel", button="TButton", combo="TComboBox")


def f(v):
    return f"{float(v):.18f}"


def q(s):
    return "'" + s.replace("'", "''") + "'"


def kids(parent):
    return [c for c in F if c["parent"] == parent]


def fmx(c, ind, order):
    k, p = c["kind"], c["p"]
    x, y, w, h = c["rect"]
    L = [f"{ind}object {c['name']}: {FMX_CLASS[k]}"]
    i = ind + "  "
    if c["align"] != "None":
        L.append(f"{i}Align = {c['align']}")
    if p.get("anchors"):
        L.append(f"{i}Anchors = [akTop, akRight, akBottom]")
    if k == "label":
        L.append(f"{i}StyledSettings = [Family]")
    if k == "card":
        if p.get("line"):
            L.append(f"{i}Fill.Color = xFFE0E0E0")
            L.append(f"{i}Stroke.Kind = None")
        else:
            L.append(f"{i}Fill.Color = claWhite")
            L.append(f"{i}Stroke.Color = xFFE0E0E0")
    if p.get("hint"):
        L.append(f"{i}Hint = {q(p['hint'])}")
    if k == "combo":
        L.append(f"{i}Items.Strings = (")
        L += [f"{i}  {q(s)}" for s in p["items"][:-1]] + [f"{i}  {q(p['items'][-1])})"]
        L.append(f"{i}ItemIndex = {p['index']}")
    if k == "label" and p.get("click"):
        L.append(f"{i}Cursor = crHandPoint")
        L.append(f"{i}HitTest = True")
    for side, v in zip(("Left", "Top", "Right", "Bottom"), c["margins"]):
        if v:
            L.append(f"{i}Margins.{side} = {f(v)}")
    L += [f"{i}Position.X = {f(x)}", f"{i}Position.Y = {f(y)}", f"{i}Size.Width = {f(w)}", f"{i}Size.Height = {f(h)}",
          f"{i}Size.PlatformDefault = False"]
    if k == "card" and not p.get("line"):
        L += [f"{i}XRadius = 8.000000000000000000", f"{i}YRadius = 8.000000000000000000"]
    if k in ("button", "combo"):
        L.append(f"{i}TabOrder = {order}")
    if k == "label":
        L.append(f"{i}TextSettings.Font.Size = {f(p['size'])}")
        if p.get("semibold"):
            L.append(f"{i}TextSettings.Font.StyleExt = {{00060000000000000004000000}}")
        L.append(f"{i}TextSettings.VertAlign = {'Leading' if p.get('top') else 'Center'}")
        L.append(f"{i}TextSettings.WordWrap = {p.get('wrap', False)}")
        if not p.get("wrap"):
            L.append(f"{i}TextSettings.Trimming = Character")
    if p.get("text") is not None and k in ("label", "button"):
        L.append(f"{i}Text = {q(p['text'])}")
    if p.get("visible") is False:
        L.append(f"{i}Visible = False")
    if p.get("click"):
        L.append(f"{i}OnClick = {p['click']}")
    if p.get("change"):
        L.append(f"{i}OnChange = {p['change']}")
    n = 0
    for ch in kids(c["name"]):
        L += fmx(ch, i, n)
        n += 1
    L.append(f"{ind}end")
    return L


def vcl(c, ind, order):
    k, p = c["kind"], c["p"]
    x, y, w, h = c["rect"]
    L = [f"{ind}object {c['name']}: {VCL_CLASS[k]}"]
    i = ind + "  "
    L += [f"{i}Left = {x}", f"{i}Top = {y}", f"{i}Width = {w}", f"{i}Height = {h}"]
    if c["align"] != "None":
        L.append(f"{i}Align = al{c['align']}")
    if p.get("anchors"):
        L.append(f"{i}Anchors = [akTop, akRight, akBottom]")
    if any(c["margins"]):
        L.append(f"{i}AlignWithMargins = True")
        for side, v in zip(("Left", "Top", "Right", "Bottom"), c["margins"]):
            L.append(f"{i}Margins.{side} = {v}")
    if k in ("box", "card"):
        L += [f"{i}BevelOuter = bvNone", f"{i}ShowCaption = False"]
        if k == "card":
            L += [f"{i}Color = {'clSilver' if p.get('line') else 'clWhite'}", f"{i}ParentBackground = False"]
        else:
            L.append(f"{i}ParentColor = True")
    if p.get("hint"):
        L += [f"{i}Hint = {q(p['hint'])}", f"{i}ParentShowHint = False", f"{i}ShowHint = True"]
    if k == "label":
        L.append(f"{i}AutoSize = False")
        if p.get("text") is not None:
            L.append(f"{i}Caption = {q(p['text'])}")
        if p.get("click"):
            L.append(f"{i}Cursor = crHandPoint")
        L += [f"{i}Font.Height = -{p['size']}", f"{i}Font.Name = {q('Segoe UI Semibold' if p.get('semibold') else 'Segoe UI')}",
              f"{i}ParentFont = False", f"{i}Transparent = True"]
        L.append(f"{i}Layout = {'tlTop' if p.get('top') else 'tlCenter'}")
        if p.get("wrap"):
            L.append(f"{i}WordWrap = True")
        else:
            L.append(f"{i}EllipsisPosition = epEndEllipsis")
    if k == "button":
        L += [f"{i}Caption = {q(p['text'])}", f"{i}TabOrder = {order}"]
    if k == "combo":
        L += [f"{i}Style = csDropDownList", f"{i}ItemIndex = {p['index']}", f"{i}TabOrder = {order}",
              f"{i}Items.Strings = ("]
        L += [f"{i}  {q(s)}" for s in p["items"][:-1]] + [f"{i}  {q(p['items'][-1])})"]
    if p.get("visible") is False:
        L.append(f"{i}Visible = False")
    if p.get("click"):
        L.append(f"{i}OnClick = {p['click']}")
    if p.get("change"):
        L.append(f"{i}OnChange = {p['change']}")
    n = 0
    for ch in kids(c["name"]):
        L += vcl(ch, i, n)
        n += 1
    L.append(f"{ind}end")
    return L


def main(folder):
    d = Path(folder)
    L = ["object DemoFrameForm: TDemoFrameForm", "  Left = 0", "  Top = 0", "  Caption = 'TMS FNC Core'",
         "  ClientHeight = 700", "  ClientWidth = 1100", "  Position = ScreenCenter",
         "  FormFactor.Width = 320", "  FormFactor.Height = 480", "  FormFactor.Devices = [Desktop]",
         "  ShowHint = True", "  DesignerMasterStyle = 0"]
    n = 0
    for c in kids(None):
        L += fmx(c, "  ", n)
        n += 1
    L += ["  object ThemeManager: TTMSFNCThemeManager", "    Theme = 'Fluent Light'", "    FollowSystem = True",
          "    Left = 40", "    Top = 640", "  end", "end", ""]
    (d / "UDemoFrame.fmx").write_bytes("\r\n".join(L).encode("ascii"))
    V = ["object DemoFrameForm: TDemoFrameForm", "  Left = 0", "  Top = 0", "  Caption = 'TMS FNC Core'",
         "  ClientHeight = 700", "  ClientWidth = 1100", "  Color = clBtnFace", "  Font.Height = -12",
         "  Font.Name = 'Segoe UI'", "  Font.Style = []", "  Position = poScreenCenter", "  ShowHint = True"]
    n = 0
    for c in kids(None):
        V += vcl(c, "  ", n)
        n += 1
    V += ["  object ThemeManager: TTMSFNCThemeManager", "    Theme = 'Fluent Light'", "    FollowSystem = True",
          "    Left = 40", "    Top = 640", "  end", "end", ""]
    V.insert(V.index("  ShowHint = True") + 1, "  PixelsPerInch = 96")
    V.insert(V.index("  PixelsPerInch = 96") + 1, "  TextHeight = 15")
    (d / "UDemoFrame.dfm").write_bytes("\r\n".join(V).encode("ascii"))


main(sys.argv[1])
