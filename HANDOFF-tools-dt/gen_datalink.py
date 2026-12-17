from corelib import Demo

d = Demo("Data binding and forms", "DataLink CSV and JSON", "TMS FNC Core - DataLink CSV and JSON",
         "Core / Data binding and forms", "DataLink CSV and JSON",
         "A CSV or JSON file feeds a TTMSFNCDataSet: fields from the file, navigation, editing, saving back",
         settings_width=300)
W = 272


def caption(name, text, top=16):
    d.add(name, "label", None, "Top", (14, 0, W, 22), (14, top, 14, 0), text=text, size=13, semibold=True)


def button(name, text, parent=None, align="Top", w=W, margins=(14, 8, 14, 0)):
    d.add(name, "button", parent, align, (14, 0, w, 32), margins, text=text, click=name + "Click")


caption("SourceCaption", "Source", 14)
d.add("SourceCombo", "combo", None, "Top", (14, 0, W, 32), (14, 8, 14, 0),
      items=["CSV file (TTMSFNCDataLinkCSV)", "JSON file (TTMSFNCDataLinkJSON)"], index=0, change="SourceComboChange")
d.add("FileText", "label", None, "Top", (14, 0, W, 36), (14, 8, 14, 0), text=" ", size=12, wrap=True, top=True)
caption("ChangesCaption", "Changes")
d.add("SaveCombo", "combo", None, "Top", (14, 0, W, 32), (14, 8, 14, 0),
      items=["AutoSaveChanges: every post to the file", "Changes stay in the dataset"], index=0,
      change="SaveComboChange")
button("RestockButton", "Restock the current product (+10)")
button("AppendButton", "Append a product")
button("DeleteButton", "Delete the current product")
button("ReloadButton", "Reload the file")
d.add("ChangesNote", "label", None, "Top", (14, 0, W, 52), (14, 8, 14, 0), size=12, wrap=True, top=True,
      text="Edit, Post, Append and Delete are the TDataSet calls; the link writes the records in the format of the "
           "file.")
caption("NavigateCaption", "Navigate")
d.add("NavigateRow", "box", None, "Top", (14, 0, W, 32), (14, 8, 14, 0))
for i, n in enumerate(["First", "Prior", "Next", "Last"]):
    button(n + "Button", n, "NavigateRow", "Left", 62, (0, 0, 8 if i < 3 else 0, 0))

C = "content"
d.add("RecordsBox", "box", C, "Left", (0, 0, 360, 616), (0, 0, 16, 0))
d.add("RecordsCaption", "label", "RecordsBox", "Top", (0, 0, 360, 22), text="Records of the TTMSFNCDataSet", size=13,
      semibold=True)
d.add("RecordsNote", "label", "RecordsBox", "Bottom", (0, 564, 360, 52), (0, 8, 0, 0), size=12, wrap=True, top=True,
      text="The field types come from the link: a CSV file gives strings, a JSON file numbers and strings. "
           "The current record is marked.")
d.add("RecordsMemo", "memo", "RecordsBox", "Client", (0, 30, 360, 526), (0, 8, 0, 0))
d.add("FileCaption", "label", C, "Top", (376, 0, 388, 22), text="The file", size=13, semibold=True)
d.add("FileStatus", "label", C, "Top", (376, 30, 388, 22), (0, 8, 0, 0), text=" ", size=12)
d.add("FileMemo", "memo", C, "Client", (376, 60, 388, 556), (0, 8, 0, 0))
d.write()
