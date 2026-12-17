# TMS FNC UI Pack - Service Desk Details

[UI Pack demos](../../../../README.md) / [Master-detail](../../../../README.md#master-detail) / Service Desk Details

One detail view (TTMSFNCDetailView) beside the list controls of a service desk, each a master through its
MasterDetail: a tree of customers with their tickets (a customer shows its tickets, a ticket its comments through the
MasterDetail of the tree's ticket level), a ticket board (the comments of the selected card) and a list of agents
without a database (the open and the done tickets of an agent from OnGetDetailData), and a data grid of customers
that shows the details in its rows under captions over its columns (ColumnGroups). Sections split a detail into the
records and the record itself as a form that is edited in place (MasterDetail.Sections; Ctrl+PgDn / Ctrl+PgUp change
the section). Pick how the records show (grid, form, cards, tabs), where (beside, below, or in place of the list with
Back to return), the tool bar and editing.

At design time the same setup takes a few clicks: Data > Details in the context menu of a list control, or the Details
section of its quick setup (the lightning button).

## Controls

`TTMSFNCRadioButton`, `TTMSFNCCheckBox`, `TTMSFNCSegmentedControl`, `TTMSFNCSplitter`, `TTMSFNCDataGrid`, `TTMSFNCDetailView`, `TTMSFNCKanbanBoard`, `TTMSFNCListBox`

## Same family: Master-detail

- [Database Adapter Detail](../../../../FMX/Master-detail/Database%20Adapter%20Detail/README.md)
- [Master-Detail Explorer](../Master-Detail%20Explorer/README.md)
- [MasterDetailLink](../MasterDetailLink/README.md)

## Also see

- [Grid in Grid](../../../../FMX/DataGrid/Master-detail/Grid%20in%20Grid/README.md) (DataGrid)
- [Mobile Field Service](../../Data%20binding%20and%20forms/Mobile%20Field%20Service/README.md) (Data binding and forms)
- [Orders Data Form](../../Data%20binding%20and%20forms/Orders%20Data%20Form/README.md) (Data binding and forms)
- [TreeView Database](../../Lists%2C%20trees%20and%20boards/TreeView%20Database/README.md) (Lists, trees and boards)

Frameworks: FMX, VCL
