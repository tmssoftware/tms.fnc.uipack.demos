unit UDemo;

{ TMS FNC UI Pack - SpreadGrid Functions

  A parts order as a small workbook of two TTMSFNCSpreadGrid sheets. The Order sheet reads the parts price list of a
  dataset with DBV (TTMSFNCDBMathLib) and calculates with the quantities you type; below the total it uses a function
  of every other math library: PMT for the instalments (TTMSFNCFinanceMathLib), KGTOLB for the shipping weight
  (TTMSFNCConversionMathLib), GEOMEAN for the typical price (TTMSFNCMiscMathLib) and CAPITALIZE for the customer
  (TTMSFNCStringMathLib). The Summary sheet reads the Order sheet (=Order!E10), which a TTMSFNCGridBinder makes
  possible by giving both grids a name. Switch a library off and its functions report an error.
  FMX and VCL: the spread grid does not compile for TMS WEB Core yet (pas2js has no class operator Equal). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Winapi.Windows, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCGridData, VCL.TMSFNCCustomGrid,
  VCL.TMSFNCGrid, VCL.TMSFNCSpreadGrid, VCL.TMSFNCSpreadGridLibs, VCL.TMSFNCFormulaParser, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCPanel, VCL.TMSFNCSegmentedControl, VCL.TMSFNCEdit,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCGridData, FMX.TMSFNCCustomGrid,
  FMX.TMSFNCGrid, FMX.TMSFNCSpreadGrid, FMX.TMSFNCSpreadGridLibs, FMX.TMSFNCFormulaParser, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCPanel, FMX.TMSFNCSegmentedControl, FMX.TMSFNCEdit,
  {$ENDIF}

  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    GridCaption: TTMSFNCHTMLText;
    ShowFormulaCheck: TTMSFNCCheckBox;
    LibsCaption: TTMSFNCHTMLText;
    DatabaseCheck: TTMSFNCCheckBox;
    ConversionCheck: TTMSFNCCheckBox;
    FinanceCheck: TTMSFNCCheckBox;
    MiscCheck: TTMSFNCCheckBox;
    StringCheck: TTMSFNCCheckBox;
    ResetButton: TTMSFNCButton;
    TryCaption: TTMSFNCHTMLText;
    TryText: TTMSFNCHTMLText;
    SheetBar: TTMSFNCPanel;
    Sheets: TTMSFNCSegmentedControl;
    CellName: TTMSFNCHTMLText;
    Formula: TTMSFNCEdit;
    Order: TTMSFNCSpreadGrid;
    Summary: TTMSFNCSpreadGrid;
    procedure SettingChange(Sender: TObject);
    procedure LibraryChange(Sender: TObject);
    procedure SheetChange(Sender: TObject);
    procedure ResetClick(Sender: TObject);
    procedure CellSelected(Sender: TObject; ACol, ARow: Integer);
    procedure FormulaError(Sender: TObject; ACol, ARow, ErrType, ErrPos, ErrParam: Integer; ErrStr: string);
  protected
    procedure DoShow; override;
  private
    FParts: TFDMemTable;
    FPartsSource: TDataSource;
    FDatabaseLib: TTMSFNCDBMathLib;
    FConversionLib: TTMSFNCConversionMathLib;
    FFinanceLib: TTMSFNCFinanceMathLib;
    FMiscLib: TTMSFNCMiscMathLib;
    FStringLib: TTMSFNCStringMathLib;
    procedure CreateParts;
    procedure AddPart(const AName, ACategory: string; APrice, AWeight: Double);
    procedure ApplyLibs(AGrid: TTMSFNCSpreadGrid);
    procedure FillOrder;
    procedure FillSummary;
    function ActiveSheet: TTMSFNCSpreadGrid;
    procedure ShowCell(AGrid: TTMSFNCSpreadGrid; ACol, ARow: Integer);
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

const
  FirstPartRow = 2;
  Quantities: array[0..7] of Integer = (12, 40, 6, 10, 3, 8, 2, 5);

function ColName(ACol: Integer): string;
begin
  if ACol < 1 then
    Result := ''
  else
    Result := Chr(Ord('A') + ACol - 1);
end;

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.Px(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

{ the datasets are in memory: the demo needs no database }
procedure TForm1.CreateParts;
begin
  FParts := TFDMemTable.Create(Self);
  FParts.FieldDefs.Add('Name', ftString, 30);
  FParts.FieldDefs.Add('Category', ftString, 20);
  FParts.FieldDefs.Add('Price', ftFloat);
  FParts.FieldDefs.Add('WeightKg', ftFloat);
  FParts.CreateDataSet;
  FParts.LogChanges := False;
  FPartsSource := TDataSource.Create(Self);
  FPartsSource.DataSet := FParts;
  AddPart('Hex bolt M8', 'Fasteners', 0.35, 0.02);
  AddPart('Wood screw 4x40', 'Fasteners', 0.12, 0.005);
  AddPart('Steel bracket', 'Fittings', 4.8, 0.3);
  AddPart('Cable tie pack', 'Electrical', 2.5, 0.1);
  AddPart('Copper pipe 1 m', 'Plumbing', 11.9, 0.85);
  AddPart('Pipe clamp', 'Plumbing', 1.75, 0.08);
  AddPart('LED strip 5 m', 'Electrical', 18.4, 0.45);
  AddPart('Work gloves', 'Safety', 6.9, 0.15);
  FParts.First;
end;

procedure TForm1.AddPart(const AName, ACategory: string; APrice, AWeight: Double);
begin
  FParts.Append;
  FParts.FieldByName('Name').AsString := AName;
  FParts.FieldByName('Category').AsString := ACategory;
  FParts.FieldByName('Price').AsFloat := APrice;
  FParts.FieldByName('WeightKg').AsFloat := AWeight;
  FParts.Post;
end;

{ the libraries are made once; a grid takes the ones that are switched on }
procedure TForm1.ApplyLibs(AGrid: TTMSFNCSpreadGrid);
begin
  AGrid.Libs.Clear;
  if DatabaseCheck.Checked then
    AGrid.Libs.Add.MathLib := FDatabaseLib;
  if ConversionCheck.Checked then
    AGrid.Libs.Add.MathLib := FConversionLib;
  if FinanceCheck.Checked then
    AGrid.Libs.Add.MathLib := FFinanceLib;
  if MiscCheck.Checked then
    AGrid.Libs.Add.MathLib := FMiscLib;
  if StringCheck.Checked then
    AGrid.Libs.Add.MathLib := FStringLib;
end;

procedure TForm1.DoShow;
var
  item: TTMSFNCGridBinderItem;
  binder: TTMSFNCGridBinder;
begin
  inherited;
  CreateParts;
  FDatabaseLib := TTMSFNCDBMathLib.Create(Self);
  FDatabaseLib.DataSource := FPartsSource;
  FConversionLib := TTMSFNCConversionMathLib.Create(Self);
  FFinanceLib := TTMSFNCFinanceMathLib.Create(Self);
  FMiscLib := TTMSFNCMiscMathLib.Create(Self);
  FStringLib := TTMSFNCStringMathLib.Create(Self);
  Order.DefaultColumnWidth := Px(80);
  Summary.DefaultColumnWidth := Px(110);
  ApplyLibs(Order);
  ApplyLibs(Summary);
  { one name per sheet: =Order!E10 in the summary finds the order grid }
  binder := TTMSFNCGridBinder.Create(Self);
  item := binder.Grids.Add;
  item.Grid := Order;
  item.Name := 'Order';
  item := binder.Grids.Add;
  item.Grid := Summary;
  item.Name := 'Summary';
  FillOrder;
  FillSummary;
  SheetChange(nil);
end;

procedure TForm1.FillOrder;
var
  I, r: Integer;
  row: string;
begin
  Order.BeginUpdate;
  try
    Order.ClearNormalCells;
    Order.Cells[1, 1] := 'Part';
    Order.Cells[2, 1] := 'Category';
    Order.Cells[3, 1] := 'Price (EUR)';
    Order.Cells[4, 1] := 'Qty';
    Order.Cells[5, 1] := 'Total (EUR)';
    Order.Cells[6, 1] := 'Unit (kg)';
    Order.Cells[7, 1] := 'Line (kg)';
    for I := 0 to High(Quantities) do
    begin
      r := FirstPartRow + I;
      row := IntToStr(r);
      { DBV(field; record number): the part of the price list at that place }
      Order.Cells[1, r] := '=DBV("Name";' + IntToStr(I) + ')';
      Order.Cells[2, r] := '=DBV("Category";' + IntToStr(I) + ')';
      Order.Cells[3, r] := '=DBV("Price";' + IntToStr(I) + ')';
      Order.Ints[4, r] := Quantities[I];
      Order.Cells[5, r] := '=C' + row + '*D' + row;
      Order.Cells[6, r] := '=DBV("WeightKg";' + IntToStr(I) + ')';
      Order.Cells[7, r] := '=F' + row + '*D' + row;
    end;
    Order.Cells[1, 10] := 'Total';
    Order.Cells[4, 10] := '=SUM(D2:D9)';
    Order.Cells[5, 10] := '=SUM(E2:E9)';
    Order.Cells[7, 10] := '=SUM(G2:G9)';
    { TTMSFNCFinanceMathLib: PMT(principal, rate per period, periods); the parameters are separated by ';', which
      every locale reads (with a decimal comma a ',' is part of a number) }
    Order.Cells[1, 11] := 'Finance: 6 instalments';
    Order.Cells[5, 11] := '=PMT(E10;5/1200;6)';
    Order.Cells[1, 12] := 'Conversion: weight (lb)';
    Order.Cells[5, 12] := '=KGTOLB(G10)';
    Order.Cells[1, 13] := 'Misc: typical price';
    Order.Cells[5, 13] := '=GEOMEAN(C2:C9)';
    Order.Cells[1, 14] := 'String: customer';
    Order.Cells[5, 14] := '=CAPITALIZE("harbour workshop")';
    Order.ColumnWidths[1] := Px(180);
    Order.ColumnWidths[2] := Px(90);
    Order.ColumnWidths[3] := Px(90);
    Order.ColumnWidths[4] := Px(50);
    Order.ColumnWidths[5] := Px(150);
    Order.ColumnWidths[6] := Px(80);
    Order.ColumnWidths[7] := Px(80);
  finally
    Order.EndUpdate;
  end;
  Order.Recalc;
end;

procedure TForm1.FillSummary;
begin
  Summary.BeginUpdate;
  try
    Summary.ClearNormalCells;
    Summary.Cells[1, 1] := 'Measure';
    Summary.Cells[2, 1] := 'Value';
    Summary.Cells[1, 2] := 'Order total (EUR)';
    Summary.Cells[2, 2] := '=Order!E10';
    Summary.Cells[1, 3] := 'Items ordered';
    Summary.Cells[2, 3] := '=Order!D10';
    Summary.Cells[1, 4] := 'Per item (EUR)';
    Summary.Cells[2, 4] := '=B2/B3';
    Summary.Cells[1, 5] := 'Instalment (EUR)';
    Summary.Cells[2, 5] := '=Order!E11';
    Summary.Cells[1, 6] := 'Weight (lb)';
    Summary.Cells[2, 6] := '=Order!E12';
    Summary.Cells[1, 7] := 'Customer';
    Summary.Cells[2, 7] := '=Order!E14';
    Summary.ColumnWidths[1] := Px(170);
    Summary.ColumnWidths[2] := Px(170);
  finally
    Summary.EndUpdate;
  end;
  Summary.Recalc;
end;

function TForm1.ActiveSheet: TTMSFNCSpreadGrid;
begin
  if Sheets.ItemIndex = 1 then
    Result := Summary
  else
    Result := Order;
end;

procedure TForm1.ShowCell(AGrid: TTMSFNCSpreadGrid; ACol, ARow: Integer);
begin
  CellName.Text := '<b>' + ColName(ACol) + IntToStr(ARow) + '</b>';
  Formula.Text := AGrid.Cells[ACol, ARow];
end;

procedure TForm1.SheetChange(Sender: TObject);
begin
  if not Assigned(FParts) then
    Exit;
  Order.Visible := Sheets.ItemIndex = 0;
  Summary.Visible := Sheets.ItemIndex = 1;
  { a quantity changed on the other sheet: the summary calculates again }
  Summary.Recalc;
  ShowCell(ActiveSheet, 1, 1);
  if Assigned(Sender) then
    ShowLastAction('Sheet ' + Sheets.Items[Sheets.ItemIndex].Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if not Assigned(FParts) then
    Exit;
  Order.ShowFormula := ShowFormulaCheck.Checked;
  Summary.ShowFormula := ShowFormulaCheck.Checked;
  ShowLastAction('Formulas shown: ' + BoolToStr(ShowFormulaCheck.Checked, True));
end;

procedure TForm1.LibraryChange(Sender: TObject);
begin
  if not Assigned(FParts) then
    Exit;
  ApplyLibs(Order);
  ApplyLibs(Summary);
  Order.Recalc;
  Summary.Recalc;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + BoolToStr((Sender as TTMSFNCCheckBox).Checked, True));
end;

procedure TForm1.ResetClick(Sender: TObject);
begin
  FillOrder;
  FillSummary;
  SheetChange(nil);
  ShowLastAction('The workbook is back to its start');
end;

procedure TForm1.CellSelected(Sender: TObject; ACol, ARow: Integer);
begin
  ShowCell(Sender as TTMSFNCSpreadGrid, ACol, ARow);
end;

procedure TForm1.FormulaError(Sender: TObject; ACol, ARow, ErrType, ErrPos, ErrParam: Integer; ErrStr: string);
begin
  ShowLastAction(ColName(ACol) + IntToStr(ARow) + ': ' + ErrStr);
end;

end.
