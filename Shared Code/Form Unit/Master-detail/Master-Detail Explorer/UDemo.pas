unit UDemo;

{ TMS FNC UI Pack - Master-Detail Explorer

  Three pages of one data grid. Database: customers with their orders and, nested under an order, its lines, from
  three datasets linked through MasterSource; expand a customer, switch the detail template (grid, form, tabs,
  cards) and its placement (inline under the row, in a detail view next to the grid, drill-down with a breadcrumb),
  give the order lines a template of their own, show a tool bar with search and Add above a detail, a peek preview
  when the mouse rests on a customer, a summary on the master rows, keep the master row sticky, edit in the detail.
  Without a database: the detail of a row comes from OnGetDetailData, with tabs. Tree grid: self-referencing rows
  (key and parent column) as a tree with aggregates per node and children loaded on expand. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Winapi.Windows, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCMasterDetail, VCL.TMSFNCDetailView, VCL.TMSFNCDataTools,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCCheckBox, VCL.TMSFNCPanel, VCL.TMSFNCSegmentedControl, VCL.TMSFNCButton, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCMasterDetail, FMX.TMSFNCDetailView, FMX.TMSFNCDataTools,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCCheckBox, FMX.TMSFNCPanel, FMX.TMSFNCSegmentedControl, FMX.TMSFNCButton, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCMasterDetail, WEBLib.TMSFNCDetailView, WEBLib.TMSFNCDataTools,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCPanel, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TDemoPage = (dpDatabase, dpPlain, dpTree);

  TForm1 = class(TDemoFrameForm)
    PageCaption: TTMSFNCHTMLText;
    DatabaseRadio: TTMSFNCRadioButton;
    PlainRadio: TTMSFNCRadioButton;
    TreeRadio: TTMSFNCRadioButton;
    DetailCaption: TTMSFNCHTMLText;
    ToolBarCheck: TTMSFNCCheckBox;
    PeekCheck: TTMSFNCCheckBox;
    NestedCheck: TTMSFNCCheckBox;
    LineCardsCheck: TTMSFNCCheckBox;
    EditingCheck: TTMSFNCCheckBox;
    MasterCaption: TTMSFNCHTMLText;
    SummaryCheck: TTMSFNCCheckBox;
    StickyCheck: TTMSFNCCheckBox;
    MultipleCheck: TTMSFNCCheckBox;
    AnimateCheck: TTMSFNCCheckBox;
    HintText: TTMSFNCHTMLText;
    BarPanel: TTMSFNCPanel;
    TemplateSeg: TTMSFNCSegmentedControl;
    PlacementSeg: TTMSFNCSegmentedControl;
    ExpandBar: TTMSFNCPanel;
    CollapseButton: TTMSFNCButton;
    ExpandButton: TTMSFNCButton;
    TreeBar: TTMSFNCPanel;
    LazyCheck: TTMSFNCCheckBox;
    AggregateCheck: TTMSFNCCheckBox;
    TreeCollapseButton: TTMSFNCButton;
    TreeExpandButton: TTMSFNCButton;
    DetailView: TTMSFNCDetailView;
    DataGrid: TTMSFNCDataGrid;
    PlainGrid: TTMSFNCDataGrid;
    TreeGrid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure PageChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure TreeSettingChange(Sender: TObject);
    procedure ExpandAllClick(Sender: TObject);
    procedure CollapseAllClick(Sender: TObject);
    procedure GetDetailData(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
      ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
    procedure GetTreeChildren(Sender: TObject; ARow: Integer; const AKey: string);
  private
    FPage: TDemoPage;
    FPageRadios: array[TDemoPage] of TTMSFNCRadioButton;
    {$IFNDEF WEBLIB}
    FCustomers: TDemoDataSet;
    FOrders: TDemoDataSet;
    FLines: TDemoDataSet;
    FCustomersSource: TDataSource;
    FOrdersSource: TDataSource;
    FLinesSource: TDataSource;
    procedure CreateData;
    {$ENDIF}
    procedure FillPlainGrid;
    procedure FillTreeGrid;
    procedure ApplySettings;
    procedure ShowPage(APage: TDemoPage);
    function ActiveGrid: TTMSFNCDataGrid;
    function Px(AValue: Integer): Integer;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

const
  Cities: array[0..7] of string = ('Seattle', 'Brussels', 'Ghent', 'Lyon', 'Austin', 'Rotterdam', 'Porto', 'Graz');
  Products: array[0..5] of string = ('Desk lamp', 'Monitor arm', 'Keyboard', 'Headset', 'Docking station', 'Webcam');
  Prices: array[0..5] of Double = (39.5, 89, 64.9, 129, 199, 59);
  Contacts: array[0..3] of string = ('Purchasing', 'Accounting', 'Warehouse', 'Management');
  MiddleDot = #$00B7;
  { one format for the dates and amounts of both pages }
  DateFormat = 'd mmm yyyy';
  AmountFormat = '#,##0.00';

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.Px(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPageRadios[dpDatabase] := DatabaseRadio;
  FPageRadios[dpPlain] := PlainRadio;
  FPageRadios[dpTree] := TreeRadio;
  {$IFNDEF WEBLIB}
  CreateData;
  DataGrid.MasterDetail.Summary := '%count:order|orders% ' + MiddleDot + ' %sum:Total%';
  DataGrid.MasterDetail.DrillDown.RootText := 'Customers';
  DataGrid.MasterDetail.ToolBar.CountFormat := '%count:order|orders%';
  DataGrid.DataSource := FCustomersSource;
  DataGrid.MasterDetail.Enabled := True;
  {$ELSE}
  { WEB Core has no datasets of FireDAC: the database page is left out }
  DatabaseRadio.Visible := False;
  PlainRadio.Checked := True;
  {$ENDIF}
  PlainGrid.MasterDetail.DetailHeight := Px(360);
  FillPlainGrid;
  PlainGrid.MasterDetail.Tabs.Text := 'Orders'#13#10'Contacts';
  PlainGrid.MasterDetail.DrillDown.RootText := 'Customers';
  PlainGrid.OnGetDetailData := {$IFDEF WEBLIB}@{$ENDIF}GetDetailData;
  PlainGrid.MasterDetail.Enabled := True;
  PlainGrid.MasterDetail.Load;
  FillTreeGrid;
  {$IFDEF WEBLIB}
  ShowPage(dpPlain);
  {$ELSE}
  ShowPage(dpDatabase);
  {$ENDIF}
end;

{$IFNDEF WEBLIB}
procedure TForm1.CreateData;
var
  names: TArray<string>;
  orders: TArray<TTMSFNCSampleOrder>;
  I, L, R, c, p, lineID, orderCount: Integer;
begin
  { customers, the master table }
  names := TTMSFNCSampleData.Customers;
  FCustomers := NewDemoDataSet(Self);
  FCustomers.Name := 'Customers';
  { the visible fields first: the expander of a master row is drawn in the first column }
  FCustomers.FieldDefs.Add('Company', ftString, 40);
  FCustomers.FieldDefs.Add('City', ftString, 30);
  FCustomers.FieldDefs.Add('CustomerID', ftInteger);
  OpenDemoDataSet(FCustomers);
  for I := 0 to High(names) do
  begin
    FCustomers.Append;
    FCustomers.FieldByName('CustomerID').AsInteger := I + 1;
    FCustomers.FieldByName('Company').AsString := names[I];
    FCustomers.FieldByName('City').AsString := Cities[I mod Length(Cities)];
    FCustomers.Post;
  end;
  FCustomers.FieldByName('CustomerID').Visible := False;
  FCustomers.First;
  FCustomersSource := NewDemoSource(Self, FCustomers);

  { orders, linked to the customers: the grid finds this detail table through MasterSource }
  FOrders := NewDemoDataSet(Self);
  { the name is the caption of the detail (its tab) }
  FOrders.Name := 'Orders';
  FOrders.FieldDefs.Add('Number', ftString, 10);
  FOrders.FieldDefs.Add('OrderDate', ftDate);
  FOrders.FieldDefs.Add('Status', ftString, 20);
  FOrders.FieldDefs.Add('Total', ftFloat);
  FOrders.FieldDefs.Add('OrderID', ftInteger);
  FOrders.FieldDefs.Add('CustomerID', ftInteger);
  OpenDemoDataSet(FOrders);
  { two or three orders per customer: the sample order and older, shipped ones }
  orders := TTMSFNCSampleData.Orders;
  orderCount := 0;
  for R := 0 to 2 do
    for I := 0 to High(orders) do
    begin
      if (R > 0) and ((I + R) mod 3 = 0) then
        Continue;
      c := 1;
      while (c <= Length(names)) and (names[c - 1] <> orders[I].Customer) do
        Inc(c);
      if c > Length(names) then
        c := 1 + I mod Length(names);
      Inc(orderCount);
      FOrders.Append;
      FOrders.FieldByName('OrderID').AsInteger := orderCount;
      FOrders.FieldByName('CustomerID').AsInteger := c;
      if R = 0 then
      begin
        FOrders.FieldByName('Number').AsString := orders[I].Number;
        FOrders.FieldByName('Status').AsString := orders[I].Status;
        FOrders.FieldByName('Total').AsFloat := orders[I].Total;
      end
      else
      begin
        { older orders: lower numbers than the sample orders, each its own (a '-2' suffix was cut off in the
          order column) }
        FOrders.FieldByName('Number').AsString := '#' + IntToStr(10240 - orderCount);
        FOrders.FieldByName('Status').AsString := 'Shipped';
        FOrders.FieldByName('Total').AsFloat := Round(orders[I].Total * (0.4 + 0.35 * R));
      end;
      FOrders.FieldByName('OrderDate').AsDateTime := orders[I].Date - 19 * R;
      FOrders.Post;
    end;
  FOrders.FieldByName('OrderID').Visible := False;
  FOrders.FieldByName('Number').DisplayLabel := 'Order';
  FOrders.FieldByName('OrderDate').DisplayLabel := 'Date';
  TDateField(FOrders.FieldByName('OrderDate')).DisplayFormat := DateFormat;
  TFloatField(FOrders.FieldByName('Total')).DisplayFormat := AmountFormat;
  FOrders.IndexFieldNames := 'CustomerID';
  FOrders.MasterSource := FCustomersSource;
  FOrders.MasterFields := 'CustomerID';
  FOrdersSource := NewDemoSource(Self, FOrders);

  { order lines, the nested level under an order }
  FLines := NewDemoDataSet(Self);
  FLines.Name := 'Lines';
  FLines.FieldDefs.Add('Product', ftString, 30);
  FLines.FieldDefs.Add('Quantity', ftInteger);
  FLines.FieldDefs.Add('Price', ftFloat);
  FLines.FieldDefs.Add('LineID', ftInteger);
  FLines.FieldDefs.Add('OrderID', ftInteger);
  OpenDemoDataSet(FLines);
  lineID := 0;
  for I := 0 to orderCount - 1 do
    for L := 0 to 1 + I mod 3 do
    begin
      Inc(lineID);
      p := (I + L) mod Length(Products);
      FLines.Append;
      FLines.FieldByName('LineID').AsInteger := lineID;
      FLines.FieldByName('OrderID').AsInteger := I + 1;
      FLines.FieldByName('Product').AsString := Products[p];
      FLines.FieldByName('Quantity').AsInteger := 1 + (I + L) mod 4;
      FLines.FieldByName('Price').AsFloat := Prices[p];
      FLines.Post;
    end;
  FLines.FieldByName('LineID').Visible := False;
  TFloatField(FLines.FieldByName('Price')).DisplayFormat := AmountFormat;
  FLines.IndexFieldNames := 'OrderID';
  FLines.MasterSource := FOrdersSource;
  FLines.MasterFields := 'OrderID';
  FLinesSource := NewDemoSource(Self, FLines);
end;
{$ENDIF}

procedure TForm1.FillPlainGrid;
var
  names: TArray<string>;
  I: Integer;
begin
  names := TTMSFNCSampleData.Customers;
  PlainGrid.ColumnCount := 3;
  PlainGrid.RowCount := 1 + Length(names);
  PlainGrid.Cells[0, 0] := 'Customer';
  PlainGrid.Cells[1, 0] := 'City';
  PlainGrid.Cells[2, 0] := 'Since';
  for I := 0 to High(names) do
  begin
    PlainGrid.Cells[0, I + 1] := names[I];
    PlainGrid.Cells[1, I + 1] := Cities[I mod Length(Cities)];
    PlainGrid.Cells[2, I + 1] := IntToStr(2012 + (I * 7) mod 13);
  end;
  PlainGrid.ColumnWidths[0] := Px(240);
  PlainGrid.ColumnWidths[1] := Px(140);
  PlainGrid.ColumnWidths[2] := Px(90);
  { the customer column takes the rest of the width (the columns ended a third into the grid) }
  PlainGrid.Options.Column.Stretching.Enabled := True;
  PlainGrid.Options.Column.Stretching.Mode := gstmIndex;
  PlainGrid.Options.Column.Stretching.Index := 0;
end;

procedure TForm1.GetDetailData(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
  ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
var
  people: TArray<string>;
  I, n: Integer;
begin
  { the detail of a master row from code: here two to four orders and two contacts per customer }
  if ATab = 0 then
  begin
    n := 2 + AMasterRow mod 3;
    ADetail.ColumnCount := 4;
    ADetail.RowCount := 1 + n;
    ADetail.Cells[0, 0] := 'Order';
    ADetail.Cells[1, 0] := 'Date';
    ADetail.Cells[2, 0] := 'Product';
    ADetail.Cells[3, 0] := 'Total';
    for I := 1 to n do
    begin
      ADetail.Cells[0, I] := TTMSFNCSampleData.FormatID(AMasterRow * 10 + I, 4);
      ADetail.Cells[1, I] := FormatDateTime(DateFormat, EncodeDate(2026, 1 + (AMasterRow + I) mod 12, 1 + (I * 9) mod 28));
      ADetail.Cells[2, I] := Products[(AMasterRow + I) mod Length(Products)];
      ADetail.Cells[3, I] := FormatFloat(AmountFormat, Prices[(AMasterRow + I) mod Length(Prices)] * (1 + I mod 4));
    end;
    ADetail.ColumnWidths[0] := Px(90);
    ADetail.ColumnWidths[1] := Px(110);
    ADetail.ColumnWidths[2] := Px(160);
    ADetail.ColumnWidths[3] := Px(100);
  end
  else
  begin
    ADetail.ColumnCount := 2;
    ADetail.RowCount := 3;
    ADetail.Cells[0, 0] := 'Contact';
    ADetail.Cells[1, 0] := 'Department';
    people := TTMSFNCSampleData.People;
    for I := 1 to 2 do
    begin
      ADetail.Cells[0, I] := people[(AMasterRow * 2 + I) mod Length(people)];
      ADetail.Cells[1, I] := Contacts[(AMasterRow + I) mod Length(Contacts)];
    end;
    ADetail.ColumnWidths[0] := Px(200);
    ADetail.ColumnWidths[1] := Px(160);
  end;
end;

procedure TForm1.FillTreeGrid;
var
  projects: TArray<string>;
  tasks: TArray<TTMSFNCSampleProjectTask>;
  I, P, r: Integer;
begin
  { key, parent and tree column; with children loaded on expand only the projects are rows at first }
  projects := TTMSFNCSampleData.Projects;
  tasks := TTMSFNCSampleData.ProjectTasks;
  TreeGrid.BeginUpdate;
  TreeGrid.Options.Tree.Enabled := False;
  TreeGrid.ColumnCount := 6;
  TreeGrid.RowCount := 1 + Length(projects);
  if not LazyCheck.Checked then
    TreeGrid.RowCount := TreeGrid.RowCount + Length(tasks);
  TreeGrid.Cells[0, 0] := 'ID';
  TreeGrid.Cells[1, 0] := 'Parent';
  TreeGrid.Cells[2, 0] := 'Task';
  TreeGrid.Cells[3, 0] := 'Owner';
  TreeGrid.Cells[4, 0] := 'Hours';
  TreeGrid.Cells[5, 0] := 'Status';
  for P := 0 to High(projects) do
  begin
    TreeGrid.Cells[0, 1 + P] := 'P' + IntToStr(P + 1);
    TreeGrid.Cells[1, 1 + P] := '';
    TreeGrid.Cells[2, 1 + P] := projects[P];
    TreeGrid.Cells[3, 1 + P] := '';
    TreeGrid.Cells[4, 1 + P] := 0;
    TreeGrid.Cells[5, 1 + P] := '';
  end;
  if not LazyCheck.Checked then
  begin
    r := 1 + Length(projects);
    for I := 0 to High(tasks) do
    begin
      P := 0;
      while (P < High(projects)) and (projects[P] <> tasks[I].Project) do
        Inc(P);
      TreeGrid.Cells[0, r] := 'T' + IntToStr(I + 1);
      TreeGrid.Cells[1, r] := 'P' + IntToStr(P + 1);
      TreeGrid.Cells[2, r] := tasks[I].Task;
      TreeGrid.Cells[3, r] := tasks[I].Owner;
      TreeGrid.Cells[4, r] := 4 + (I * 3) mod 9;
      TreeGrid.Cells[5, r] := tasks[I].Status;
      Inc(r);
    end;
  end;
  TreeGrid.HideColumn(0);
  TreeGrid.HideColumn(1);
  TreeGrid.ColumnWidths[2] := Px(300);
  TreeGrid.ColumnWidths[3] := Px(160);
  TreeGrid.ColumnWidths[4] := Px(80);
  TreeGrid.ColumnWidths[5] := Px(120);
  TreeGrid.Options.Column.Stretching.Enabled := True;
  TreeGrid.Options.Column.Stretching.Mode := gstmIndex;
  TreeGrid.Options.Column.Stretching.Index := 2;
  TreeGrid.Options.Tree.KeyColumn := 0;
  TreeGrid.Options.Tree.ParentColumn := 1;
  TreeGrid.Options.Tree.TreeColumn := 2;
  TreeGrid.Options.Tree.LazyLoad := LazyCheck.Checked;
  if AggregateCheck.Checked then
    TreeGrid.Options.Tree.AggregateColumns := '4'
  else
    TreeGrid.Options.Tree.AggregateColumns := '';
  TreeGrid.Options.Tree.Enabled := True;
  if LazyCheck.Checked then
    for P := 0 to High(projects) do
      TreeGrid.SetTreeHasChildren(TreeGrid.FindTreeRow('P' + IntToStr(P + 1)));
  TreeGrid.EndUpdate;
end;

procedure TForm1.GetTreeChildren(Sender: TObject; ARow: Integer; const AKey: string);
var
  projects: TArray<string>;
  tasks: TArray<TTMSFNCSampleProjectTask>;
  I, P, r: Integer;
begin
  { the tasks of a project, added the first time the project row is expanded }
  projects := TTMSFNCSampleData.Projects;
  tasks := TTMSFNCSampleData.ProjectTasks;
  P := StrToIntDef(Copy(AKey, 2, 5), 1) - 1;
  if (P < 0) or (P > High(projects)) then
    Exit;
  for I := 0 to High(tasks) do
    if tasks[I].Project = projects[P] then
    begin
      r := TreeGrid.AddTreeChild(ARow);
      TreeGrid.Cells[0, r] := 'T' + IntToStr(I + 1);
      TreeGrid.Cells[1, r] := AKey;
      TreeGrid.Cells[2, r] := tasks[I].Task;
      TreeGrid.Cells[3, r] := tasks[I].Owner;
      TreeGrid.Cells[4, r] := 4 + (I * 3) mod 9;
      TreeGrid.Cells[5, r] := tasks[I].Status;
    end;
  TreeGrid.UpdateTreeAggregates;
end;

function TForm1.ActiveGrid: TTMSFNCDataGrid;
begin
  case FPage of
    dpPlain: Result := PlainGrid;
    dpTree: Result := TreeGrid;
  else
    {$IFDEF WEBLIB}
    Result := PlainGrid;
    {$ELSE}
    Result := DataGrid;
    {$ENDIF}
  end;
end;

procedure TForm1.ShowPage(APage: TDemoPage);
begin
  FPage := APage;
  { the detail view serves the visible grid only }
  PlainGrid.MasterDetail.Target := nil;
  {$IFNDEF WEBLIB}
  DataGrid.MasterDetail.Target := nil;
  DataGrid.Visible := APage = dpDatabase;
  {$ENDIF}
  PlainGrid.Visible := APage = dpPlain;
  TreeGrid.Visible := APage = dpTree;
  BarPanel.Visible := APage <> dpTree;
  TreeBar.Visible := APage = dpTree;
  ApplySettings;
end;

procedure TForm1.ApplySettings;
const
  Templates: array[0..3] of TTMSFNCMasterDetailTemplate = (mdtGrid, mdtForm, mdtTabs, mdtCards);
  Placements: array[0..2] of TTMSFNCMasterDetailPlacement = (mdpInline, mdpTarget, mdpDrillDown);
var
  g: TTMSFNCDataGrid;
  lvl: TTMSFNCMasterDetailLevel;
  t: TTMSFNCMasterDetailTemplate;
  p: TTMSFNCMasterDetailPlacement;
  s: string;
begin
  if not Assigned(DataGrid) then
    Exit;
  { the detail options do not apply to the tree grid }
  ToolBarCheck.Enabled := FPage <> dpTree;
  PeekCheck.Enabled := FPage <> dpTree;
  SummaryCheck.Enabled := FPage <> dpTree;
  StickyCheck.Enabled := FPage <> dpTree;
  MultipleCheck.Enabled := FPage <> dpTree;
  AnimateCheck.Enabled := FPage <> dpTree;
  if FPage = dpTree then
  begin
    NestedCheck.Enabled := False;
    LineCardsCheck.Enabled := False;
    EditingCheck.Enabled := False;
    DetailView.Visible := False;
    HintText.Text := 'Expand a project for its tasks; its hours are the sum of the tasks.';
    Exit;
  end;

  { a segmented control without a selection counts as its first segment }
  if TemplateSeg.ItemIndex > 0 then
    t := Templates[TemplateSeg.ItemIndex]
  else
    t := mdtGrid;
  if PlacementSeg.ItemIndex > 0 then
    p := Placements[PlacementSeg.ItemIndex]
  else
    p := mdpInline;
  g := ActiveGrid;
  g.BeginUpdate;
  try
    g.MasterDetail.Template := t;
    g.MasterDetail.Placement := p;
    { the link first: unlinking a target gives it back the state it had }
    if p = mdpTarget then
      g.MasterDetail.Target := DetailView
    else
      g.MasterDetail.Target := nil;
    DetailView.Visible := p = mdpTarget;

    { a template of its own for the order lines (the second level) }
    g.MasterDetail.Levels.Clear;
    if LineCardsCheck.Checked and (FPage = dpDatabase) then
    begin
      lvl := g.MasterDetail.Levels.Add;
      lvl.Template := t;
      lvl := g.MasterDetail.Levels.Add;
      lvl.Template := mdtCards;
      lvl.Text := 'Lines';
    end;
    g.MasterDetail.Cards.Columns := 2;

    g.MasterDetail.ToolBar.Visible := ToolBarCheck.Checked;
    g.MasterDetail.Peek.Enabled := PeekCheck.Checked;
    if SummaryCheck.Checked then
    begin
      if FPage = dpPlain then
        g.MasterDetail.Summary := '%count% orders'
      else
        g.MasterDetail.Summary := '%count% orders ' + MiddleDot + ' %sum:Total%';
    end
    else
      g.MasterDetail.Summary := '';
    g.MasterDetail.StickyMaster := StickyCheck.Checked;
    g.MasterDetail.MultipleExpand := MultipleCheck.Checked;
    g.MasterDetail.Animate := AnimateCheck.Checked;
    g.MasterDetail.Nested := NestedCheck.Checked;
    g.MasterDetail.AllowEdit := EditingCheck.Checked;
  finally
    g.EndUpdate;
  end;

  { expanding every row only makes sense for details under the rows }
  ExpandBar.Visible := p = mdpInline;
  NestedCheck.Enabled := FPage = dpDatabase;
  LineCardsCheck.Enabled := (FPage = dpDatabase) and NestedCheck.Checked;
  EditingCheck.Enabled := FPage = dpDatabase;

  case p of
    mdpTarget: s := 'The detail view on the right follows the current customer. ';
    mdpDrillDown: s := 'Click the arrow of a customer: its orders replace the list. ';
  else
    s := 'Click the arrow of a customer to open its orders. ';
  end;
  if FPage = dpPlain then
    HintText.Text := s + 'The details come from code (OnGetDetailData).'
  else
    HintText.Text := s + 'Three datasets linked through MasterSource.';
end;

procedure TForm1.PageChange(Sender: TObject);
var
  pg: TDemoPage;
begin
  for pg := Low(pg) to High(pg) do
    if Assigned(FPageRadios[pg]) and FPageRadios[pg].Checked then
      ShowPage(pg);
  ShowLastAction('Page: ' + TTMSFNCRadioButton(Sender).Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
  ShowLastAction('Detail settings applied');
end;

procedure TForm1.TreeSettingChange(Sender: TObject);
begin
  FillTreeGrid;
end;

procedure TForm1.ExpandAllClick(Sender: TObject);
begin
  if FPage = dpTree then
    TreeGrid.ExpandAllNodes
  else
    ActiveGrid.MasterDetail.ExpandAll;
end;

procedure TForm1.CollapseAllClick(Sender: TObject);
begin
  if FPage = dpTree then
    TreeGrid.CollapseAllNodes
  else
    ActiveGrid.MasterDetail.CollapseAll;
end;

end.
