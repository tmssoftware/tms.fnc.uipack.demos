# HANDOFF-ct (R-53, click-through of the demos)

Run: harness `democheck.py click`, Win32 D13, 96 and 144 PPI, FMX and VCL, 285 projects (uipack demos 2026-12-18 at
406728f, Core demos at 26fc013), products of the `-ct` worktrees (= `-rev` heads). WEB: `tools/web_run.py` build and run
(headless Edge, 5 s load, 20 clicks on pointer elements, dark reload) per WEB project. Left out as the plan says: PDF BMI
Calculator, StellarDS, LCL, Chat network buttons (the Chat demos themselves ran). No AI call, no printer.

Cells are `errors/warnings` at 96 then 144 PPI; `-` = the demo has no project for that framework. WEB = JS exceptions
of the page (0 = clean; all 80 WEB projects built and ran).

| Demo | FMX 96 / 144 | VCL 96 / 144 | WEB exceptions |
|---|---|---|---|
| ai-ai-companion | 0/0 0/0 | 0/0 0/0 | - |
| ai-ai-data-desk | 0/0 0/0 | 0/0 0/0 | - |
| ai-ai-menu-studio | 0/2 0/2 | 0/2 0/2 | - |
| data-binding-and-forms-data-binding | 0/5 0/3 | 0/2 0/2 | 0 |
| data-binding-and-forms-datalink-csv-and-json | 0/1 0/1 | 0/1 0/1 | - |
| data-binding-and-forms-datanavigator | 0/2 0/2 | 0/2 0/2 | 0 |
| data-binding-and-forms-dataset-custom-datalink | 0/1 0/0 | 0/1 0/1 | - |
| data-binding-and-forms-filter-rules-grid | 0/1 0/1 | 0/0 0/0 | - |
| data-binding-and-forms-filter-rules-panel-filterrulespaneldemo | 0/27 0/27 | 0/0 0/0 | - |
| data-binding-and-forms-mobile-field-service | 0/0 0/0 | 0/0 0/0 | 0 |
| data-binding-and-forms-orders-data-form | 0/1 0/0 | 0/1 0/1 | 0 |
| data-binding-and-forms-project-board | 0/2 0/2 | 0/2 0/2 | 0 |
| data-binding-and-forms-xdata-board | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-basics-autofill | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-basics-cell-controls | 0/5 0/5 | 0/1 0/1 | 0 |
| datagrid-basics-conditional-formatting | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-basics-grouping | 0/0 0/0 | 0/1 0/1 | 0 |
| datagrid-basics-merging | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-basics-multi-column-grouping | 0/5 0/5 | 0/1 0/1 | 0 |
| datagrid-basics-renderer-source | 0/0 0/1 | 0/0 0/0 | 0 |
| datagrid-basics-sorting | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-basics-visual-grouping | 0/5 0/5 | 0/1 0/1 | 0 |
| datagrid-databases-clientdataset-biolifeclientdataset | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-databases-clientdataset-filtering-and-sorting-biolifeclientdatasetfilteringsorting | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-databases-firedac-sqlite-customersfiredacsqlite | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-editing-and-import-database-editing | 0/2 0/2 | 0/1 0/1 | 0 |
| datagrid-editing-and-import-editing | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-editing-and-import-import | 0/4 0/4 | 0/2 0/2 | - |
| datagrid-export-and-print-export-without-a-grid-nonvisualdataexport | 0/0 0/0 | 0/0 0/0 | 0 |
| datagrid-export-and-print-pdf-export | 0/5 0/5 | 0/1 0/1 | 0 |
| datagrid-export-and-print-xls-export | 0/5 0/5 | 0/0 0/0 | - |
| datagrid-filtering-filter-dialog-clientdataset-biolifeclientdataset | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-filtering-filter-dialog-firedac-customersfiredacsqlite | 0/0 0/0 | 0/0 0/0 | - |
| datagrid-filtering-filter-row | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-filtering-filter-view-data-grid | 0/1 0/1 | - | - |
| datagrid-filtering-filter-view-filterviewdatabasedemo | 0/1 0/1 | - | - |
| datagrid-filtering-filtering | 0/1 0/1 | 0/1 0/1 | 0 |
| datagrid-master-detail-grid-in-grid | 0/5 0/5 | 0/0 0/0 | 0 |
| datagrid-views-and-ai-ask-the-grid | 0/1 0/1 | 0/1 0/1 | - |
| datagrid-views-and-ai-view-editor | 0/1 0/1 | 0/1 0/1 | - |
| graphics-html-pdf-and-printing-hotspotimage-hotspotimagedemo | 0/1 0/1 | - | 0 |
| graphics-html-pdf-and-printing-html-engine | 0/4 0/4 | 0/4 0/4 | 0 |
| graphics-html-pdf-and-printing-html-in-the-ui | 0/0 0/0 | 0/0 0/0 | 0 |
| graphics-html-pdf-and-printing-pdf-capabilities-pdfcapabilitiesdemo | 0/4 0/4 | 0/8 0/8 | - |
| graphics-html-pdf-and-printing-pdf-form-fields | 0/1 0/5 | 0/5 0/5 | - |
| graphics-html-pdf-and-printing-pdf-library | 0/8 0/8 | 0/8 0/8 | - |
| graphics-html-pdf-and-printing-pdf-manipulation | 0/4 0/4 | 0/4 0/4 | - |
| graphics-html-pdf-and-printing-pdf-watermark | 0/5 0/5 | 0/5 0/5 | - |
| graphics-html-pdf-and-printing-printer | 0/0 0/0 | 0/0 0/0 | 0 |
| graphics-html-pdf-and-printing-printing-printiodemo | 0/1 0/1 | 0/1 0/1 | 0 |
| graphics-html-pdf-and-printing-svg-images | 0/0 0/0 | 0/0 0/0 | 0 |
| grids-and-spreadsheets-grid | 0/2 0/2 | 0/2 0/2 | 0 |
| grids-and-spreadsheets-spreadgrid-fmxspreadgriddemo | 0/0 0/1 | - | - |
| grids-and-spreadsheets-spreadgrid-functions | 0/0 0/0 | 0/0 0/0 | - |
| grids-and-spreadsheets-spreadgrid-workbook | 0/1 0/1 | 0/0 0/0 | - |
| input-and-editing-buttons-and-toggles | 0/4 0/4 | 0/4 0/4 | 0 |
| input-and-editing-control-picker-controlpickerdemo | 0/0 0/0 | - | 0 |
| input-and-editing-input-forms | 0/1 0/1 | 0/1 0/1 | 0 |
| input-and-editing-knob | 0/1 0/3 | 0/1 0/5 | 0 |
| input-and-editing-label-maker | 0/4 0/4 | 0/4 0/4 | 0 |
| input-and-editing-lookup-editor | 0/4 0/4 | 0/4 0/4 | 0 |
| input-and-editing-maskedit | 0/1 0/1 | 0/1 0/1 | 0 |
| input-and-editing-memo-fmxtmsfncmemo | 0/1 0/1 | - | 0 |
| input-and-editing-memo-language-and-theme | 0/1 0/1 | 0/1 0/1 | 0 |
| input-and-editing-memo-sources-fmxsourcesdemo | 0/3 0/5 | - | 0 |
| input-and-editing-numberbox | 0/1 0/1 | 0/1 0/1 | 0 |
| input-and-editing-object-inspector | 0/1 0/1 | 0/1 0/1 | - |
| input-and-editing-passlock-passlockdemo | 0/0 0/0 | 0/0 0/0 | 0 |
| input-and-editing-pickers | 0/4 0/4 | 0/4 0/4 | 0 |
| input-and-editing-richeditor | 0/1 0/1 | 0/1 0/1 | - |
| input-and-editing-signaturecapture | 0/0 0/0 | 0/0 0/0 | - |
| input-and-editing-tagedit | 2/1 2/1 | 0/1 0/1 | 0 |
| input-and-editing-touch-keyboard | 0/3 0/3 | 1/0 1/0 | 0 |
| input-and-editing-trackbar | 0/0 0/0 | 0/0 0/0 | - |
| lists-trees-and-boards-kanban-board | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-listbox | 0/1 0/1 | 0/1 0/1 | 0 |
| lists-trees-and-boards-listeditor | 0/0 0/0 | 0/0 0/0 | - |
| lists-trees-and-boards-listview | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-repeater | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-responsivelist-rldemo | 0/0 0/0 | 0/0 0/0 | - |
| lists-trees-and-boards-searchlist-sldemo | 0/0 0/0 | 0/1 0/1 | - |
| lists-trees-and-boards-tableview | 0/0 0/0 | 0/0 0/0 | - |
| lists-trees-and-boards-tilelist | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-treeview | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-treeview-database | 0/0 0/0 | 0/0 0/0 | 0 |
| lists-trees-and-boards-treeview-database-adapter | 0/0 0/0 | 0/0 0/0 | 0 |
| master-detail-database-adapter-detail-masterdetailfiredacsqlite | 0/4 0/4 | 0/0 0/0 | - |
| master-detail-master-detail-explorer | 0/2 0/2 | 0/2 0/2 | 0 |
| master-detail-masterdetaillink | 0/0 0/0 | 0/0 0/3 | - |
| master-detail-service-desk-details | 0/2 0/2 | 0/2 0/2 | - |
| messages-and-feedback-avatar | 0/7 0/7 | 0/7 0/7 | 0 |
| messages-and-feedback-chat-client-democlient | 0/0 0/0 | 0/0 0/0 | 0 |
| messages-and-feedback-chat-server-demoserver | 0/0 0/0 | 0/0 0/0 | build failed |
| messages-and-feedback-progressbar-and-rating | 0/0 0/0 | 0/0 0/0 | 0 |
| messages-and-feedback-skeleton | 0/2 0/2 | 0/2 0/2 | 0 |
| messages-and-feedback-taskdialog | 0/2 0/2 | 0/2 0/2 | - |
| messages-and-feedback-toast | 0/2 0/2 | 0/2 0/2 | 0 |
| navigation-and-layout-breadcrumb | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-cardpanel | 0/1 0/1 | 0/1 0/1 | 0 |
| navigation-and-layout-divider | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-groupbox-and-expander | 0/1 0/1 | 0/1 0/1 | 0 |
| navigation-and-layout-headercontrol | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-menubar | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-navigationpanel | 0/9 0/9 | 0/13 0/13 | - |
| navigation-and-layout-pageslider | 0/12 0/12 | 0/18 0/18 | 0 |
| navigation-and-layout-popup-menu-appearance-fncpopupmenuappearance | 0/4 0/4 | 0/4 0/4 | - |
| navigation-and-layout-popup-menu-built-in-code-fncpopupmenuruntimebuild | 0/5 0/5 | 0/4 0/4 | - |
| navigation-and-layout-responsive-manager | 0/12 0/12 | 0/0 0/0 | - |
| navigation-and-layout-ribbon | 0/0 0/0 | 0/2 0/2 | - |
| navigation-and-layout-scrollbox | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-splitview | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-stackpanel-and-flowpanel | 0/3 0/3 | 0/3 0/3 | 0 |
| navigation-and-layout-stepper | 0/0 0/0 | 0/0 0/0 | 0 |
| navigation-and-layout-tabset-and-pagecontrol | 0/1 0/1 | 0/1 0/1 | - |
| navigation-and-layout-toolbar-customizer | 0/0 0/0 | 0/0 0/0 | - |
| navigation-and-layout-toolbar-family | 0/15 0/15 | 0/11 0/11 | - |
| planning-and-time-calendar-and-datepicker | 0/2 0/2 | 0/2 0/2 | - |
| planning-and-time-planner | 0/0 0/0 | 0/1 0/0 | 0 |
| planning-and-time-planner-database-adapter | 0/0 0/4 | 0/0 0/0 | 0 |
| planning-and-time-planner-tv-guide-tvguidedemofmx | 0/1 0/1 | - | 0 |
| planning-and-time-timeline-custom-drawing-customdrawingdemo | 0/0 0/0 | - | 0 |
| planning-and-time-timeline-database-adapter-timelinedatabaseadapterdemo | 0/0 0/0 | 0/0 0/0 | - |
| planning-and-time-timeline-positions-timelinesettings | 0/0 0/0 | - | 0 |
| planning-and-time-timeline-timetable-timetabledemo | 0/0 0/0 | - | - |
| start-here-app-shell | 0/0 0/0 | 0/0 0/0 | 0 |
| start-here-fnc-showcase | 0/8 0/8 | 0/9 0/9 | - |
| start-here-theming-dashboard | 0/8 0/8 | 0/8 0/10 | 0 |
| theming-and-styles-brand-studio | 0/11 0/11 | 0/7 0/7 | 0 |
| theming-and-styles-styles | 0/0 0/0 | 0/0 0/0 | - |
| theming-and-styles-styles-manager | 0/1 0/1 | 0/1 0/1 | - |
| theming-and-styles-surface-materials | 0/2 0/2 | 0/2 0/2 | 0 |
| theming-and-styles-theme-pickers | 0/0 0/0 | 0/0 0/0 | 0 |
| theming-and-styles-theme-studio | 0/9 0/9 | 0/10 0/9 | 0 |
| theming-and-styles-theme-your-own-control | 0/3 0/3 | 1/1 1/1 | 0 |
| theming-and-styles-theming-in-code | 0/1 0/0 | 0/0 0/0 | - |
| web-and-cloud-cloud-base | 0/0 0/0 | 0/0 0/0 | 0 |
| web-and-cloud-edge-browser-context-menu-contextmenudemo | 0/1 0/1 | - | - |
| web-and-cloud-edge-browser-cookies-cookiesdemo | 0/2 0/2 | - | - |
| web-and-cloud-edge-browser-devtools-devtoolsdemo | 0/7 0/11 | - | - |
| web-and-cloud-edge-browser-downloads-downloadmanagerdemo | 0/1 0/1 | - | - |
| web-and-cloud-edge-browser-navigate-with-data-navigatepost | 0/3 0/3 | - | - |
| web-and-cloud-edge-browser-print-and-pdf-edgeprintdemo | 0/1 0/1 | - | - |
| web-and-cloud-web-browser | 0/1 0/1 | 0/0 0/0 | - |
| datagrid-filtering-filter-view-tmsfncfilterview-datasetdemo | - | 0/1 0/1 | - |
| graphics-html-pdf-and-printing-hotspotimage | - | 0/1 0/1 | 0 |
| graphics-html-pdf-and-printing-svg-virtualimagelist | - | 0/5 0/5 | - |
| grids-and-spreadsheets-spreadgrid-vclspreadgriddemo | - | 0/0 0/0 | - |
| input-and-editing-control-picker | - | 0/0 0/0 | 0 |
| input-and-editing-memo-sources-vclsourcesdemo | - | 0/1 0/1 | 0 |
| input-and-editing-memo-vcltmsfncmemodemo | - | 0/1 0/1 | 0 |
| planning-and-time-planner-tv-guide-tvguidedemovcl | - | 0/0 0/0 | 0 |
| planning-and-time-timeline-custom-drawing-timelinecustomdrawingdemo | - | 0/0 0/0 | 0 |
| planning-and-time-timeline-positions-timelinepositionsdemo | - | 0/0 0/0 | 0 |
| web-and-cloud-edge-browser-context-menu | - | 0/1 0/1 | - |
| web-and-cloud-edge-browser-cookies | - | 0/1 0/1 | - |
| web-and-cloud-edge-browser-devtools-edgedevtools | - | 0/4 0/4 | - |
| web-and-cloud-edge-browser-downloads-edgedownloadmanager | - | 0/0 0/0 | - |
| web-and-cloud-edge-browser-navigate-with-data | - | 0/2 0/2 | - |
| web-and-cloud-edge-browser-print-and-pdf-edgeprinting | - | 0/1 0/1 | - |


## Done: fixed on work/ct (Core demos worktree E:/Delphi/tms.fnc.core.demos-theming-ct, commit 9ee5dd6)
- DataLink CSV and JSON (FMX + VCL, shared unit): the CSV sample file was written with a byte order mark, so the
  first field was `<BOM>Name` ("Field 'Name' not found", "Could not find data in file" when the source was picked
  again); and the records table rebuild (First/Next walk in AfterScroll) cancelled the insert state of Append
  ("Dataset not in edit or insert mode"). Now 0 errors at 96 and 144 on FMX and VCL.
  Compile (democheck compile, D13 and D12): FMX win32 / win64 / osx64 / osxarm64 / iosarm64 / android64 ok; VCL win32 /
  win64 ok; WEB and LCL: the demo has no such project.

## Findings (not fixed: product unit, harness, or not small)
1. FMX TagEdit: click on `SkillsEdit` (suggestion popup) raises EAccessViolation (read of 0xC0) in
   `FMX.TMSFNCPopup.TTMSFNCCustomPopup.ShowPopup` (map of a -GD build). 96 and 144 PPI. VCL is clean. Demo code only has
   log handlers. Product unit: not fixed.
2. VCL Theme your own control (Core demos): all 15 steps pass, then the process ends with EAccessViolation in
   `System.TObject.Free` (read of 0x204AC) at the exit; the last step leaves `Popup` (TTMSFNCPopup) open. FMX is clean.
   Likely the VCL popup / hint destruction: product, not fixed.
3. VCL Touch Keyboard: the process dies with exit 0xC000041D after step 20 (no click.json), 96 and 144 PPI.
   Steps before it are pop-up keyboard related (`KeyboardPopup.ShowKeyboard`). FMX runs, with the warning "window did
   not close after click on PopupButton". Product (VCL pop-up keyboard) likely, not located.
4. Scenario drift (harness `demos/scenarios`, coordinator-owned): targets not found after the R-20 rebuild in
   `brand-studio` (FMX+VCL: "Title bar in the brand colour", TTMSFNCSegmentedControl#1 segments 0-2),
   `theme-studio` (FMX+VCL: TTMSFNCListBox#1 clicks and wheel), `fnc-showcase` (VCL: AirRadio, ConfirmCheck,
   ExpressSwitch, ThemePanelButton, DetailTabs, PeriodSegmented). The rest of each run (generic click-through) passed.
5. Harness gaps seen (not demo faults): `work_copy` copies only `Shared Code/Resources`, so Theming Dashboard (FMX, VCL)
   stops with "orders.db not found" (passes with `Shared Code/Business Logic/Theming Dashboard` copied: 0 errors);
   the two DPI runs of one demo run side by side and share fixed files in Temp / Documents (PDF Watermark, DataLink CSV
   showed false errors until run with `--jobs 1`); a deep `--work` path makes `copytree` fail (WinError 206); a WEB
   run needs the data files of the project folder (CSV / JSON) copied next to the page (Editing, Theming Dashboard
   and 9 more raised fetch errors until copied). Chat Server in the WEB folder is a VCL project, not WEB.
6. Warnings that stay (no error): "tab key does not move the focus" on grid / memo / browser controls (about 120),
   "shell execute" of the exports the demos open (PDF, XLS, the user's Documents), "window did not close" after modal
   file dialogs (toolbar family, Ribbon, PDF capabilities, Memo Sources), "outside parent / outside form" at the small
   size of a few demos (Page Slider, Navigation Panel, Avatar, Pickers, Lookup Editor, Buttons and Toggles, Popup Menu
   Appearance / Built in Code, PDF Library, Theming Dashboard header label at the smallest size).

## Pitfalls
- Run list and logs were in the session scratchpad and are removed; the table above is the record.

## Lessons
- A click-through of 285 projects takes about 2.5 h with two workers (one project per call, claim files); chunked
  calls lose the chunk on one failure. Use a short `--work` path (`C:/ctw`).
