"""corelib.py: the FMX and VCL form files of a Core demo that inherits the Core demo frame (native controls).

    d = Demo("Theming and styles", "Styles Manager", "TMS FNC Core - Styles Manager", "Core / Theming and styles",
             "Styles Manager", "One line", settings_width=300)
    d.add(name, kind, parent, align, rect, margins, **props)   # parent None = SettingsPanel, "content" = DemoContent
    d.write()

kinds of coreframe_lib (box, card, label, button, combo) plus edit and fnc (an FNC component: props fmx=[...],
vcl=[...] property lines and cls=class name).
"""
from pathlib import Path
import coreframe_lib as cf

REPO = Path(r"E:\Delphi\tms.fnc.core.demos-theming-dt")

cf.FMX_CLASS["edit"] = "TEdit"
cf.VCL_CLASS["edit"] = "TEdit"

_fmx, _vcl = cf.fmx, cf.vcl


def comp(c, ind):
    """a non-visual component: its properties and its place in the designer"""
    x, y = c["rect"][:2]
    return ([f"{ind}object {c['name']}: {c['p']['cls']}"] + [f"{ind}  {s}" for s in c["p"].get("props", [])] +
            [f"{ind}  Left = {x}", f"{ind}  Top = {y}", f"{ind}end"])


def fmx(c, ind, order):
    k, p = c["kind"], c["p"]
    if k == "comp":
        return comp(c, ind)
    if k == "memo":
        c = dict(c, kind="fnc", p=dict(p, cls="TMemo", fmx=[
            "Touch.InteractiveGestures = [Pan, LongTap, DoubleTap]", "DataDetectorTypes = []", "ReadOnly = True",
            "StyledSettings = [Style, FontColor]", "TextSettings.Font.Family = 'Consolas'",
            f"TextSettings.Font.Size = {cf.f(p.get('size', 13))}", "TextSettings.WordWrap = False"]))
        return fmx(c, ind, order)
    if k == "fnc":
        x, y, w, h = c["rect"]
        L = [f"{ind}object {c['name']}: {p['cls']}"]
        i = ind + "  "
        if c["align"] != "None":
            L.append(f"{i}Align = {c['align']}")
        for side, v in zip(("Left", "Top", "Right", "Bottom"), c["margins"]):
            if v:
                L.append(f"{i}Margins.{side} = {cf.f(v)}")
        L += [f"{i}Position.X = {cf.f(x)}", f"{i}Position.Y = {cf.f(y)}", f"{i}Size.Width = {cf.f(w)}",
              f"{i}Size.Height = {cf.f(h)}", f"{i}Size.PlatformDefault = False", f"{i}TabOrder = {order}"]
        L += [i + s for s in p.get("fmx", [])]
        L.append(f"{ind}end")
        return L
    L = _fmx(c, ind, order)
    if k == "edit":
        extra = []
        if p.get("text"):
            extra.append(f"{ind}  Text = {cf.q(p['text'])}")
        if p.get("prompt"):
            extra.append(f"{ind}  TextPrompt = {cf.q(p['prompt'])}")
        L[-1:-1] = [f"{ind}  TabOrder = {order}"] + extra + ([f"{ind}  OnChangeTracking = {p['change']}"] if p.get("change") else [])
        L = [s for s in L if not s.strip().startswith("OnChange = ")]
    L[-1:-1] = [f"{ind}  {s}" for s in p.get("fmx_lines", [])]
    return L


def vcl(c, ind, order):
    k, p = c["kind"], c["p"]
    if k == "comp":
        return comp(c, ind)
    if k == "memo":
        c = dict(c, kind="fnc", p=dict(p, cls="TMemo", vcl=[
            f"Font.Height = -{p.get('size', 13)}", "Font.Name = 'Consolas'", "ParentFont = False", "ReadOnly = True",
            "ScrollBars = ssBoth", "WordWrap = False"]))
        return vcl(c, ind, order)
    if k == "fnc":
        x, y, w, h = c["rect"]
        L = [f"{ind}object {c['name']}: {p['cls']}"]
        i = ind + "  "
        L += [f"{i}Left = {x}", f"{i}Top = {y}", f"{i}Width = {w}", f"{i}Height = {h}"]
        if any(c["margins"]):
            L.append(f"{i}AlignWithMargins = True")
            for side, v in zip(("Left", "Top", "Right", "Bottom"), c["margins"]):
                L.append(f"{i}Margins.{side} = {v}")
        if c["align"] != "None":
            L.append(f"{i}Align = al{c['align']}")
        L.append(f"{i}TabOrder = {order}")
        L += [i + s for s in p.get("vcl", [])]
        L.append(f"{ind}end")
        return L
    L = _vcl(c, ind, order)
    if k == "edit":
        extra = [f"{ind}  TabOrder = {order}"]
        if p.get("text"):
            extra.append(f"{ind}  Text = {cf.q(p['text'])}")
        if p.get("prompt"):
            extra.append(f"{ind}  TextHint = {cf.q(p['prompt'])}")
        L[-1:-1] = extra
    L[-1:-1] = [f"{ind}  {s}" for s in p.get("vcl_lines", [])]
    return L


cf.fmx, cf.vcl = fmx, vcl


class Demo:
    def __init__(self, family, folder, caption, crumb, title, description, settings_width=260, last_action=True,
                 events=("FormCreate",), destroy=False):
        self.family, self.folder = family, folder
        self.caption, self.crumb, self.title, self.description = caption, crumb, title, description
        self.sw, self.last_action, self.destroy = settings_width, last_action, destroy
        cf.F.clear()

    def add(self, name, kind, parent, align, rect, margins=(0, 0, 0, 0), **p):
        cf.F.append(dict(name=name, kind=kind, parent=parent, align=align, rect=rect, margins=margins, p=p))

    def _block(self, gen, parent, ind):
        L = []
        n = 0
        for c in cf.F:
            if c["parent"] == parent:
                L += gen(c, ind, n)
                n += 1
        return L

    def _inherited(self, is_fmx):
        g = cf.fmx if is_fmx else cf.vcl
        cls = (lambda k: cf.FMX_CLASS[k]) if is_fmx else (lambda k: cf.VCL_CLASS[k])
        txt = "Text" if is_fmx else "Caption"
        L = [f"  inherited DemoHeader: {cls('box')}", f"    inherited DemoTexts: {cls('box')}"]
        for n, v in (("DemoCrumb", self.crumb), ("DemoTitle", self.title), ("DemoDescription", self.description)):
            L += [f"      inherited {n}: {cls('label')}", f"        {txt} = {cf.q(v)}", "      end"]
        L += ["    end", "  end", f"  inherited SettingsPanel: {cls('card')}"]
        if self.sw != 260:
            L.append(f"    Size.Width = {cf.f(self.sw)}" if is_fmx else f"    Width = {self.sw}")
            if is_fmx:
                L.append("    Size.PlatformDefault = False")
        if not self.last_action:
            L += [f"    inherited LastActionPanel: {cls('box')}", "      Visible = False", "    end"]
        L += self._block(g, None, "    ")
        L += ["  end", f"  inherited DemoContent: {cls('box')}"]
        L += self._block(g, "content", "    ")
        L += ["  end"]
        return L

    def write(self):
        d = REPO / "Shared Code" / "Form Unit" / self.family / self.folder
        ev = ["  OnCreate = FormCreate"] + (["  OnDestroy = FormDestroy"] if self.destroy else [])
        F = ["inherited Form1: TForm1", f"  Caption = {cf.q(self.caption)}"] + ev + ["  DesignerMasterStyle = 0"]
        F += self._inherited(True) + self._block(cf.fmx, "form", "  ") + ["end", ""]
        (d / "UDemo.fmx").write_bytes(("\ufeff" + "\r\n".join(F)).encode("utf-8"))
        V = ["inherited Form1: TForm1", f"  Caption = {cf.q(self.caption)}"] + ev + ["  TextHeight = 15"]
        V += self._inherited(False) + self._block(cf.vcl, "form", "  ") + ["end", ""]
        # the form file is shared with WEB: the frame sets what only VCL panels publish (SetPanelLook)
        V = [v for v in V if v.strip() not in ("BevelOuter = bvNone", "ParentBackground = False", "ParentColor = True")]
        (d / "UDemo.dfm").write_bytes(("\ufeff" + "\r\n".join(V)).encode("utf-8"))
        print("written", d)
