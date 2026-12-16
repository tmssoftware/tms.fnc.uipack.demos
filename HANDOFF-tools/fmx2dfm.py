"""fmx2dfm.py <in.fmx> <out.dfm> [--floats]: a VCL/WEB form file from an FMX one written with the FNC controls
(the subset the demo frame uses); --floats only rewrites the FMX file's numbers in the 18-digit float form and CRLF.
fmx2dfm.py <in.fmx> <out.lfm> --lcl [--drop Name,Name]: a Lazarus form file (BorderSpacing for the margins), without
the named components (and their children) and the properties that refer to them."""
import re, sys
from pathlib import Path

FLOAT = re.compile(r"^(\s*)(Position\.[XY]|Size\.(Width|Height)|Margins\.\w+|Padding\.\w+|Font\.Size|Opacity)\s*=\s*(-?[\d.]+)\s*$")

def floats(text):
    out = []
    for l in text.splitlines():
        m = FLOAT.match(l)
        if m:
            l = f"{m.group(1)}{m.group(2)} = {float(m.group(4)):.18f}"
        out.append(l)
    return "\r\n".join(out) + "\r\n"

ALIGN = {"Top": "alTop", "Bottom": "alBottom", "Left": "alLeft", "Right": "alRight", "Client": "alClient"}

def flush(indent, props, root):
    res = []
    d = dict(props)
    margins = {k: v for k, v in props if k.startswith("Margins.")}
    geo = [(n, d[k]) for n, k in (("Left", "Position.X"), ("Top", "Position.Y"), ("Width", "Size.Width"),
                                  ("Height", "Size.Height")) if k in d]
    done = False
    for k, v in props:
        if k in ("Position.X", "Position.Y", "Size.Width", "Size.Height", "Size.PlatformDefault"):
            if not done:
                res += [f"{indent}{n} = {int(float(x))}" for n, x in geo]
                if margins and LCL:
                    res += [f"{indent}BorderSpacing.{s} = {int(float(v))}" for s in ("Left", "Top", "Right", "Bottom")
                            for v in [margins.get('Margins.' + s, '0')] if float(v)]
                elif margins:
                    res.append(f"{indent}AlignWithMargins = True")
                    res += [f"{indent}Margins.{s} = {int(float(margins.get('Margins.' + s, '0')))}"
                            for s in ("Left", "Top", "Right", "Bottom")]
                done = True
            continue
        if any(v == x or v.endswith("." + x) for x in DROP):
            continue
        if k.startswith("Margins.") or k in ("FormFactor.Width", "FormFactor.Height", "FormFactor.Devices",
                                             "DesignerMasterStyle"):
            continue
        if k == "Align":
            v = ALIGN[v]
        elif k == "Position" and v == "ScreenCenter":
            v = "poScreenCenter"
        elif k == "Font.Size":
            k, v = "Font.Height", str(-int(float(v)))
        elif k == "Font.StyleExt":
            k, v = "Font.Name", "'Segoe UI Semibold'"
        res.append(f"{indent}{k} = {v}")
    if root == "object" and LCL:
        res += [f"{indent}LCLVersion = '4.4.0.0'"]
    elif root == "object":
        # no Font.Charset: pas2js (WEB) does not know DEFAULT_CHARSET
        res += [f"{indent}Font.Height = -11",
                f"{indent}Font.Name = 'Tahoma'", f"{indent}Font.Style = []", f"{indent}PixelsPerInch = 96",
                f"{indent}TextHeight = 13"]
    return res


def to_dfm(text):
    out, stack, cur, multi = [], [], None, None
    skip, coll = 0, False
    for l in text.splitlines():
        s = l.strip()
        ind = l[:len(l) - len(l.lstrip())]
        if skip:
            if coll:
                coll = not s.endswith(">")
            elif s.endswith("<"):
                coll = True
            elif s.startswith(("object ", "inherited ")):
                skip += 1
            elif s == "end":
                skip -= 1
            continue
        if s.startswith(("object ", "inherited ")) and s.split()[1].rstrip(":") in DROP:
            skip = 1
            continue
        if multi is not None:
            k, v = cur[1][-1]
            cur[1][-1] = (k, v + "\n" + l)
            if s.endswith(multi):
                multi = None
            continue
        if s.startswith(("object ", "inherited ")):
            if cur:
                out += flush(*cur)
            out.append(l)
            cur = (ind + "  ", [], None if stack else s.split()[0])
            stack.append(s)
            continue
        if s == "end":
            if cur:
                out += flush(*cur)
                cur = None
            out.append(l)
            stack.pop()
            continue
        k, v = [x.strip() for x in s.split("=", 1)]
        cur[1].append((k, v))
        if v.endswith("<"):
            multi = ">"
        elif v.endswith("("):
            multi = ")"
    return "\r\n".join("\n".join(out).split("\n")) + "\r\n"


LCL = "--lcl" in sys.argv
DROP = set(sys.argv[sys.argv.index("--drop") + 1].split(",")) if "--drop" in sys.argv else set()
src, dst = Path(sys.argv[1]), Path(sys.argv[2]) if len(sys.argv) > 2 and not sys.argv[2].startswith("--") else None
text = src.read_text(encoding="utf-8")
if "--floats" in sys.argv:
    src.write_bytes(floats(text).encode("utf-8"))
else:
    dst.write_bytes(to_dfm(text).encode("utf-8"))
