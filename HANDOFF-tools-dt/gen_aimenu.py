from corelib import Demo

d = Demo("AI", "AI Menu Studio", "TMS FNC Core - AI Menu Studio", "Core / AI", "AI Menu Studio",
         "Ask for a change, review the plan, hold to preview, apply or undo; promptable fields and a drop zone",
         settings_width=300, last_action=False, destroy=True)
W = 272


def caption(name, text, top=16):
    d.add(name, "label", None, "Top", (14, 0, W, 22), (14, top, 14, 0), text=text, size=13, semibold=True)


def fnc(name, cls, parent, align, rect, margins, lines):
    d.add(name, "fnc", parent, align, rect, margins, cls=cls, fmx=lines, vcl=lines)


caption("GoalCaption", "Ask for a change", 14)
d.add("GoalEdit", "edit", None, "Top", (14, 0, W, 30), (14, 8, 14, 0), prompt="a brunch menu, make it vegan, ...",
      fmx_lines=["OnKeyDown = GoalEditKeyDown"], vcl_lines=["OnKeyPress = GoalEditKeyPress"])
d.add("PlanRow", "box", None, "Top", (14, 0, W, 32), (14, 8, 14, 0))
d.add("PlanButton", "button", "PlanRow", "Left", (0, 0, 128, 32), (0, 0, 8, 0), text="Plan", click="PlanButtonClick")
d.add("CancelButton", "button", "PlanRow", "Left", (136, 0, 128, 32), text="Cancel", click="CancelButtonClick")
d.add("StatusText", "label", None, "Top", (14, 0, W, 52), (14, 8, 14, 0), size=12, wrap=True, top=True,
      text="Type what the menu should become and choose Plan. Nothing changes before you accept the plan.")
caption("StyleCaption", "Style: a value or a phrase")
styles = [("Accent", "Accent", "aivkColor", "the accent colour of the menu card"),
          ("Size", "Title size", "aivkSize", "the font size of the menu title, in points"),
          ("Tagline", "Tagline", "aivkText", "the tagline under the name of the menu")]
for key, label, kind, context in styles:
    d.add(key + "Row", "box", None, "Top", (14, 0, W, 58), (14, 4, 14, 0))
    d.add(key + "Label", "label", key + "Row", "Left", (0, 0, 64, 30), (0, 0, 8, 28), text=label, size=12)
    fnc(key + "Edit", "TTMSFNCAIPromptEdit", key + "Row", "Client", (72, 0, 200, 58), (0, 0, 0, 0),
        [f"ValueKind = {kind}", f"Context = '{context}'", "OnAfterApply = FieldApplied"])
caption("DropCaption", "Drop a file")
fnc("DropZone", "TTMSFNCAIDropZone", None, "Top", (14, 0, W, 92), (14, 8, 14, 0),
    ["Kinds = [adkCSV, adkImage, adkText]", "OnGetActions = DropZoneGetActions",
     "OnActionSelected = DropZoneActionSelected"])
d.add("SampleButton", "button", None, "Top", (14, 0, W, 30), (14, 8, 14, 0), text="Try the sample CSV",
      click="SampleButtonClick")

C = "content"
d.add("SideBox", "box", C, "Right", (404, 0, 360, 616), (16, 0, 0, 0))
fnc("ChoiceCards", "TTMSFNCAIChoiceCards", "SideBox", "Top", (0, 0, 360, 250), (0, 0, 0, 8),
    ["Visible = False", "OnChoice = ChoiceCardsChoice", "OnNoneOfThese = ChoiceCardsNoneOfThese"])
d.add("LensBar", "box", "SideBox", "Bottom", (0, 580, 360, 36), (0, 8, 0, 0))
fnc("PreviewLens", "TTMSFNCAIPreviewLens", "LensBar", "Left", (0, 4, 150, 28), (0, 4, 8, 4),
    ["OnBeginPreview = PreviewLensBeginPreview", "OnEndPreview = PreviewLensEndPreview"])
d.add("UndoButton", "button", "LensBar", "Right", (270, 2, 90, 32), (0, 2, 0, 2), text="Undo", click="UndoButtonClick")
d.add("ApplyButton", "button", "LensBar", "Right", (162, 2, 100, 32), (0, 2, 8, 2), text="Apply all",
      click="ApplyButtonClick")
fnc("PlanView", "TTMSFNCAIPlanView", "SideBox", "Client", (0, 258, 360, 314), (0, 0, 0, 0),
    ["Actions = [apvaAccept, apvaSkip, apvaUndo, apvaPreview, apvaDetails]", "OnStepAction = PlanViewStepAction",
     "OnStepChanged = PlanViewStepChanged"])
d.write()
