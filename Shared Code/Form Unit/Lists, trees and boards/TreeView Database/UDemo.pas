unit UDemo;

{ TMS FNC UI Pack - TreeView Database

  The tree view binds to a data source by itself: DataSource names the dataset and DataOptions says how its
  records become nodes, no adapter component needed.

  Page "Catalog": one self-referencing table (ID / ParentID) of categories and products. ColumnFields makes a
  column per field with an editor per field type, the Active field is the node check box, dragging a node onto
  another writes ParentID, dragging between siblings writes the Order field. A data navigator on the same data
  source shows the selection in sync. The Vendor column is a lookup field (VendorID into a vendors table): editing it
  drops down the vendor names and writes the VendorID of the record (the adapter's UseLookupEditor, on by default).

  Page "Customers and orders": two linked tables as node levels (DataOptions.Levels), each with its own columns,
  the status drawn as pills (Columns[].StatusValues) and the company as an avatar (Columns[].ShowAvatar)
  and a caption row (LevelHeaders); the lines of the selected order appear in a data grid through the level's
  MasterDetail. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCTabSet, VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView,
  VCL.TMSFNCTreeView, VCL.TMSFNCTreeViewDatabaseAdapter, VCL.TMSFNCDataGrid, VCL.TMSFNCDataNavigator,
  VCL.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Forms, FMX.Controls, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCTabSet, FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView,
  FMX.TMSFNCTreeView, FMX.TMSFNCTreeViewDatabaseAdapter, FMX.TMSFNCDataGrid, FMX.TMSFNCDataNavigator,
  FMX.TMSFNCDataTools,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCTabSet, WEBLib.TMSFNCTreeViewData,
  WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCTreeView, WEBLib.TMSFNCTreeViewDatabaseAdapter, WEBLib.TMSFNCDataGrid,
  WEBLib.TMSFNCDataNavigator, WEBLib.TMSFNCDataTools,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TFDMemTable;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    OptionsCaption: TTMSFNCHTMLText;
    EditCheck: TTMSFNCCheckBox;
    CheckCheck: TTMSFNCCheckBox;
    ReparentCheck: TTMSFNCCheckBox;
    ReorderCheck: TTMSFNCCheckBox;
    SyncCheck: TTMSFNCCheckBox;
    LoadingCaption: TTMSFNCHTMLText;
    OnExpandCheck: TTMSFNCCheckBox;
    CollapsedRadio: TTMSFNCRadioButton;
    FirstLevelRadio: TTMSFNCRadioButton;
    AllRadio: TTMSFNCRadioButton;
    HeadersCheck: TTMSFNCCheckBox;
    SettingsNote: TTMSFNCHTMLText;
    ContentTabs: TTMSFNCTabSet;
    CatalogPage: TTMSFNCPanel;
    CatalogNavigator: TTMSFNCDataNavigator;
    CatalogBar: TTMSFNCPanel;
    AddChildButton: TTMSFNCButton;
    AddRootButton: TTMSFNCButton;
    DeleteButton: TTMSFNCButton;
    CatalogTree: TTMSFNCTreeView;
    OrdersPage: TTMSFNCPanel;
    LinesGrid: TTMSFNCDataGrid;
    OrdersTree: TTMSFNCTreeView;
    procedure SettingChange(Sender: TObject);
    procedure TabChange(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
    procedure AddChildClick(Sender: TObject);
    procedure AddRootClick(Sender: TObject);
    procedure DeleteClick(Sender: TObject);
    procedure CatalogDataChange(Sender: TObject; Field: TField);
    procedure CatalogNewRecord(DataSet: TDataSet);
  protected
    procedure DoShow; override;
  private
    FCatalog: TDemoDataSet;
    FVendors: TDemoDataSet;
    FCatalogSource: TDataSource;
    FCustomers: TDemoDataSet;
    FCustomersSource: TDataSource;
    FOrders: TDemoDataSet;
    FOrdersSource: TDataSource;
    FLines: TDemoDataSet;
    FLinesSource: TDataSource;
    FNextID: Integer;
    function NewDataSet: TDemoDataSet;
    procedure OpenDataSet(ADataSet: TDemoDataSet);
    function NewSource(ADataSet: TDataSet): TDataSource;
    procedure AddItem(AID, AParentID, AOrder: Integer; const AName: string; APrice: Double; AStock: Integer;
      AActive: Boolean);
    procedure CreateData;
    procedure BindTrees;
    procedure ApplySettings;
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

procedure TForm1.DoShow;
begin
  inherited;
  CreateData;
  BindTrees;
  ApplySettings;
end;

{ the datasets are in memory: the demo needs no database }
function TForm1.NewDataSet: TDemoDataSet;
begin
  Result := TDemoDataSet.Create(Self);
end;

procedure TForm1.OpenDataSet(ADataSet: TDemoDataSet);
begin
  { an empty in-memory dataset with the field definitions (WEB: opening it creates it) }
  {$IFDEF WEBLIB}
  ADataSet.Active := True;
  {$ELSE}
  ADataSet.CreateDataSet;
  ADataSet.LogChanges := False;
  {$ENDIF}
end;

function TForm1.NewSource(ADataSet: TDataSet): TDataSource;
begin
  {$IFDEF WEBLIB}
  Result := TWebDataSource.Create(Self);
  {$ELSE}
  Result := TDataSource.Create(Self);
  {$ENDIF}
  Result.DataSet := ADataSet;
end;

const
  { the width of the name column of the catalog tree, in pixels }
  CatalogNameWidth = 240;

procedure TForm1.AddItem(AID, AParentID, AOrder: Integer; const AName: string; APrice: Double; AStock: Integer;
  AActive: Boolean);
begin
  FCatalog.Append;
  FCatalog.FieldByName('ID').AsInteger := AID;
  FCatalog.FieldByName('ParentID').AsInteger := AParentID;
  FCatalog.FieldByName('SortOrder').AsInteger := AOrder;
  FCatalog.FieldByName('Name').AsString := AName;
  if APrice > 0 then
    FCatalog.FieldByName('Price').AsFloat := APrice;
  if AStock >= 0 then
    FCatalog.FieldByName('Stock').AsInteger := AStock;
  FCatalog.FieldByName('Active').AsBoolean := AActive;
  { categories have no vendor; a product gets one by its place in the list }
  if AParentID > 0 then
    FCatalog.FieldByName('VendorID').AsInteger := 1 + AID mod 3;
  FCatalog.Post;
end;

procedure TForm1.CreateData;
const
  Cities: array[0..7] of string = ('Antwerp', 'Lyon', 'Munich', 'Innsbruck', 'Porto', 'Utrecht', 'Milan', 'Dublin');
  Items: array[0..5] of string = ('Developer licence', 'Site licence', 'Support extension', 'Training day',
    'Source code', 'Consulting hour');
  Prices: array[0..5] of Double = (295, 1195, 95, 850, 495, 150);
var
  customers: TArray<string>;
  orders: TArray<TTMSFNCSampleOrder>;
  I, J, cust, no: Integer;
  lookup: TStringField;
begin
  { the vendors a product comes from: the lookup table of the Vendor column }
  FVendors := NewDataSet;
  FVendors.FieldDefs.Add('VendorID', ftInteger);
  FVendors.FieldDefs.Add('Name', ftString, 30);
  OpenDataSet(FVendors);
  FVendors.AppendRecord([1, 'TMS software']);
  FVendors.AppendRecord([2, 'Partner network']);
  FVendors.AppendRecord([3, 'Reseller']);

  { a self-referencing table: categories and the products under them }
  FCatalog := NewDataSet;
  FCatalog.FieldDefs.Add('ID', ftInteger);
  FCatalog.FieldDefs.Add('ParentID', ftInteger);
  FCatalog.FieldDefs.Add('SortOrder', ftInteger);
  FCatalog.FieldDefs.Add('Name', ftString, 40);
  FCatalog.FieldDefs.Add('Price', ftFloat);
  FCatalog.FieldDefs.Add('Stock', ftInteger);
  FCatalog.FieldDefs.Add('Active', ftBoolean);
  FCatalog.FieldDefs.Add('VendorID', ftInteger);
  { a lookup field needs the stored fields as persistent fields next to it }
  for I := 0 to FCatalog.FieldDefs.Count - 1 do
    FCatalog.FieldDefs[I].CreateField(FCatalog);
  lookup := TStringField.Create(FCatalog);
  lookup.FieldName := 'Vendor';
  lookup.FieldKind := fkLookup;
  lookup.Size := 30;
  lookup.KeyFields := 'VendorID';
  lookup.LookupDataSet := FVendors;
  lookup.LookupKeyFields := 'VendorID';
  lookup.LookupResultField := 'Name';
  lookup.DataSet := FCatalog;
  OpenDataSet(FCatalog);
  AddItem(1, 0, 1, 'Components', 0, -1, True);
  AddItem(2, 1, 1, 'FNC UI Pack', 295, 120, True);
  AddItem(3, 1, 2, 'FNC Core', 0, 500, True);
  AddItem(4, 1, 3, 'FNC Cloud Pack', 195, 80, True);
  AddItem(5, 1, 4, 'FNC Maps', 175, 65, True);
  AddItem(6, 1, 5, 'FNC Chart', 125, 40, False);
  AddItem(7, 0, 2, 'Tools', 0, -1, True);
  AddItem(8, 7, 1, 'Smart Setup', 0, 999, True);
  AddItem(9, 7, 2, 'WEB Core', 395, 210, True);
  AddItem(10, 7, 3, 'Business Subscription', 2495, 15, True);
  AddItem(11, 0, 3, 'Services', 0, -1, True);
  AddItem(12, 11, 1, 'Training day', 850, 12, True);
  AddItem(13, 11, 2, 'Consulting hour', 150, 300, True);
  AddItem(14, 11, 3, 'Priority support', 495, 50, False);
  FNextID := 100;
  FCatalog.First;
  FCatalogSource := NewSource(FCatalog);
  FCatalogSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}CatalogDataChange;
  FCatalog.OnNewRecord := {$IFDEF WEBLIB}@{$ENDIF}CatalogNewRecord;

  { customers, their orders and the order lines, linked by CustNo and OrderNo }
  FCustomers := NewDataSet;
  FCustomers.FieldDefs.Add('CustNo', ftInteger);
  FCustomers.FieldDefs.Add('Company', ftString, 40);
  FCustomers.FieldDefs.Add('City', ftString, 30);
  OpenDataSet(FCustomers);
  customers := TTMSFNCSampleData.Customers;
  for I := 0 to Length(customers) - 1 do
  begin
    FCustomers.Append;
    FCustomers.FieldByName('CustNo').AsInteger := 1001 + I;
    FCustomers.FieldByName('Company').AsString := customers[I];
    FCustomers.FieldByName('City').AsString := Cities[I mod Length(Cities)];
    FCustomers.Post;
  end;
  FCustomers.First;
  FCustomersSource := NewSource(FCustomers);

  FOrders := NewDataSet;
  FOrders.FieldDefs.Add('OrderNo', ftInteger);
  FOrders.FieldDefs.Add('CustNo', ftInteger);
  FOrders.FieldDefs.Add('SaleDate', ftDate);
  FOrders.FieldDefs.Add('Total', ftFloat);
  FOrders.FieldDefs.Add('Status', ftString, 20);
  OpenDataSet(FOrders);

  FLines := NewDataSet;
  FLines.FieldDefs.Add('OrderNo', ftInteger);
  FLines.FieldDefs.Add('Item', ftString, 40);
  FLines.FieldDefs.Add('Quantity', ftInteger);
  FLines.FieldDefs.Add('Price', ftFloat);
  OpenDataSet(FLines);

  orders := TTMSFNCSampleData.Orders;
  for I := 0 to Length(orders) - 1 do
  begin
    cust := I mod Length(customers);
    for J := 0 to Length(customers) - 1 do
      if customers[J] = orders[I].Customer then
        cust := J;
    no := 10240 + I;
    FOrders.Append;
    FOrders.FieldByName('OrderNo').AsInteger := no;
    FOrders.FieldByName('CustNo').AsInteger := 1001 + cust;
    FOrders.FieldByName('SaleDate').AsDateTime := orders[I].Date;
    FOrders.FieldByName('Total').AsFloat := orders[I].Total;
    FOrders.FieldByName('Status').AsString := orders[I].Status;
    FOrders.Post;

    { two or three lines per order, named after the catalogue }
    for J := 0 to 1 + I mod 2 do
    begin
      FLines.Append;
      FLines.FieldByName('OrderNo').AsInteger := no;
      FLines.FieldByName('Item').AsString := Items[(I + J) mod Length(Items)];
      FLines.FieldByName('Quantity').AsInteger := 1 + (I + J) mod 3;
      FLines.FieldByName('Price').AsFloat := Prices[(I + J) mod Length(Prices)];
      FLines.Post;
    end;
  end;
  FOrders.First;
  FLines.First;
  FOrdersSource := NewSource(FOrders);
  FLinesSource := NewSource(FLines);
end;

procedure TForm1.BindTrees;
var
  lv: TTMSFNCTreeViewDataLevel;
begin
  CatalogTree.Interaction.DragDropMode := tdmMove;
  CatalogTree.Interaction.MultiSelect := True;
  CatalogNavigator.DataSource := FCatalogSource;
  CatalogNavigator.VisibleButtons := [dnbFirst, dnbPrior, dnbNext, dnbLast, dnbDelete];
  CatalogTree.DataOptions.KeyField := 'ID';
  CatalogTree.DataOptions.ParentField := 'ParentID';
  CatalogTree.DataOptions.OrderField := 'SortOrder';
  CatalogTree.DataOptions.ColumnFields := 'Name;Vendor;Price;Stock';
  CatalogTree.DataOptions.CheckField := 'Active';
  CatalogTree.DataOptions.ExpandLevel := 1;
  CatalogTree.DataSource := FCatalogSource;
  CatalogTree.Columns[0].Width := CatalogNameWidth;
  CatalogTree.ColumnsAppearance.StretchAll := False;
  CatalogTree.ColumnsAppearance.StretchColumn := 1;
  CatalogTree.DataAdapter.DeleteChildrenMode := tdcReparent;

  OrdersTree.DataOptions.KeyField := 'CustNo';
  OrdersTree.DataOptions.ColumnFields := 'Company;City';
  OrdersTree.DataOptions.ExpandLevel := 1;
  OrdersTree.DataOptions.LevelHeaders := True;
  lv := OrdersTree.DataOptions.Levels.Add;
  lv.DataSource := FOrdersSource;
  lv.KeyField := 'OrderNo';
  lv.MasterKeyField := 'CustNo';
  lv.ColumnFields := 'OrderNo;SaleDate;Total;Status';
  lv.MasterDetail.DataSource := FLinesSource;
  lv.MasterDetail.DetailFields := 'OrderNo';
  lv.MasterDetail.Target := LinesGrid;
  lv.MasterDetail.Enabled := True;
  OrdersTree.DataSource := FCustomersSource;

  { the bound columns: the status as pills coloured by the theme, the company as an avatar }
  if OrdersTree.Columns.Count > 3 then
  begin
    OrdersTree.Columns[0].ShowAvatar := True;
    OrdersTree.Columns[3].StatusValues.Text := 'Shipped=Success'#13#10'Open=Info'#13#10'Packing=Warning'#13#10'Late=Error';
  end;
end;

procedure TForm1.ApplySettings;
var
  o: TTMSFNCTreeViewDatabaseAdapterOptions;
  lm: TTMSFNCTreeViewDatabaseAdapterLoadMode;
  level: Integer;
begin
  o := [taoInsert, taoDelete];
  if EditCheck.Checked then
    Include(o, taoEdit);
  if CheckCheck.Checked then
    Include(o, taoCheck);
  if ReparentCheck.Checked then
    Include(o, taoReparent);
  if ReorderCheck.Checked then
    Include(o, taoReorder);
  if SyncCheck.Checked then
    Include(o, taoSyncSelection);

  if OnExpandCheck.Checked then
    lm := tlmOnExpand
  else
    lm := tlmAll;

  if CollapsedRadio.Checked then
    level := 0
  else if AllRadio.Checked then
    level := 10
  else
    level := 1;

  CatalogTree.DataOptions.Options := o;
  CatalogTree.DataOptions.LoadMode := lm;
  CatalogTree.DataOptions.ExpandLevel := level;

  OrdersTree.DataOptions.Options := o - [taoReparent, taoReorder];
  OrdersTree.DataOptions.LoadMode := lm;
  OrdersTree.DataOptions.ExpandLevel := level;
  OrdersTree.DataOptions.LevelHeaders := HeadersCheck.Checked;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if Assigned(FCatalog) then
    ApplySettings;
end;

procedure TForm1.TabChange(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
begin
  CatalogPage.Visible := ACurrentTabIndex = 0;
  OrdersPage.Visible := ACurrentTabIndex = 1;
end;

procedure TForm1.AddChildClick(Sender: TObject);
begin
  { the adapter fills ParentID and SortOrder, CatalogNewRecord the other fields }
  if Assigned(CatalogTree.SelectedNode) then
    CatalogTree.DataAdapter.AddRecord(CatalogTree.SelectedNode);
end;

procedure TForm1.AddRootClick(Sender: TObject);
begin
  CatalogTree.DataAdapter.AddRecord(nil);
end;

procedure TForm1.DeleteClick(Sender: TObject);
var
  n: TTMSFNCTreeViewNode;
begin
  n := CatalogTree.SelectedNode;
  if Assigned(n) then
    CatalogTree.DataAdapter.DeleteRecord(n);
end;

procedure TForm1.CatalogNewRecord(DataSet: TDataSet);
begin
  Inc(FNextID);
  DataSet.FieldByName('ID').AsInteger := FNextID;
  DataSet.FieldByName('Name').AsString := 'New item ' + IntToStr(FNextID);
  DataSet.FieldByName('Stock').AsInteger := 0;
  DataSet.FieldByName('Active').AsBoolean := True;
end;

procedure TForm1.CatalogDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(Field) or FCatalog.IsEmpty then
    Exit;
  ShowLastAction('Current record: ' + FCatalog.FieldByName('Name').AsString + ' (ID ' + FCatalog.FieldByName('ID').AsString + ')');
end;

end.
