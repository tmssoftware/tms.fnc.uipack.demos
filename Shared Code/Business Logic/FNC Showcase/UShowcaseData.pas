unit UShowcaseData;

{ TMS FNC UI Pack - FNC Showcase: the data of the showcase (VCL and FMX).

  The tables are in-memory datasets designed in UShowcaseData.dfm; showcase.json, linked into the executable as the
  resource SHOWCASEDATA, fills them at start, so the demo runs without a database server:
  * Customers: the customers with their order count, revenue and late orders; the master of Orders;
  * Orders: the orders of the current customer (MasterSource), the detail of the master-detail page;
  * OrderList: every order with the region of its customer, the rows the AI companion answers from;
  * the sprint cards of the Kanban board and their owners;
  * the answers of the demo model to the example requests of the Ask the grid page.
  Changes (an order marked as shipped) stay in memory. Lookups and changes go through cursors of their own, so they
  move no grid and see the rows a filter of the user or of the AI companion hides. }

interface

uses
  System.SysUtils, System.Classes, System.Types, System.Generics.Collections, System.JSON, System.DateUtils, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  {$IFDEF FMX}FireDAC.FMXUI.Wait{$ELSE}FireDAC.VCLUI.Wait{$ENDIF};

type
  TShowcaseCard = record
    Title: string;
    Notes: string;
    Tag: string;
    Owner: Integer;
    Points: Integer;
    HasDue: Boolean;
    // days from today
    Due: Integer;
    Priority: Integer;
    Column: Integer;
    Lane: Integer;
  end;

  TShowcaseOrder = record
    Id: Integer;
    Customer: string;
    Contact: string;
    DateText: string;
    AmountText: string;
    Status: string;
    Fulfilment: Integer;
    FulfilmentText: string;
    Express: Boolean;
  end;

  TShowcaseAnswer = record
    Name: string;
    // the JSON a model writes: the steps for the AI companion and a sentence
    Text: string;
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
    FAnswers: TArray<TShowcaseAnswer>;
    FCustomerCursor: TFDMemTable;
    FOrderCursor: TFDMemTable;
    FDetailCursor: TFDMemTable;
    function Cursor(ASource: TFDMemTable): TFDMemTable;
    procedure LoadOwners(AItems: TJSONArray);
    procedure LoadCustomers(AItems: TJSONArray);
    procedure LoadOrders(AItems: TJSONArray);
    procedure LoadCards(AItems: TJSONArray);
    procedure LoadAnswers(AItems: TJSONArray);
    procedure SummarizeCustomers;
  public
    function FindOrder(AOrderId: Integer; out AOrder: TShowcaseOrder): Boolean;
    // a late order no longer counts as late for its customer
    procedure MarkShipped(AOrderId: Integer);
    procedure GetCustomers(out ANames, ARegions: TArray<string>);
    // the answer of the demo model with that name; '' when there is none
    function ModelAnswer(const AName: string): string;
    // the day the order data was taken: "today" for the questions about the orders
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
  if not Assigned(root) then
    raise EReadError.CreateFmt('The resource %s is not valid JSON', [DataResource]);

  // the orders are loaded unlinked: a detail would fill in the current customer and show only its orders
  Orders.MasterSource := nil;
  try
    FAsOf := ISODate(root.GetValue<string>('asOf'));
    LoadOwners(root.GetValue<TJSONArray>('owners'));
    LoadCustomers(root.GetValue<TJSONArray>('customers'));
    LoadOrders(root.GetValue<TJSONArray>('orders'));
    LoadCards(root.GetValue<TJSONArray>('cards'));
    LoadAnswers(root.GetValue<TJSONArray>('answers'));
    SummarizeCustomers;
  finally
    root.Free;
    Orders.MasterSource := CustomersSource;
  end;
  FCustomerCursor := Cursor(Customers);
  FOrderCursor := Cursor(OrderList);
  FDetailCursor := Cursor(Orders);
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
    FCards[I].HasDue := v.TryGetValue<Integer>('due', FCards[I].Due);
    FCards[I].Priority := v.GetValue<Integer>('priority');
    FCards[I].Column := v.GetValue<Integer>('column');
    FCards[I].Lane := v.GetValue<Integer>('lane');
  end;
end;

// a model writes the arguments of a step as text; a step of a plan over several controls also names its target and
// its title
function ModelStep(AStep: TJSONValue): TJSONObject;
var
  name, value: string;
begin
  Result := TJSONObject.Create;
  Result.AddPair('kind', AStep.GetValue<string>('kind'));
  Result.AddPair('args', AStep.GetValue<TJSONObject>('args').ToJSON);
  Result.AddPair('why', AStep.GetValue<string>('why'));
  for name in ['target', 'title'] do
    if AStep.TryGetValue<string>(name, value) then
      Result.AddPair(name, value);
end;

procedure TShowcaseData.LoadAnswers(AItems: TJSONArray);
var
  I: Integer;
  v, step: TJSONValue;
  answer: TJSONObject;
  steps: TJSONArray;
begin
  SetLength(FAnswers, AItems.Count);
  for I := 0 to AItems.Count - 1 do
  begin
    v := AItems.Items[I];
    answer := TJSONObject.Create;
    try
      steps := TJSONArray.Create;
      answer.AddPair('steps', steps);
      for step in v.GetValue<TJSONArray>('steps') do
        steps.Add(ModelStep(step));
      answer.AddPair('answer', v.GetValue<string>('answer'));
      FAnswers[I].Name := v.GetValue<string>('name');
      FAnswers[I].Text := answer.ToJSON;
    finally
      answer.Free;
    end;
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

// a cursor of its own on the rows of ASource: no filter, range or master
function TShowcaseData.Cursor(ASource: TFDMemTable): TFDMemTable;
begin
  Result := TFDMemTable.Create(Self);
  Result.CloneCursor(ASource, True);
end;

function TShowcaseData.FindOrder(AOrderId: Integer; out AOrder: TShowcaseOrder): Boolean;
var
  o: TFDMemTable;
begin
  o := FOrderCursor;
  Result := o.Locate(OrderListId.FieldName, AOrderId, []);
  if not Result then
    Exit;
  AOrder.Id := AOrderId;
  AOrder.Customer := o.FieldByName(OrderListCustomer.FieldName).AsString;
  AOrder.Contact := '';
  if FCustomerCursor.Locate(CustomersName.FieldName, AOrder.Customer, []) then
    AOrder.Contact := FCustomerCursor.FieldByName(CustomersContact.FieldName).AsString;
  AOrder.DateText := FormatDateTime(OrderListOrderDate.DisplayFormat,
    o.FieldByName(OrderListOrderDate.FieldName).AsDateTime);
  AOrder.AmountText := FormatFloat(OrderListAmount.DisplayFormat, o.FieldByName(OrderListAmount.FieldName).AsFloat);
  AOrder.Status := o.FieldByName(OrderListStatus.FieldName).AsString;
  AOrder.Fulfilment := o.FieldByName(OrderListFulfilment.FieldName).AsInteger;
  AOrder.FulfilmentText := FormatFloat(OrderListFulfilment.DisplayFormat, AOrder.Fulfilment);
  AOrder.Express := o.FieldByName(OrderListExpress.FieldName).AsBoolean;
end;

procedure TShowcaseData.MarkShipped(AOrderId: Integer);

  procedure Ship(ACursor: TFDMemTable);
  begin
    if not ACursor.Locate(OrdersId.FieldName, AOrderId, []) then
      Exit;
    ACursor.Edit;
    ACursor.FieldByName(OrdersStatus.FieldName).AsString := StatusShipped;
    ACursor.FieldByName(OrdersFulfilment.FieldName).AsInteger := 100;
    ACursor.Post;
  end;

  procedure Show(ADataSet: TDataSet);
  begin
    if ADataSet.Active and not ADataSet.IsEmpty then
      ADataSet.Resync([]);
  end;

var
  o: TShowcaseOrder;
  amount: Double;
  c: TFDMemTable;
begin
  if not FindOrder(AOrderId, o) or SameText(o.Status, StatusShipped) then
    Exit;
  amount := FOrderCursor.FieldByName(OrderListAmount.FieldName).AsFloat;
  Ship(FOrderCursor);
  Ship(FDetailCursor);
  c := FCustomerCursor;
  if SameText(o.Status, StatusLate) and c.Locate(CustomersName.FieldName, o.Customer, []) then
  begin
    c.Edit;
    c.FieldByName(CustomersLate.FieldName).AsInteger := c.FieldByName(CustomersLate.FieldName).AsInteger - 1;
    c.FieldByName(CustomersLateAmount.FieldName).AsFloat := c.FieldByName(CustomersLateAmount.FieldName).AsFloat -
      amount;
    c.Post;
  end;
  Show(Customers);
  Show(Orders);
  Show(OrderList);
end;

procedure TShowcaseData.GetCustomers(out ANames, ARegions: TArray<string>);
var
  c: TFDMemTable;
begin
  c := FCustomerCursor;
  ANames := [];
  ARegions := [];
  c.First;
  while not c.Eof do
  begin
    ANames := ANames + [c.FieldByName(CustomersName.FieldName).AsString];
    ARegions := ARegions + [c.FieldByName(CustomersRegion.FieldName).AsString];
    c.Next;
  end;
end;

function TShowcaseData.ModelAnswer(const AName: string): string;
var
  a: TShowcaseAnswer;
begin
  Result := '';
  for a in FAnswers do
    if SameText(a.Name, AName) then
      Exit(a.Text);
end;

end.
