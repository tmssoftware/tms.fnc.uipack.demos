from corelib import Demo

d = Demo("Theming and styles", "Theme Your Own Control", "TMS FNC Core - Theme Your Own Control",
         "Core / Theming and styles", "Theme Your Own Control",
         "A custom control that follows the theme: bindings, shape, text roles, status colours and theme icons",
         settings_width=300)
W = 272


def caption(name, text, top=16):
    d.add(name, "label", None, "Top", (14, 0, W, 22), (14, top, 14, 0), text=text, size=13, semibold=True)


def combo(name, items, index=0):
    d.add(name, "combo", None, "Top", (14, 0, W, 32), (14, 8, 14, 0), items=items, index=index, change="SettingChange")


def button(name, text, click):
    d.add(name, "button", None, "Top", (14, 0, W, 32), (14, 8, 14, 0), text=text, click=click)


def note(name, text, h):
    d.add(name, "label", None, "Top", (14, 0, W, h), (14, 8, 14, 0), text=text, size=12, wrap=True, top=True)


caption("RoleCaption", "Text role of the cards", 14)
combo("RoleCombo", ["Primary", "Secondary", "Tertiary", "Accent"], 1)
caption("IconCaption", "Icon state")
combo("IconCombo", ["Normal", "Hover", "Selected", "Disabled"])
caption("ThemeCaption", "Theme")
combo("ThirdCombo", ["Third card: themed", "Third card: as dropped"])
combo("ScrollCombo", ["Scroll bar: themed", "Scroll bar: classic"])
button("KeepFillButton", "Keep my fill on the first card", "KeepFillButtonClick")
note("ThemeNote", "As dropped: ThemingEnabled = False. KeepValues: the developer's fill stays under every theme.", 36)
caption("HintCaption", "Hint and popup")
button("HintButton", "Show a hint at the first card", "HintButtonClick")
button("PopupButton", "Open a popup", "PopupButtonClick")
note("HintNote", "The hint window and the popup frame take the colours of the theme.", 36)

C = "content"
d.add("CardRow", "box", C, "Top", (0, 0, 764, 190))
d.add("ScrollCaption", "label", C, "Top", (0, 214, 764, 22), (0, 24, 0, 0), text="Scroll bar", size=13, semibold=True)
d.add("ScrollBar", "fnc", C, "Top", (0, 244, 748, 18), (0, 8, 16, 0), cls="TTMSFNCScrollBar",
      fmx=["Kind = sbkHorizontal", "Max = 100.000000000000000000", "PageSize = 20.000000000000000000",
           "Value = 30.000000000000000000", "OnValueChanged = ScrollBarValueChanged"],
      vcl=["Kind = sbkHorizontal", "Max = 100.000000000000000000", "PageSize = 20.000000000000000000",
           "Value = 30.000000000000000000", "OnValueChanged = ScrollBarValueChanged"])
d.add("ScrollText", "label", C, "Top", (0, 270, 748, 40), (0, 8, 16, 0), size=12, wrap=True, top=True,
      text="Under a theme the scroll bar takes the Modern look: a slim thumb on the surface, chevrons on hover; "
           "without a theme the classic one.")
d.add("TokensCaption", "label", C, "Top", (0, 334, 764, 22), (0, 24, 0, 0), text="What the control gets from the theme",
      size=13, semibold=True)
d.add("TokensText", "label", C, "Top", (0, 364, 748, 100), (0, 8, 16, 0), text=" ", size=12, wrap=True, top=True)
d.add("PopupContent", "card", C, "None", (0, 490, 280, 112))
d.add("PopupTitle", "label", "PopupContent", "Top", (16, 12, 248, 22), (16, 12, 16, 0), text="Themed popup", size=13,
      semibold=True)
d.add("PopupText", "label", "PopupContent", "Client", (16, 42, 248, 58), (16, 8, 16, 12), size=12, wrap=True, top=True,
      text="Any control can be the content; the frame, its shadow and the rounded corners follow the theme.")
d.add("Popup", "comp", "form", "None", (40, 600, 0, 0), cls="TTMSFNCPopup",
      props=["ContentControl = PopupContent", "Placement = ppBottom"])
d.write()
