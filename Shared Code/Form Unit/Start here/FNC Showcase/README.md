# TMS FNC UI Pack - FNC Showcase

[UI Pack demos](../../../../README.md) / [Start here](../../../../README.md#start-here) / FNC Showcase

The first demo to open: the highlights of FNC together in one application, for the orders and the sprint of a
fictional company.

* Tour: six stops, each a page of this application; Ctrl+K asks, searches or jumps to a stop.
* Themes and glass: a gallery of themed controls and the theme panel, which switches between
  the Glass, Fluent, Microsoft 365 and Material 3 themes, light, dark or the system's mode, the window backdrop,
  the window glass (Subtle, Standard or Clear), the blur, tint and rim of the glass material and the accent of the
  running application.
* Master-detail: the customers with their orders in one data grid, the customers with late orders first; the order
  you select shows as a card next to the grid.
* Kanban: a sprint board with swimlanes and work-in-progress limits; a card dropped on a full column is refused with
  a message; a thousand archived cards are added in one go and the time it took is shown.
* Ask the grid: the AI companion turns a sentence into a filter, a sort or totals that you accept or undo, answers a
  question from the rows and shows saved views.
* Ask AI in the IDE: what a developer does in the form designer, with a plan as Ask AI shows it.
* 100,000 rows: an unbound data grid filled in code, with the time it took.
* Settings: density, reduced transparency and motion, the AI companion and its model.

The data is bundled with the demo (showcase.json, linked in as a resource) and loaded into in-memory datasets: no
database server is needed.

Ask the grid works without a model: until one is chosen with AI settings, a demo model (UShowcaseModel, a
transport of the AI service) answers the three examples of the page from a script in showcase.json, and nothing
leaves the computer. With a model of your own, the key of a cloud provider is read at run time from the credential
store or the environment variable named after the provider key of TTMSFNCAISettings in capitals followed by
_API_KEY.

## Controls

`TTMSFNCButton`, `TTMSFNCCardPanel`, `TTMSFNCSegmentedControl`, `TTMSFNCBadge`, `TTMSFNCEdit`, `TTMSFNCSwitch`, `TTMSFNCCheckBox`, `TTMSFNCTrackBar`

## Same family: Start here

- [App Shell](../App%20Shell/README.md)
- [Theming Dashboard](../Theming%20Dashboard/README.md)

Frameworks: FMX, VCL
