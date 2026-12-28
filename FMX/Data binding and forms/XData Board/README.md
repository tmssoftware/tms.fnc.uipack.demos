# TMS FNC UI Pack - XData Board

[UI Pack demos](../../../README.md) / [Data binding and forms](../../../README.md#data-binding-and-forms) / XData Board

The orders and the team tasks of a TMS XData server in a DataGrid and a Kanban board, bound with Bind to data in the
IDE (no code): the orders with their customer expanded (`$expand`, ordered on the server), the tasks behind the JWT
sign-in of the service operation `LoginService/Login`. The data module `UAppData` and the settings file
`Demo.data.json` are what Bind to data made; no key or password is in any file.

1. Start the server: `Shared Code/XData Demo Server/XDataDemoServer.dpr` (needs TMS XData). Its window shows the
   address and the password of the user `demo` (a new one at every start).
2. Run this demo. The orders load at once; for the tasks the demo asks to sign in (user `demo`, the password of the
   server window; "Remember on this computer" keeps it in the credential store of Windows).

Without the server, both controls say that they cannot reach the service, with Retry: start the server and click
Retry. Another server address: change `BaseURL` in `Demo.data.json` (per profile, Development and Production).

## Controls

`TTMSFNCDataLinkREST`, `TTMSFNCDataSet`, `TTMSFNCDataGrid`, `TTMSFNCDataSettings`, `TTMSFNCKanbanBoard`

## Same family: Data binding and forms

- Data Binding (Core demos)
- DataLink CSV and JSON (Core demos)
- [DataNavigator](../DataNavigator/README.md)
- DataSet Custom DataLink (Core demos)
- Filter Rules (grid) (Core demos)
- Filter Rules (panel) (Core demos)
- [Mobile Field Service](../Mobile%20Field%20Service/README.md)
- [Orders Data Form](../Orders%20Data%20Form/README.md)
- [Project Board](../Project%20Board/README.md)
- [Record as a List](../Record%20as%20a%20List/README.md)

## Also see

- [Input Forms](../../Input%20and%20editing/Input%20Forms/README.md) (Input and editing)
- [TreeView Database Adapter](../../Lists%2C%20trees%20and%20boards/TreeView%20Database%20Adapter/README.md) (Lists, trees and boards)

Frameworks: FMX, VCL
