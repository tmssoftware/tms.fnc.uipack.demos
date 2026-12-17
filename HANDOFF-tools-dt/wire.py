"""wire.py <demo name>: the project files of a Navigation and layout demo go from UDemoLayout to the demo frame
(FMX, VCL, WEB .dpr and .dproj), as the Knob pilot. Bytes in, bytes out: encoding and line endings stay."""
import sys
from pathlib import Path

import os
REPO = Path(os.environ.get("REPO", r"E:\Delphi\tms.fnc.uipack.demos-theming-p5"))
FAMILY = sys.argv[2] if len(sys.argv) > 2 else "Theming and styles"
CORE = "core" in str(REPO)
demo = sys.argv[1]
SHARED = "..\\..\\..\\Shared Code\\"
LAYOUT = SHARED + "Business Logic\\Demo Layout\\UDemoLayout.pas"
FRAME = SHARED + "Business Logic\\Demo Frame\\"
UNIT = SHARED + f"Form Unit\\{FAMILY}\\{demo}\\UDemo.pas"
NL = "\r\n"


def swap(path, pairs):
    data = path.read_bytes()
    for old, new in pairs:
        o, n = old.encode("utf-8"), new.encode("utf-8")
        if data.count(o) != 1:
            raise SystemExit(f"{path}: expected one '{old[:60]}...', found {data.count(o)}")
        data = data.replace(o, n)
    path.write_bytes(data)
    print("wired", path.relative_to(REPO))


def dpr(form_note, unit_old, unit_new):
    return [(f"  UDemoLayout in '{LAYOUT}',{NL}",
             ("" if CORE else f"  UDemoThemes in '{FRAME}UDemoThemes.pas',{NL}") + f"  UDemoFrame in '{FRAME}UDemoFrame.pas' {form_note},{NL}"),
            ] + ([(unit_old, unit_new)] if unit_old != unit_new else [])


def refs(form_type, design=""):
    pad = " " * 8
    frame = (("" if CORE else f'{pad}<DCCReference Include="{FRAME}UDemoThemes.pas"/>{NL}') +
             f'{pad}<DCCReference Include="{FRAME}UDemoFrame.pas">{NL}'
             f'{pad}    <Form>DemoFrameForm</Form>{NL}{pad}    <FormType>{form_type}</FormType>{NL}{design}'
             f'{pad}</DCCReference>{NL}')
    return [(f'{pad}<DCCReference Include="{LAYOUT}"/>{NL}', frame)]


for fw in ("FMX", "VCL", "WEB"):
    folder = REPO / fw / FAMILY / demo
    if not folder.exists():
        print("no", fw, "project")
        continue
    proj = next(folder.glob("*.dproj"))
    main = proj.with_suffix(".dpr")
    pad = " " * 8
    if fw == "FMX":
        swap(main, dpr("{DemoFrameForm}", "", ""))
        swap(proj, refs("fmx"))
    elif fw == "VCL":
        swap(main, dpr("{DemoFrameForm}", f"  UDemo in '{UNIT}';", f"  UDemo in '{UNIT}' {{Form1}};"))
        swap(proj, refs("dfm") + [(f'{pad}<DCCReference Include="{UNIT}"/>{NL}',
                                   f'{pad}<DCCReference Include="{UNIT}">{NL}{pad}    <Form>Form1</Form>{NL}'
                                   f'{pad}    <FormType>dfm</FormType>{NL}{pad}</DCCReference>{NL}')])
    else:
        swap(main, dpr("{DemoFrameForm: TWebForm} {*.html}", "", ""))
        deploy_index = (f'{pad * 2}<DeployFile LocalName="index.html" Configuration="Debug" Class="ProjectFile">{NL}'
                        f'{pad * 2}    <Platform Name="Win32">{NL}{pad * 3}<RemoteDir>.\\</RemoteDir>{NL}'
                        f'{pad * 3}<Overwrite>true</Overwrite>{NL}{pad * 2}    </Platform>{NL}{pad * 2}</DeployFile>{NL}')
        swap(proj, refs("dfm", f"{pad}    <DesignClass>TWebForm</DesignClass>{NL}") + [
            (f'{pad}<None Include="index.html"/>{NL}', f'{pad}<None Include="index.html"/>{NL}{pad}<None Include="README.md"/>{NL}'),
            (deploy_index, deploy_index + deploy_index.replace("index.html", "README.md"))])
