unit UDemo;

{ TMS FNC UI Pack - Orders Data Form

  A data grid, a record form and a data navigator on one TDataSource: the grid and the editors share the current
  record, the lookup edit searches the customers while you type and writes the key to the order, the KPI tiles
  are bound by the data binder. The fields carry the labels, widths and formats the grid columns take over. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataTools, VCL.TMSFNCDataBinding, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCPanel, VCL.TMSFNCScrollBox, VCL.TMSFNCStackPanel, VCL.TMSFNCEdit, VCL.TMSFNCDatePicker, VCL.TMSFNCComboBox, VCL.TMSFNCTrackBar, VCL.TMSFNCSwitch, VCL.TMSFNCDataNavigator, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataTools, FMX.TMSFNCDataBinding, FMX.TMSFNCDataGridCore,
  FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCPanel, FMX.TMSFNCScrollBox, FMX.TMSFNCStackPanel, FMX.TMSFNCEdit, FMX.TMSFNCDatePicker, FMX.TMSFNCComboBox, FMX.TMSFNCTrackBar, FMX.TMSFNCSwitch, FMX.TMSFNCDataNavigator, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataTools, WEBLib.TMSFNCDataBinding,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCPanel, WEBLib.TMSFNCScrollBox, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCEdit, WEBLib.TMSFNCDatePicker, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCTrackBar, WEBLib.TMSFNCSwitch, WEBLib.TMSFNCDataNavigator, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    GridCaption: TTMSFNCHTMLText;
    IndicatorCheck: TTMSFNCCheckBox;
    AggregatesCheck: TTMSFNCCheckBox;
    SearchCheck: TTMSFNCCheckBox;
    StretchCheck: TTMSFNCCheckBox;
    BooleanCheck: TTMSFNCCheckBox;
    MultiCheck: TTMSFNCCheckBox;
    ShareText: TTMSFNCHTMLText;
    OrderCaption: TTMSFNCHTMLText;
    StatusText: TTMSFNCHTMLText;
    SelectionCaption: TTMSFNCHTMLText;
    SelectionText: TTMSFNCHTMLText;
    FormPanel: TTMSFNCPanel;
    FormCaption: TTMSFNCHTMLText;
    FormScroll: TTMSFNCScrollBox;
    FormStack: TTMSFNCStackPanel;
    NumberLabel: TTMSFNCHTMLText;
    NumberEdit: TTMSFNCEdit;
    CustomerLabel: TTMSFNCHTMLText;
    CustomerEdit: TTMSFNCEdit;
    DateLabel: TTMSFNCHTMLText;
    DateEdit: TTMSFNCDatePicker;
    CarrierLabel: TTMSFNCHTMLText;
    CarrierCombo: TTMSFNCComboBox;
    TotalLabel: TTMSFNCHTMLText;
    TotalEdit: TTMSFNCEdit;
    DoneLabel: TTMSFNCHTMLText;
    DoneTrack: TTMSFNCTrackBar;
    PaidLabel: TTMSFNCHTMLText;
    PaidHolder: TTMSFNCPanel;
    PaidSwitch: TTMSFNCSwitch;
    PriorityCheck: TTMSFNCCheckBox;
    NoteLabel: TTMSFNCHTMLText;
    NoteText: TTMSFNCHTMLText;
    KpiRow: TTMSFNCStackPanel;
    OrdersTile: TTMSFNCPanel;
    OrdersTileCaption: TTMSFNCHTMLText;
    OrdersValue: TTMSFNCHTMLText;
    RevenueTile: TTMSFNCPanel;
    RevenueTileCaption: TTMSFNCHTMLText;
    RevenueValue: TTMSFNCHTMLText;
    PaidTile: TTMSFNCPanel;
    PaidTileCaption: TTMSFNCHTMLText;
    PaidValue: TTMSFNCHTMLText;
    Navigator: TTMSFNCDataNavigator;
    Grid: TTMSFNCDataGrid;
    Binder: TTMSFNCDataBinder;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure SelectionChanged(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
  private
    FKpis: TDemoDataSet;
    FKpisSource: TDataSource;
    FCustomers: TDemoDataSet;
    FOrders: TDemoDataSet;
    FCustomersSource: TDataSource;
    FOrdersSource: TDataSource;
    procedure CreateData;
    procedure BindControls;
    procedure ConnectTile(AText: TTMSFNCHTMLText; const ATemplate: string);
    procedure UpdateKpis;
    procedure ApplySettings;
    procedure DataChange(Sender: TObject; Field: TField);
    procedure NewRecord(DataSet: TDataSet);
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
  Carriers: array[0..3] of string = ('Post', 'Courier', 'Express', 'Pick-up');

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  BindControls;
  ApplySettings;
  DataChange(nil, nil);
  FormScroll.UpdateContent;
end;

procedure TForm1.CreateData;
var
  names: TArray<string>;
  orders: TArray<TTMSFNCSampleOrder>;
  I, c: Integer;
begin
  { customers: the lookup table of the orders }
  names := TTMSFNCSampleData.Customers;
  FCustomers := NewDemoDataSet(Self);
  FCustomers.FieldDefs.Add('CustomerID', ftInteger);
  FCustomers.FieldDefs.Add('Company', ftString, 40);
  FCustomers.FieldDefs.Add('City', ftString, 30);
  OpenDemoDataSet(FCustomers);
  for I := 0 to High(names) do
  begin
    FCustomers.Append;
    FCustomers.FieldByName('CustomerID').AsInteger := I + 1;
    FCustomers.FieldByName('Company').AsString := names[I];
    FCustomers.FieldByName('City').AsString := Cities[I mod Length(Cities)];
    FCustomers.Post;
  end;
  FCustomers.First;
  FCustomersSource := NewDemoSource(Self, FCustomers);

  { orders: the fields carry the labels, widths and formats the grid columns take over }
  FOrders := NewDemoDataSet(Self);
  FOrders.FieldDefs.Add('Number', ftString, 10);
  FOrders.FieldDefs.Add('OrderDate', ftDate);
  FOrders.FieldDefs.Add('CustomerID', ftInteger);
  FOrders.FieldDefs.Add('Carrier', ftString, 20);
  FOrders.FieldDefs.Add('Total', ftFloat);
  FOrders.FieldDefs.Add('Progress', ftInteger);
  FOrders.FieldDefs.Add('Paid', ftBoolean);
  FOrders.FieldDefs.Add('Priority', ftString, 1);
  FOrders.FieldDefs.Add('Note', ftString, 200);
  OpenDemoDataSet(FOrders);
  orders := TTMSFNCSampleData.Orders;
  for I := 0 to High(orders) do
  begin
    c := 1;
    while (c <= Length(names)) and (names[c - 1] <> orders[I].Customer) do
      Inc(c);
    if c > Length(names) then
      c := 1 + I mod Length(names);
    FOrders.Append;
    FOrders.FieldByName('Number').AsString := orders[I].Number;
    FOrders.FieldByName('OrderDate').AsDateTime := orders[I].Date;
    FOrders.FieldByName('CustomerID').AsInteger := c;
    FOrders.FieldByName('Carrier').AsString := Carriers[I mod Length(Carriers)];
    FOrders.FieldByName('Total').AsFloat := orders[I].Total;
    FOrders.FieldByName('Progress').AsInteger := orders[I].Progress;
    FOrders.FieldByName('Paid').AsBoolean := orders[I].Status = 'Delivered';
    if I mod 3 = 0 then
      FOrders.FieldByName('Priority').AsString := 'Y'
    else
      FOrders.FieldByName('Priority').AsString := 'N';
    FOrders.FieldByName('Note').AsString := '<b>' + orders[I].Status + '</b>: ' + orders[I].Customer + ', ' +
      orders[I].TotalText;
    FOrders.Post;
  end;
  FOrders.First;
  FOrders.FieldByName('Number').DisplayLabel := 'Order';
  FOrders.FieldByName('Number').DisplayWidth := 8;
  FOrders.FieldByName('OrderDate').DisplayLabel := 'Date';
  FOrders.FieldByName('CustomerID').DisplayLabel := 'Customer';
  FOrders.FieldByName('Total').DisplayLabel := 'Total';
  FOrders.FieldByName('Total').DisplayWidth := 10;
  {$IFNDEF WEBLIB}
  TFloatField(FOrders.FieldByName('Total')).DisplayFormat := '#,##0.00';
  {$ENDIF}
  FOrders.FieldByName('Progress').DisplayLabel := 'Done %';
  FOrders.FieldByName('Progress').DisplayWidth := 6;
  FOrders.FieldByName('Priority').Visible := False;
  FOrders.FieldByName('Note').Visible := False;
  FOrders.OnNewRecord := {$IFDEF WEBLIB}@{$ENDIF}NewRecord;
  FOrdersSource := NewDemoSource(Self, FOrders);
  FOrdersSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}DataChange;

  { the KPIs: one record the binder shows in the tiles, recalculated after every change }
  FKpis := NewDemoDataSet(Self);
  FKpis.FieldDefs.Add('Orders', ftInteger);
  FKpis.FieldDefs.Add('Revenue', ftString, 20);
  FKpis.FieldDefs.Add('Paid', ftString, 10);
  OpenDemoDataSet(FKpis);
  FKpis.Append;
  FKpis.Post;
  FKpisSource := NewDemoSource(Self, FKpis);
  UpdateKpis;
end;

procedure TForm1.ConnectTile(AText: TTMSFNCHTMLText; const ATemplate: string);
begin
  { the binder fills the text from the field in the template }
  Binder.ConnectSingleHTMLTemplate(AText, FKpisSource, 'Text', ATemplate);
end;

procedure TForm1.BindControls;
begin
  Navigator.DataSource := FOrdersSource;
  Grid.DataSource := FOrdersSource;
  NumberEdit.DataSource := FOrdersSource;
  CustomerEdit.Lookup.ListSource := FCustomersSource;
  CustomerEdit.DataSource := FOrdersSource;
  DateEdit.DataSource := FOrdersSource;
  CarrierCombo.DataSource := FOrdersSource;
  TotalEdit.DataSource := FOrdersSource;
  DoneTrack.DataSource := FOrdersSource;
  PaidSwitch.DataSource := FOrdersSource;
  PriorityCheck.DataSource := FOrdersSource;
  NoteText.DataSource := FOrdersSource;
  ConnectTile(OrdersValue, '<#Orders>');
  ConnectTile(RevenueValue, '<#Revenue>');
  ConnectTile(PaidValue, '<#Paid>');
  Binder.Active := True;
end;

procedure TForm1.UpdateKpis;
var
  n, paid: Integer;
  total: Double;
begin
  n := 0;
  paid := 0;
  total := 0;
  FOrders.DisableControls;
  try
    FOrders.First;
    while not FOrders.Eof do
    begin
      Inc(n);
      total := total + FOrders.FieldByName('Total').AsFloat;
      if FOrders.FieldByName('Paid').AsBoolean then
        Inc(paid);
      FOrders.Next;
    end;
    FOrders.First;
  finally
    FOrders.EnableControls;
  end;
  FKpis.Edit;
  FKpis.FieldByName('Orders').AsInteger := n;
  FKpis.FieldByName('Revenue').AsString := FormatFloat('#,##0', total);
  if n > 0 then
    FKpis.FieldByName('Paid').AsString := IntToStr(Round(100 * paid / n)) + '%'
  else
    FKpis.FieldByName('Paid').AsString := '-';
  FKpis.Post;
end;

procedure TForm1.SelectionChanged(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
var
  I, n: Integer;
  total: Double;
  bm: TBookmark;
begin
  { SelectedRecords holds a bookmark per selected row; the dataset visits them and comes back }
  n := Grid.SelectedRecords.Count;
  if n = 0 then
  begin
    SelectionText.Text := 'Nothing selected.';
    Exit;
  end;
  total := 0;
  FOrders.DisableControls;
  try
    bm := FOrders.Bookmark;
    for I := 0 to n - 1 do
    begin
      FOrders.Bookmark := Grid.SelectedRecords[I];
      total := total + FOrders.FieldByName('Total').AsFloat;
    end;
    FOrders.Bookmark := bm;
  finally
    FOrders.EnableControls;
  end;
  SelectionText.Text := '<b>' + IntToStr(n) + '</b> selected, total ' + FormatFloat('#,##0.00', total);
end;

procedure TForm1.ApplySettings;
begin
  Grid.BeginUpdate;
  Grid.DataOptions.ShowIndicator := IndicatorCheck.Checked;
  Grid.DataOptions.ShowAggregates := AggregatesCheck.Checked;
  Grid.DataOptions.IncrementalSearch := SearchCheck.Checked;
  if StretchCheck.Checked then
    Grid.DataOptions.ColumnStretch := gdcsLastColumn
  else
    Grid.DataOptions.ColumnStretch := gdcsNone;
  Grid.DataOptions.ShowBooleanFields := BooleanCheck.Checked;
  if MultiCheck.Checked then
    Grid.Options.Selection.Mode := gsmDisjunctRow
  else
    Grid.Options.Selection.Mode := gsmSingleRow;
  Grid.EndUpdate;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if Assigned(FOrdersSource) then
  begin
    ApplySettings;
    ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + BoolToStr(TTMSFNCCheckBox(Sender).Checked, True));
  end;
end;

procedure TForm1.DataChange(Sender: TObject; Field: TField);
begin
  if not Assigned(StatusText) or not FOrders.Active then
    Exit;
  if Assigned(FKpis) and (FOrders.State = dsBrowse) and Assigned(Field) then
  begin
    UpdateKpis;
    ShowLastAction('Posted order ' + FOrders.FieldByName('Number').AsString);
  end;
  if FOrders.IsEmpty then
    StatusText.Text := 'No orders'
  else
    StatusText.Text := FOrders.FieldByName('Number').AsString + ', ' + FormatFloat('#,##0.00', FOrders.FieldByName('Total').AsFloat);
end;

procedure TForm1.NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Number').AsString := TTMSFNCSampleData.FormatID(FOrders.RecordCount + 1);
  DataSet.FieldByName('OrderDate').AsDateTime := Date;
  DataSet.FieldByName('CustomerID').AsInteger := 1;
  DataSet.FieldByName('Carrier').AsString := Carriers[0];
  DataSet.FieldByName('Progress').AsInteger := 0;
  DataSet.FieldByName('Paid').AsBoolean := False;
  DataSet.FieldByName('Priority').AsString := 'N';
end;

end.
