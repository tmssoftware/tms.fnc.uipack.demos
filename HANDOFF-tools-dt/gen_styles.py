from corelib import Demo

d = Demo("Theming and styles", "Styles Manager", "TMS FNC Core - Styles Manager", "Core / Theming and styles",
         "Styles Manager", "A theme name in Style, a legacy style file, a theme made from it and AdaptToStyle",
         settings_width=300)
W = 272
d.add("SourceCaption", "label", None, "Top", (14, 14, W, 22), (14, 14, 14, 0), text="Where the look comes from",
      size=13, semibold=True)
d.add("SourceCombo", "combo", None, "Top", (14, 44, W, 32), (14, 8, 14, 0),
      items=["The application theme", "Style = a theme name", "StyleResource = a style file",
             "A theme made from the style file"], index=0, change="SourceComboChange")
d.add("SourceNote", "label", None, "Top", (14, 84, W, 170), (14, 8, 14, 0), size=12, wrap=True, top=True,
      text="A theme name in Style gives the form its own theme over the application theme: the header still "
           "changes the theme behind it. A style file (Office 2019 Black) sets the colours of the controls it knows "
           "and of the form, as the developer's values that stay under every theme until the demo restarts. "
           "ThemeFromStyleText reads the same file into a theme.")
d.add("FrameworkCaption", "label", None, "Top", (14, 270, W, 22), (14, 16, 14, 0), text="Framework style", size=13,
      semibold=True)
d.add("AdaptCombo", "combo", None, "Top", (14, 300, W, 32), (14, 8, 14, 0),
      items=["Scroll bars: their own look", "Scroll bars: AdaptToStyle"], index=0, change="AdaptComboChange")
d.add("AdaptNote", "label", None, "Top", (14, 340, W, 54), (14, 8, 14, 0), size=12, wrap=True, top=True,
      text="AdaptToStyle reads the fill, stroke and font colours of the active FMX or VCL style instead of the "
           "control's own appearance.")

C = "content"
d.add("VertScrollBar", "fnc", C, "Right", (786, 0, 18, 598), (8, 0, 0, 18), cls="TTMSFNCScrollBar",
      fmx=["Kind = sbkVertical", "Max = 100.000000000000000000", "PageSize = 25.000000000000000000",
           "Value = 20.000000000000000000"],
      vcl=["Kind = sbkVertical", "Max = 100.000000000000000000", "PageSize = 25.000000000000000000",
           "Value = 20.000000000000000000"])
d.add("HorzScrollBar", "fnc", C, "Bottom", (0, 598, 804, 18), (0, 8, 0, 0), cls="TTMSFNCScrollBar",
      fmx=["Kind = sbkHorizontal", "Max = 100.000000000000000000", "PageSize = 25.000000000000000000",
           "Value = 60.000000000000000000"],
      vcl=["Kind = sbkHorizontal", "Max = 100.000000000000000000", "PageSize = 25.000000000000000000",
           "Value = 60.000000000000000000"])
d.add("CardRow", "box", C, "Top", (0, 0, 778, 168))
cards = [("Surface", "Cards and texts of this demo take the surface, border and text colours of the theme in "
                     "effect."),
         ("Border", "A style file knows the released FNC controls, such as the scroll bars, and the form: a theme "
                    "colours everything."),
         ("Text", "While Style names a theme, switch the theme in the header: the form keeps its own theme, the "
                  "application theme changes behind it.")]
for i, (title, text) in enumerate(cards, 1):
    d.add(f"Card{i}", "card", "CardRow", "Left", (0 + (i - 1) * 256, 0, 240, 168), (0, 0, 16, 0))
    d.add(f"Card{i}Title", "label", f"Card{i}", "Top", (16, 14, 208, 22), (16, 14, 16, 0), text=title, size=13,
          semibold=True)
    d.add(f"Card{i}Text", "label", f"Card{i}", "Client", (16, 44, 208, 110), (16, 8, 16, 14), text=text, size=12,
          wrap=True, top=True)
d.add("StateCaption", "label", C, "Top", (0, 192, 778, 22), (0, 24, 0, 0), text="In effect", size=13, semibold=True)
d.add("StateText", "label", C, "Top", (0, 222, 778, 80), (0, 8, 0, 0), text=" ", size=13, wrap=True, top=True)
d.write()
