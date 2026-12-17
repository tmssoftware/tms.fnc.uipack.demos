"""Scratch helper of lane DN: writes the FMX form of a demo on the demo frame (plain numbers, computed from the
alignment), then fmx2dfm.py makes the DFM and rewrites the FMX numbers as floats.

    f = Form("Breadcrumb", "Theming and styles", "one line of description")
    s = f.settings; s.caption("SeparatorCaption", "Separator"); ...
    c = f.content;  card = c.panel("Card", "Client", plain=False); ...
    f.write()
"""
import subprocess, sys
from pathlib import Path

REPO = Path(r"E:\Delphi\tms.fnc.uipack.demos-theming-p5")
FMX2DFM = Path(r"C:\Users\piete\tms.environment-rev\workspaces\delphi\harness\demos\frame\fmx2dfm.py")


def q(s):
    """A Delphi form string: quotes doubled, characters above ASCII as #code."""
    out, run = [], ""
    for ch in s:
        if ord(ch) > 126 or ord(ch) < 32:
            if run:
                out.append("'" + run + "'"); run = ""
            out.append("#" + str(ord(ch)))
        else:
            run += "''" if ch == "'" else ch
    if run or not out:
        out.append("'" + run + "'")
    return "".join(out)


class Box:
    """A control (or inherited container) with the free rectangle its aligned children still have."""

    def __init__(self, name, cls, w, h, head="object", align=None, m=(0, 0, 0, 0), x=0, y=0, props=(), geo=True):
        self.name, self.cls, self.head, self.align, self.m = name, cls, head, align, m
        self.x, self.y, self.w, self.h = x, y, w, h
        self.props, self.kids, self.geo = list(props), [], geo
        self.free = [0, 0, w, h]

    def inset(self, l, t, r, b):
        """The children are laid out inside this inner rectangle (a container with a header or padding)."""
        self.free = [l, t, self.w - r, self.h - b]
        return self

    def add(self, name, cls, align=None, w=0, h=0, m=(0, 0, 0, 0), x=0, y=0, props=(), geo=True, head="object"):
        l, t, r, b = self.free
        ml, mt, mr, mb = m
        if align == "Top":
            x, y, w = l + ml, t + mt, r - l - ml - mr
            self.free[1] = y + h + mb
        elif align == "Bottom":
            x, y, w = l + ml, b - mb - h, r - l - ml - mr
            self.free[3] = y - mt
        elif align == "Left":
            x, y, h = l + ml, t + mt, b - t - mt - mb
            self.free[0] = x + w + mr
        elif align == "Right":
            x, y, h = r - mr - w, t + mt, b - t - mt - mb
            self.free[2] = x - ml
        elif align == "Client":
            x, y, w, h = l + ml, t + mt, r - l - ml - mr, b - t - mt - mb
        k = Box(name, cls, w, h, head, align, m, x, y, props, geo)
        self.kids.append(k)
        return k

    def prop(self, *lines):
        self.props += lines
        return self

    # ---- the parts every demo uses -------------------------------------------------------------------------------
    def text(self, name, text, align="Top", h=20, w=200, m=(0, 0, 0, 0), size=13, role=None, bold=False, center=False,
             wrap=False, x=0, y=0, props=()):
        p = ["TabStop = False"]
        if role:
            p.append(f"TextRole = {role}")
        p.append(f"Font.Size = {size}")
        p.append("HorizontalTextAlign = " + ("gtaCenter" if center else "gtaLeading"))
        if wrap:
            p += ["VerticalTextAlign = gtaLeading", "WordWrapping = True"]
        else:
            p.append("Trimming = gttCharacter")
        p += ["Fill.Kind = gfkNone", "Stroke.Kind = gskNone"]
        p += list(props)
        p.append("Text = " + q("<b>" + text + "</b>" if bold else text))
        return self.add(name, "TTMSFNCHTMLText", align, w, h, m, x, y, p)

    def caption(self, name, text, top=14, side=14):
        """A section caption of the settings panel (13 px bold)."""
        return self.text(name, text, h=20, m=(side, top, side, 0), bold=True)

    def note(self, name, text, h, top=4, side=14, size=12, align="Top", bottom=0):
        """Secondary text that wraps."""
        return self.text(name, text, align=align, h=h, m=(side, top, side, bottom), size=size, role="gtrSecondary", wrap=True)

    def _tick(self, cls, name, text, checked, on, h, group=None, side=14, top=0, props=()):
        if h is None:
            h = 28 if len(text) <= 30 else 44
        p = []
        if checked:
            p.append("Checked = True")
        if group:
            p.append(f"GroupName = {q(group)}")
        p += [f"Text = {q(text)}", "WordWrapping = True"]
        p += list(props)
        if on:
            p.append(f"OnChange = {on}")
        return self.add(name, cls, "Top", 0, h, (side, top, side, 0), props=p)

    def check(self, name, text, checked=False, on="SettingChange", h=None, **kw):
        return self._tick("TTMSFNCCheckBox", name, text, checked, on, h, **kw)

    def radio(self, name, text, group, checked=False, on="SettingChange", h=None, **kw):
        return self._tick("TTMSFNCRadioButton", name, text, checked, on, h, group=group, **kw)

    def button(self, name, text, on, top=10, side=14, h=32, align="Top", w=0, m=None, props=()):
        p = [f"Text = {q(text)}"] + list(props)
        if on:
            p.append(f"OnClick = {on}")
        return self.add(name, "TTMSFNCButton", align, w, h, m or (side, top, side, 0), props=p)

    def panel(self, name, align="Top", w=0, h=0, m=(0, 0, 0, 0), plain=True, x=0, y=0, props=()):
        p = ["TabStop = False"] + list(props) + ["Header.Visible = False"]
        if plain:
            p += ["Fill.Kind = gfkNone", "Stroke.Kind = gskNone"]
        return self.add(name, "TTMSFNCPanel", align, w, h, m, x, y, p)

    # ---- output ------------------------------------------------------------------------------------------------------
    def emit(self, out, level):
        ind = "  " * level
        out.append(f"{ind}{self.head} {self.name}: {self.cls}")
        ind += "  "
        if self.head == "object" and self.geo:
            if self.align:
                out.append(f"{ind}Align = {self.align}")
            for side, v in zip(("Left", "Top", "Right", "Bottom"), self.m):
                if v:
                    out.append(f"{ind}Margins.{side} = {v}")
            out += [f"{ind}Position.X = {self.x}", f"{ind}Position.Y = {self.y}", f"{ind}Size.Width = {self.w}",
                    f"{ind}Size.Height = {self.h}", f"{ind}Size.PlatformDefault = False"]
        for p in self.props:
            out += [ind + line for line in p.split("\n")]
        for k in self.kids:
            k.emit(out, level + 1)
        out.append(f"{'  ' * level}end")


class Stack(Box):
    """A TTMSFNCStackPanel: it arranges its children itself, in the order of the form file, with their margins."""

    def setup(self, horizontal, gap, stretch):
        self.horizontal, self.gap, self.stretch, self.cur = horizontal, gap, stretch, 0
        return self

    def add(self, name, cls, align=None, w=0, h=0, m=(0, 0, 0, 0), x=0, y=0, props=(), geo=True, head="object"):
        ml, mt, mr, mb = m
        if self.horizontal:
            x, y = self.cur + ml, mt
            if self.stretch:
                h = self.h - mt - mb
            self.cur = x + w + mr + self.gap
        else:
            x, y = ml, self.cur + mt
            if self.stretch:
                w = self.w - ml - mr
            self.cur = y + h + mb + self.gap
        k = Box(name, cls, w, h, head, None, m, x, y, props, geo)
        self.kids.append(k)
        return k


def stack(parent, name, align="Top", w=0, h=0, m=(0, 0, 0, 0), horizontal=False, gap=8, alignment="lpaStretch", props=(),
          cls=Stack):
    """Adds a stack panel to parent (gap 8 and lpaStretch are the control's defaults)."""
    p = []
    if horizontal:
        p.append("Orientation = spnoHorizontal")
    if gap != 8:
        p.append(f"Gap = {gap}")
    if alignment != "lpaStretch":
        p.append(f"Alignment = {alignment}")
    b = parent.add(name, "TTMSFNCStackPanel", align, w, h, m, props=p + list(props))
    k = cls(b.name, b.cls, b.w, b.h, b.head, b.align, b.m, b.x, b.y, b.props, b.geo)
    parent.kids[-1] = k
    return k.setup(horizontal, gap, alignment == "lpaStretch")


def items(prop, rows, level_props=None):
    """A collection property: rows are lists of property lines."""
    lines = [f"{prop} = <"]
    for i, row in enumerate(rows):
        lines.append("  item")
        lines += ["    " + r for line in row for r in line.split("\n")]
        lines.append("  end" + (">" if i == len(rows) - 1 else ""))
    return "\n".join(lines)


def strings(prop, values):
    lines = [f"{prop}.Strings = ("]
    lines += ["  " + q(v) + (")" if i == len(values) - 1 else "") for i, v in enumerate(values)]
    return "\n".join(lines)


def fmx_color(r, g, b):
    return "xFF%02X%02X%02X" % (r, g, b)


def vcl_color(r, g, b):
    return str(r | (g << 8) | (b << 16))


class Form:
    def __init__(self, name, family, desc, settings_width=260, last_action=True, on_create=False):
        self.name, self.family, self.desc, self.on_create = name, family, desc, on_create
        self.settings = Box("SettingsPanel", "TTMSFNCPanel", settings_width, 616, head="inherited")
        if settings_width != 260:
            self.settings.props.append(f"Size.Width = {settings_width}")
        self.last = last_action
        # the last action panel takes the bottom 74 px of the settings panel (64 + 10 margin)
        self.settings.free = [0, 0, settings_width, 616 - (74 if last_action else 0)]
        self.content = Box("DemoContent", "TTMSFNCPanel", 1100 - 12 - settings_width - 12 - 12, 616, head="inherited")
        self.dfm_subs = []  # (FMX text, DFM text) after the conversion: colours, framework names
        self.extra = []  # non-visual components of the form: Box(..., geo=False) with Left / Top props

    def component(self, name, cls, left, top, props=()):
        k = Box(name, cls, 0, 0, props=[f"Left = {left}", f"Top = {top}"] + list(props), geo=False)
        self.extra.append(k)
        return k

    def color(self, prop, r, g, b):
        """A colour property line for the FMX file; the DFM gets the VCL value."""
        line = f"{prop} = {fmx_color(r, g, b)}"
        self.dfm_subs.append((line, f"{prop} = {vcl_color(r, g, b)}"))
        return line

    def write(self):
        out = ["inherited Form1: TForm1", f"  Caption = {q('TMS FNC UI Pack - ' + self.name)}"]
        if self.on_create:
            out.append("  OnCreate = FormCreate")
        out += ["  " + l for l in getattr(self, "form_props", [])]
        out += ["  inherited DemoHeader: TTMSFNCPanel", "    inherited DemoTexts: TTMSFNCPanel"]
        for n, v in (("DemoCrumb", "UI Pack / " + self.family), ("DemoTitle", self.name), ("DemoDescription", self.desc)):
            out += [f"      inherited {n}: TTMSFNCHTMLText", f"        Text = {q(v)}", "      end"]
        out += ["    end", "  end"]
        if not self.last:
            self.settings.kids.insert(0, Box("LastActionPanel", "TTMSFNCPanel", 0, 0, head="inherited", props=["Visible = False"]))
        self.settings.emit(out, 1)
        self.content.emit(out, 1)
        for k in self.extra:
            k.emit(out, 1)
        out.append("end")
        folder = REPO / "Shared Code" / "Form Unit" / self.family / self.name
        fmx, dfm = folder / "UDemo.fmx", folder / "UDemo.dfm"
        fmx.write_text("\n".join(out) + "\n", encoding="utf-8", newline="\n")
        subprocess.run([sys.executable, "-I", str(FMX2DFM), str(fmx), str(dfm)], check=True)
        subprocess.run([sys.executable, "-I", str(FMX2DFM), str(fmx), "--floats"], check=True)
        if self.dfm_subs:
            d = dfm.read_bytes().decode("utf-8")
            for a, b in self.dfm_subs:
                assert a in d, a
                d = d.replace(a, b)
            dfm.write_bytes(d.encode("utf-8"))
        print("written", fmx, len(out), "lines")
