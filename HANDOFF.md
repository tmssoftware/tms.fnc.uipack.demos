# Feature demo pilot (UI Pack)

Done: code card in the demo frame; demos Bands and Fixed Columns and Kanban Database (FMX, VCL, WEB). READMEs, root index and sibling lists updated.
Half done: nothing.
Results: compiled with Delphi 13 and 12, win32 and win64 and WEB, no hints or warnings; walked at 100 and 150 %, light and dark.
Existing demos without code lines (Merging and Kanban Board, FMX and VCL) are pixel-identical to the start of the branch.
Pitfalls: the demo table demo_families.json of the harness needs the rows of the new demos, else a full README run removes the links.
Findings for the products (no workaround in the demos):
- TTMSFNCDataGrid: cells with TextAligns[c, r] keep the fill and text colour of the previous theme after a theme switch.
- TTMSFNCComboBox, csDropDownList: Enter in the open list changes the text without OnChange (TreeviewKeyUp).
- TTMSFNCComboBox: Items[i] := ... resets ItemIndex to -1.
- TTMSFNCKanbanBoardDatabaseAdapter: a text field as Item.Column raises, AsInteger is read before OnFieldsToColumn.
- TTMSFNCDataGrid with the new-row line: after adding, deleting and a theme switch the row indicator stands one row too low.
- Open: VCL Kanban, the first drag after the start only selects the card (seen with posted messages, not with a real mouse).
Decisions for the user: none.
Lessons: see PATTERN.md of the pilot. This file goes before the merge.
