unit UDemo;

{ TMS FNC UI Pack - Orders Data Form

  Orders and their customers on one data source: the grid takes its columns from the fields (labels, widths,
  formats, a lookup to the customer, a check box for a boolean), the form on the right edits the current order
  with data-aware FNC editors (edit, lookup edit that searches the customers while typing, combo box, date
  picker, track bar, switch, check box and a read-only HTML text) and the navigator moves and posts. The grid
  can show the record indicator, aggregates in the footer and find a record by typing in it. Select several rows
  (Ctrl+click) and SelectedRecords sums them; the KPI tiles are bound to a one-record dataset by a DataBinder. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCEdit, VCL.TMSFNCComboBox, VCL.TMSFNCDatePicker, VCL.TMSFNCTrackBar, VCL.TMSFNCSwitch,
  VCL.TMSFNCStackPanel, VCL.TMSFNCScrollBox, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataNavigator,
  VCL.TMSFNCDataBinding, VCL.TMSFNCDataTools, VCL.TMSFNCTheme,
  VCL.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCEdit, FMX.TMSFNCComboBox, FMX.TMSFNCDatePicker, FMX.TMSFNCTrackBar, FMX.TMSFNCSwitch,
  FMX.TMSFNCStackPanel, FMX.TMSFNCScrollBox, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataNavigator,
  FMX.TMSFNCDataBinding, FMX.TMSFNCDataTools, FMX.TMSFNCTheme,
  FMX.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.Dialogs, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCEdit, WEBLib.TMSFNCComboBox,
  WEBLib.TMSFNCDatePicker, WEBLib.TMSFNCTrackBar, WEBLib.TMSFNCSwitch, WEBLib.TMSFNCStackPanel,
  WEBLib.TMSFNCScrollBox, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataNavigator, WEBLib.TMSFNCDataBinding,
  WEBLib.TMSFNCDataTools, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCThemeSelector,
  {$ENDIF}
  UDemoLayout;

type
  TForm1 = class(TDemoForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    procedure FormCreate(Sender: TObject);
  private
    FLayout: TDemoLayout;
    FSettings: TTMSFNCPanel;
    FContent: TTMSFNCPanel;
    FFormScroll: TTMSFNCScrollBox;
    FIndicatorCheck: TTMSFNCCheckBox;
    FAggregatesCheck: TTMSFNCCheckBox;
    FSearchCheck: TTMSFNCCheckBox;
    FStretchCheck: TTMSFNCCheckBox;
    FBooleanCheck: TTMSFNCCheckBox;
    FMultiCheck: TTMSFNCCheckBox;
    FStatus: TTMSFNCHTMLText;
    FSelection: TTMSFNCHTMLText;
    FKpis: TDemoDataSet;
    FKpisSource: TDataSource;
    FBinder: TTMSFNCDataBinder;
    FCustomers: TDemoDataSet;
    FOrders: TDemoDataSet;
    FCustomersSource: TDataSource;
    FOrdersSource: TDataSource;
    FGrid: TTMSFNCDataGrid;
    FNavigator: TTMSFNCDataNavigator;
    FCustomerEdit: TTMSFNCEdit;
    procedure CreateData;
    procedure CreateSettings;
    procedure CreateContent;
    procedure CreateForm(AParent: TDemoParent);
    procedure CreateKpis(AParent: TDemoParent);
    procedure UpdateKpis;
    procedure SelectionChanged(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
    procedure ApplySettings;
    procedure SettingChanged(Sender: TObject);
    procedure DataChange(Sender: TObject; Field: TField);
    procedure NewRecord(DataSet: TDataSet);
    function FieldLabel(AParent: TDemoParent; const AText: string): TTMSFNCHTMLText;
  public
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
  { the record form on the right: its width and the margin of its editors, as of the section captions }
  FormWidth = 300;
  FormMargin = 16;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FLayout := TDemoLayout.Create(Self);
  CreateData;
  CreateSettings;
  CreateContent;
  ApplySettings;
  DataChange(nil, nil);
end;

procedure TForm1.CreateData;
var
  names: TArray<string>;
  orders: TArray<TTMSFNCSampleOrder>;
  I, c: Integer;
begin
  { customers: the lookup table of the orders }
  names := TTMSFNCSampleData.Customers;
  FCustomers := FLayout.NewDataSet;
  FCustomers.FieldDefs.Add('CustomerID', ftInteger);
  FCustomers.FieldDefs.Add('Company', ftString, 40);
  FCustomers.FieldDefs.Add('City', ftString, 30);
  FLayout.OpenDataSet(FCustomers);
  for I := 0 to High(names) do
  begin
    FCustomers.Append;
    FCustomers.FieldByName('CustomerID').AsInteger := I + 1;
    FCustomers.FieldByName('Company').AsString := names[I];
    FCustomers.FieldByName('City').AsString := Cities[I mod Length(Cities)];
    FCustomers.Post;
  end;
  FCustomers.First;
  FCustomersSource := FLayout.NewSource(FCustomers);

  { orders: the fields carry the labels, widths and formats the grid columns take over }
  FOrders := FLayout.NewDataSet;
  FOrders.FieldDefs.Add('Number', ftString, 10);
  FOrders.FieldDefs.Add('OrderDate', ftDate);
  FOrders.FieldDefs.Add('CustomerID', ftInteger);
  FOrders.FieldDefs.Add('Carrier', ftString, 20);
  FOrders.FieldDefs.Add('Total', ftFloat);
  FOrders.FieldDefs.Add('Progress', ftInteger);
  FOrders.FieldDefs.Add('Paid', ftBoolean);
  FOrders.FieldDefs.Add('Priority', ftString, 1);
  FOrders.FieldDefs.Add('Note', ftString, 200);
  FLayout.OpenDataSet(FOrders);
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
  FOrdersSource := FLayout.NewSource(FOrders);
  FOrdersSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}DataChange;

  { the KPIs: one record the binder shows in the tiles, recalculated after every change }
  FKpis := FLayout.NewDataSet;
  FKpis.FieldDefs.Add('Orders', ftInteger);
  FKpis.FieldDefs.Add('Revenue', ftString, 20);
  FKpis.FieldDefs.Add('Paid', ftString, 10);
  FLayout.OpenDataSet(FKpis);
  FKpis.Append;
  FKpis.Post;
  FKpisSource := FLayout.NewSource(FKpis);
  UpdateKpis;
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

procedure TForm1.CreateSettings;
begin
  FSettings := FLayout.AddSettingsPanel(Self, 240);

  FLayout.AddCaption(FSettings, 'Grid');
  FIndicatorCheck := FLayout.AddCheck(FSettings, 'Record indicator', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FAggregatesCheck := FLayout.AddCheck(FSettings, 'Aggregates in the footer', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FSearchCheck := FLayout.AddCheck(FSettings, 'Find by typing in the grid', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FStretchCheck := FLayout.AddCheck(FSettings, 'Stretch the last column', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FBooleanCheck := FLayout.AddCheck(FSettings, 'Boolean field as a check box', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FMultiCheck := FLayout.AddCheck(FSettings, 'Select several rows (Ctrl+click)', True, {$IFDEF WEBLIB}@{$ENDIF}SettingChanged);
  FLayout.AddText(FSettings, 'The grid, the editors and the navigator share one TDataSource; there is no adapter ' +
    'component. Type in the customer field to search the customers.', 84);

  FLayout.AddCaption(FSettings, 'Current order');
  FStatus := FLayout.AddText(FSettings, '', 80);

  FLayout.AddCaption(FSettings, 'Selected records');
  FSelection := FLayout.AddText(FSettings, 'Nothing selected.', 60);
end;

procedure TForm1.CreateKpis(AParent: TDemoParent);
var
  row: TTMSFNCStackPanel;
  procedure AddTile(const ACaption, ATemplate: string);
  var
    card: TTMSFNCPanel;
    t: TTMSFNCHTMLText;
  begin
    card := FLayout.AddPanel(row, daLeft, 160, 0, 0, 0, 0);
    card.Width := FLayout.Size(160);
    card.Height := FLayout.Size(64);
    FLayout.AddCaption(card, ACaption, 6).TextRole := gtrSecondary;
    t := TTMSFNCHTMLText.Create(Self);
    t.Parent := card;
    FLayout.Place(t, daClient, 0, 16, 0, 16, 6);
    t.Fill.Kind := gfkNone;
    t.Stroke.Kind := gskNone;
    t.HorizontalTextAlign := gtaLeading;
    {$IFDEF FMX}
    t.Font.Size := 18;
    {$ELSE}
    t.Font.Height := -FLayout.Size(18);
    {$ENDIF}
    { the binder fills the text from the field in the template }
    FBinder.ConnectSingleHTMLTemplate(t, FKpisSource, 'Text', ATemplate);
  end;
begin
  FBinder := TTMSFNCDataBinder.Create(Self);
  row := TTMSFNCStackPanel.Create(Self);
  row.Parent := AParent;
  FLayout.Place(row, daTop, 64, 0, 0, 0, 8);
  row.Orientation := spnoHorizontal;
  row.Gap := 8;
  row.Appearance.Stroke.Kind := gskNone;
  row.Appearance.Fill.Kind := gfkNone;
  AddTile('Orders', '<#Orders>');
  AddTile('Revenue', '<#Revenue>');
  AddTile('Paid', '<#Paid>');
  FBinder.Active := True;
end;

function TForm1.FieldLabel(AParent: TDemoParent; const AText: string): TTMSFNCHTMLText;
begin
  Result := FLayout.AddCaption(AParent, AText, 6);
  { in line with the editors under it: the scroll box keeps the margin }
  Result.Margins.Left := 0;
  Result.Margins.Right := 0;
  Result.Font.Style := [];
  Result.TextRole := gtrSecondary;
end;

procedure TForm1.CreateForm(AParent: TDemoParent);
var
  stack: TTMSFNCStackPanel;
  e: TTMSFNCEdit;
  cb: TTMSFNCComboBox;
  dp: TTMSFNCDatePicker;
  tb: TTMSFNCTrackBar;
  sw: TTMSFNCSwitch;
  ck: TTMSFNCCheckBox;
  t: TTMSFNCHTMLText;
  I: Integer;
begin
  stack := TTMSFNCStackPanel.Create(Self);
  stack.Parent := AParent;
  stack.SetBounds(0, 0, FLayout.Size(FormWidth - 2 * FormMargin), FLayout.Size(100));
  stack.SizeToContent := True;
  stack.ContentPadding.Rect := RectF(0, 4, 0, 8);
  stack.Appearance.Stroke.Kind := gskNone;
  stack.Gap := 2;

  FieldLabel(stack, 'Order number');
  e := TTMSFNCEdit.Create(Self);
  e.Parent := stack;
  e.Width := FLayout.Size(260);
  e.Height := FLayout.Size(32);
  e.DataSource := FOrdersSource;
  e.DataField := 'Number';

  { the lookup edit: the customers while typing, the key written to the order }
  FieldLabel(stack, 'Customer (type to search)');
  FCustomerEdit := TTMSFNCEdit.Create(Self);
  FCustomerEdit.Parent := stack;
  FCustomerEdit.Width := FLayout.Size(260);
  FCustomerEdit.Height := FLayout.Size(32);
  FCustomerEdit.Lookup.Enabled := True;
  FCustomerEdit.Lookup.ListSource := FCustomersSource;
  FCustomerEdit.Lookup.ListField := 'Company';
  FCustomerEdit.Lookup.KeyField := 'CustomerID';
  FCustomerEdit.Lookup.MatchMode := elmContains;
  FCustomerEdit.Lookup.HighlightMatch := True;
  FCustomerEdit.Lookup.EmptyText := 'No customer matches';
  FCustomerEdit.DataSource := FOrdersSource;
  FCustomerEdit.DataField := 'CustomerID';

  FieldLabel(stack, 'Order date');
  dp := TTMSFNCDatePicker.Create(Self);
  dp.Parent := stack;
  dp.Width := FLayout.Size(180);
  dp.Height := FLayout.Size(32);
  dp.DataSource := FOrdersSource;
  dp.DataField := 'OrderDate';

  FieldLabel(stack, 'Carrier');
  cb := TTMSFNCComboBox.Create(Self);
  cb.Parent := stack;
  cb.Width := FLayout.Size(180);
  cb.Height := FLayout.Size(32);
  for I := 0 to High(Carriers) do
    cb.Items.Add(Carriers[I]);
  cb.DataSource := FOrdersSource;
  cb.DataField := 'Carrier';

  FieldLabel(stack, 'Total');
  e := TTMSFNCEdit.Create(Self);
  e.Parent := stack;
  e.Width := FLayout.Size(180);
  e.Height := FLayout.Size(32);
  e.DataSource := FOrdersSource;
  e.DataField := 'Total';

  FieldLabel(stack, 'Done');
  tb := TTMSFNCTrackBar.Create(Self);
  tb.Parent := stack;
  tb.Width := FLayout.Size(260);
  tb.Height := FLayout.Size(32);
  tb.Min := 0;
  tb.Max := 100;
  tb.DataSource := FOrdersSource;
  tb.DataField := 'Progress';

  FieldLabel(stack, 'Paid');
  sw := TTMSFNCSwitch.Create(Self);
  sw.Parent := stack;
  sw.Width := FLayout.Size(48);
  sw.Height := FLayout.Size(24);
  sw.DataSource := FOrdersSource;
  sw.DataField := 'Paid';

  { a Y/N string field on a check box, its caption from the field label }
  ck := TTMSFNCCheckBox.Create(Self);
  ck.Parent := stack;
  ck.Width := FLayout.Size(260);
  ck.Height := FLayout.Size(32);
  ck.Text := 'Priority order';
  ck.ValueChecked := 'Y';
  ck.ValueUnchecked := 'N';
  ck.DataSource := FOrdersSource;
  ck.DataField := 'Priority';

  FieldLabel(stack, 'Note (read-only HTML)');
  t := TTMSFNCHTMLText.Create(Self);
  t.Parent := stack;
  t.Width := FLayout.Size(260);
  t.Height := FLayout.Size(48);
  t.HorizontalTextAlign := gtaLeading;
  t.VerticalTextAlign := gtaLeading;
  t.WordWrapping := True;
  t.DataSource := FOrdersSource;
  t.DataField := 'Note';
end;

procedure TForm1.CreateContent;
var
  form: TTMSFNCPanel;
begin
  FContent := FLayout.AddContentPanel(Self);

  form := FLayout.AddPanel(FContent, daRight, FormWidth, 16, 0, 0, 0);
  FLayout.AddCaption(form, 'Order', 12);
  FFormScroll := TTMSFNCScrollBox.Create(Self);
  FFormScroll.Parent := form;
  FLayout.Place(FFormScroll, daClient, 0, FormMargin, 0, FormMargin, 0);
  FFormScroll.HorizontalScrolling := False;
  FFormScroll.Appearance.Fill.Kind := gfkNone;
  FFormScroll.Appearance.Stroke.Kind := gskNone;
  CreateForm(FFormScroll);
  FFormScroll.UpdateContent;

  CreateKpis(FContent);

  FNavigator := TTMSFNCDataNavigator.Create(Self);
  FNavigator.Parent := FContent;
  FLayout.Place(FNavigator, daTop, 36, 0, 0, 0, 8);
  FNavigator.DataSource := FOrdersSource;

  FGrid := TTMSFNCDataGrid.Create(Self);
  FGrid.Parent := FContent;
  FLayout.Place(FGrid, daClient, 0, 0, 0, 0, 0);
  FGrid.DataSource := FOrdersSource;
  FGrid.OnSelectCell := {$IFDEF WEBLIB}@{$ENDIF}SelectionChanged;
end;

procedure TForm1.SelectionChanged(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
var
  I, n: Integer;
  total: Double;
  bm: TBookmark;
begin
  { SelectedRecords holds a bookmark per selected row; the dataset visits them and comes back }
  n := FGrid.SelectedRecords.Count;
  if n = 0 then
  begin
    FSelection.Text := 'Nothing selected.';
    Exit;
  end;
  total := 0;
  FOrders.DisableControls;
  try
    bm := FOrders.Bookmark;
    for I := 0 to n - 1 do
    begin
      FOrders.Bookmark := FGrid.SelectedRecords[I];
      total := total + FOrders.FieldByName('Total').AsFloat;
    end;
    FOrders.Bookmark := bm;
  finally
    FOrders.EnableControls;
  end;
  FSelection.Text := '<b>' + IntToStr(n) + '</b> selected, total ' + FormatFloat('#,##0.00', total);
end;

procedure TForm1.ApplySettings;
begin
  FGrid.BeginUpdate;
  FGrid.DataOptions.ShowIndicator := FIndicatorCheck.Checked;
  FGrid.DataOptions.ShowAggregates := FAggregatesCheck.Checked;
  FGrid.DataOptions.IncrementalSearch := FSearchCheck.Checked;
  if FStretchCheck.Checked then
    FGrid.DataOptions.ColumnStretch := gdcsLastColumn
  else
    FGrid.DataOptions.ColumnStretch := gdcsNone;
  FGrid.DataOptions.ShowBooleanFields := FBooleanCheck.Checked;
  if FMultiCheck.Checked then
    FGrid.Options.Selection.Mode := gsmDisjunctRow
  else
    FGrid.Options.Selection.Mode := gsmSingleRow;
  FGrid.EndUpdate;
end;

procedure TForm1.SettingChanged(Sender: TObject);
begin
  ApplySettings;
end;

procedure TForm1.DataChange(Sender: TObject; Field: TField);
begin
  if not Assigned(FStatus) or not FOrders.Active then
    Exit;
  if Assigned(FKpis) and (FOrders.State = dsBrowse) and Assigned(Field) then
    UpdateKpis;
  if FOrders.IsEmpty then
    FStatus.Text := 'No orders'
  else
    FStatus.Text := 'Record ' + IntToStr(FOrders.RecNo) + ' of ' + IntToStr(FOrders.RecordCount) + '<br><b>' +
      FOrders.FieldByName('Number').AsString + '</b>, ' + FormatFloat('#,##0.00', FOrders.FieldByName('Total').AsFloat);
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
