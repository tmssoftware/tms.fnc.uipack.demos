# Lane DT hand-over tools (not for the merge)

The generators of the designer-built forms of lane DT, so a form can be made again or changed the same way. They
were run from a scratch folder: paths at the top of each script name the worktrees and the scratch folder.

- `formlib.py` (UI Pack, from lane DN, plus colours and form properties), `gen_pickers.py`, `gen_studio.py`,
  `gen_brand.py`, `gen_surface.py`: the UI Pack "Theming and styles" forms (FMX, and the DFM through the DFM
  substitutions of formlib).
- `corelib.py` + `coreframe_lib.py` (the Core frame generator of lane DF without its main): Core demo forms with
  native controls inheriting the Core frame; `gen_styles.py`, `gen_tyoc.py`, `gen_datalink.py`, `gen_aimenu.py`.
- `wire.py` (projects from UDemoLayout to the frame; `REPO=<Core demos>` for Core), `putpas.py` (unit as UTF-8 BOM
  CRLF), `ctl.py` (README Controls line of one demo), `fields.py` (published fields of a form).
- `check.sh` (democheck compile win32 / win64 / WEB + `hints.py`), `clip.sh` + `clip_driver.py` + `DFClip.pas`
  (clip check, `CLIPDEF=CORE_FRAME` for the Core frame), `clipfilter.py`.
- `probe.lpr` / `probe.lpi`: the LCL frame probe; build with lazbuild `--primary-config-path=<lcl_check.py out>/lazconfig`.

demodesign.py / DemoFormDump.pas (dangling commit 1b1bbfc) were not restored: they belong in the harness
(tms.environment), which this lane does not commit to.
