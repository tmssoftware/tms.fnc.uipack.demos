unit UShowcaseData;

{ TMS FNC UI Pack - FNC Showcase: the data of the showcase (VCL and FMX).

  The tables are in-memory datasets designed in UShowcaseData.dfm; showcase.json, linked into the executable as the
  resource SHOWCASEDATA, fills them at start, so the demo runs without a database server:
  * Customers: the customers with their order count, revenue and late orders; the master of Orders;
  * Orders: the orders of the current customer (MasterSource), the detail of the master-detail page;
  * OrderList: every order with the region of its customer, the rows the AI companion answers from;
  * the sprint cards of the Kanban board and their owners.
  Changes (an order marked as shipped) stay in memory. }

interface

uses
  System.SysUtils, System.Classes, System.Types, System.Generics.Collections, System.JSON, System.DateUtils, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TShowcaseCard = record
    Title: string;
    Notes: string;
    Tag: string;
    Owner: Integer;
    Points: Integer;
    Due: Integer;
    Priority: Integer;
    Column: Integer;
    Lane: Integer;
  end;

  TShowcaseData = class(TDataModule)
    Customers: TFDMemTable;
    CustomersName: TStringField;
    CustomersRegion: TStringField;
    CustomersContact: TStringField;
    CustomersLate: TIntegerField;
    CustomersLateAmount: TFloatField;
    CustomersOrderCount: TIntegerField;
    CustomersRevenue: TFloatField;
    CustomersLastOrder: TDateField;
    Orders: TFDMemTable;
    OrdersId: TIntegerField;
    OrdersCustomer: TStringField;
    OrdersOrderDate: TDateField;
    OrdersAmount: TFloatField;
    OrdersStatus: TStringField;
    OrdersFulfilment: TIntegerField;
    OrdersExpress: TBooleanField;
    OrderList: TFDMemTable;
    OrderListId: TIntegerField;
    OrderListCustomer: TStringField;
    OrderListRegion: TStringField;
    OrderListOrderDate: TDateField;
    OrderListAmount: TFloatField;
    OrderListStatus: TStringField;
    OrderListFulfilment: TIntegerField;
    OrderListExpress: TBooleanField;
    CustomersSource: TDataSource;
    OrdersSource: TDataSource;
    OrderListSource: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    FAsOf: TDate;
    FOwners: TArray<string>;
    FCards: TArray<TShowcaseCard>;
    procedure LoadOwners(AItems: TJSONArray);
    procedure LoadCustomers(AItems: TJSONArray);
    procedure LoadOrders(AItems: TJSONArray);
    procedure LoadCards(AItems: TJSONArray);
    procedure SummarizeCustomers;
  public
    { Marks an order as shipped in both order tables; a late order no longer counts as late for its customer. }
    procedure MarkShipped(AOrderId: Integer);
    { The day the order data was taken: "today" for the questions about the orders. }
    property AsOf: TDate read FAsOf;
    property Owners: TArray<string> read FOwners;
    property Cards: TArray<TShowcaseCard> read FCards;
  end;

var
  ShowcaseData: TShowcaseData;

implementation

{$R *.dfm}

const
  DataResource = 'SHOWCASEDATA';
  StatusShipped = 'Shipped';
  StatusLate = 'Late';

function ISODate(const AText: string): TDate;
begin
  Result := ISO8601ToDate(AText);
end;

procedure TShowcaseData.DataModuleCreate(Sender: TObject);
var
  rs: TResourceStream;
  s: TStringStream;
  root: TJSONObject;
begin
  s := TStringStream.Create('', TEncoding.UTF8);
  try
    rs := TResourceStream.Create(HInstance, DataResource, RT_RCDATA);
    try
      s.CopyFrom(rs, 0);
    finally
      rs.Free;
    end;
    root := TJSONObject.ParseJSONValue(s.DataString) as TJSONObject;
  finally
    s.Free;
  end;

  { the orders are loaded unlinked: a detail would fill in the current customer and show only its orders }
  Orders.MasterSource := nil;
  try
    FAsOf := ISODate(root.GetValue<string>('asOf'));
    LoadOwners(root.GetValue<TJSONArray>('owners'));
    LoadCustomers(root.GetValue<TJSONArray>('customers'));
    LoadOrders(root.GetValue<TJSONArray>('orders'));
    LoadCards(root.GetValue<TJSONArray>('cards'));
    SummarizeCustomers;
  finally
    root.Free;
    Orders.MasterSource := CustomersSource;
  end;
end;

procedure TShowcaseData.LoadOwners(AItems: TJSONArray);
var
  I: Integer;
begin
  SetLength(FOwners, AItems.Count);
  for I := 0 to AItems.Count - 1 do
    FOwners[I] := AItems.Items[I].Value;
end;

procedure TShowcaseData.LoadCustomers(AItems: TJSONArray);
var
  v: TJSONValue;
begin
  Customers.CreateDataSet;
  Customers.DisableControls;
  try
    for v in AItems do
    begin
      Customers.Append;
      CustomersName.AsString := v.GetValue<string>('name');
      CustomersRegion.AsString := v.GetValue<string>('region');
      CustomersContact.AsString := v.GetValue<string>('contact');
      Customers.Post;
    end;
  finally
    Customers.EnableControls;
  end;
end;

procedure TShowcaseData.LoadOrders(AItems: TJSONArray);
var
  v: TJSONValue;
  o: TJSONArray;
begin
  Orders.CreateDataSet;
  OrderList.CreateDataSet;
  Orders.DisableControls;
  OrderList.DisableControls;
  try
    for v in AItems do
    begin
      o := v as TJSONArray;
      Orders.Append;
      OrdersId.AsInteger := o.Items[0].GetValue<Integer>;
      OrdersCustomer.AsString := o.Items[1].Value;
      OrdersOrderDate.AsDateTime := ISODate(o.Items[2].Value);
      OrdersAmount.AsFloat := o.Items[3].GetValue<Double>;
      OrdersStatus.AsString := o.Items[4].Value;
      OrdersFulfilment.AsInteger := o.Items[5].GetValue<Integer>;
      OrdersExpress.AsBoolean := o.Items[6].GetValue<Boolean>;
      Orders.Post;

      OrderList.Append;
      OrderListId.AsInteger := OrdersId.AsInteger;
      OrderListCustomer.AsString := OrdersCustomer.AsString;
      if Customers.Locate('Name', OrdersCustomer.AsString, []) then
        OrderListRegion.AsString := CustomersRegion.AsString;
      OrderListOrderDate.AsDateTime := OrdersOrderDate.AsDateTime;
      OrderListAmount.AsFloat := OrdersAmount.AsFloat;
      OrderListStatus.AsString := OrdersStatus.AsString;
      OrderListFulfilment.AsInteger := OrdersFulfilment.AsInteger;
      OrderListExpress.AsBoolean := OrdersExpress.AsBoolean;
      OrderList.Post;
    end;
  finally
    OrderList.EnableControls;
    Orders.EnableControls;
  end;
  OrderList.First;
end;

procedure TShowcaseData.LoadCards(AItems: TJSONArray);
var
  I: Integer;
  v: TJSONValue;
begin
  SetLength(FCards, AItems.Count);
  for I := 0 to AItems.Count - 1 do
  begin
    v := AItems.Items[I];
    FCards[I].Title := v.GetValue<string>('title');
    FCards[I].Notes := v.GetValue<string>('notes');
    FCards[I].Tag := v.GetValue<string>('tag');
    FCards[I].Owner := v.GetValue<Integer>('owner');
    FCards[I].Points := v.GetValue<Integer>('points');
    FCards[I].Due := v.GetValue<Integer>('due');
    FCards[I].Priority := v.GetValue<Integer>('priority');
    FCards[I].Column := v.GetValue<Integer>('column');
    FCards[I].Lane := v.GetValue<Integer>('lane');
  end;
end;

{ the order count, revenue, late orders and last order of every customer; the customers with the most late orders
  first, then the largest late amount, then the largest revenue }
procedure TShowcaseData.SummarizeCustomers;
var
  count, late: Integer;
  revenue, lateAmount: Double;
  last: TDate;
begin
  Customers.DisableControls;
  OrderList.DisableControls;
  try
    Customers.First;
    while not Customers.Eof do
    begin
      count := 0;
      late := 0;
      revenue := 0;
      lateAmount := 0;
      last := 0;
      OrderList.First;
      while not OrderList.Eof do
      begin
        if OrderListCustomer.AsString = CustomersName.AsString then
        begin
          Inc(count);
          revenue := revenue + OrderListAmount.AsFloat;
          if OrderListOrderDate.AsDateTime > last then
            last := OrderListOrderDate.AsDateTime;
          if OrderListStatus.AsString = StatusLate then
          begin
            Inc(late);
            lateAmount := lateAmount + OrderListAmount.AsFloat;
          end;
        end;
        OrderList.Next;
      end;

      Customers.Edit;
      CustomersOrderCount.AsInteger := count;
      CustomersRevenue.AsFloat := revenue;
      CustomersLate.AsInteger := late;
      CustomersLateAmount.AsFloat := lateAmount;
      CustomersLastOrder.AsDateTime := last;
      Customers.Post;
      Customers.Next;
    end;
  finally
    OrderList.First;
    OrderList.EnableControls;
    Customers.EnableControls;
  end;

  Customers.IndexFieldNames := 'Late:D;LateAmount:D;Revenue:D';
  Customers.First;
end;

procedure TShowcaseData.MarkShipped(AOrderId: Integer);

  procedure Ship(ADataSet: TDataSet; AStatus, AFulfilment: TField);
  begin
    if not ADataSet.Locate(OrdersId.FieldName, AOrderId, []) then
      Exit;
    ADataSet.Edit;
    AStatus.AsString := StatusShipped;
    AFulfilment.AsInteger := 100;
    ADataSet.Post;
  end;

var
  late: Boolean;
  amount: Double;
begin
  if not OrderList.Locate(OrderListId.FieldName, AOrderId, []) or
    not Customers.Locate(CustomersName.FieldName, OrderListCustomer.AsString, []) then
    Exit;
  late := SameText(OrderListStatus.AsString, StatusLate);
  amount := OrderListAmount.AsFloat;
  Ship(OrderList, OrderListStatus, OrderListFulfilment);
  { Orders holds the orders of the current customer }
  Ship(Orders, OrdersStatus, OrdersFulfilment);
  if not late then
    Exit;
  Customers.Edit;
  CustomersLate.AsInteger := CustomersLate.AsInteger - 1;
  CustomersLateAmount.AsFloat := CustomersLateAmount.AsFloat - amount;
  Customers.Post;
end;

end.
