unit UDemo;

{ TMS FNC UI Pack - SpreadGrid Workbook

  A trip budget as a small workbook of two TTMSFNCSpreadGrid sheets. The Rates sheet holds the exchange rates and
  the trip facts; the Budget sheet reads them with sheet references (=Rates!B2), which a TTMSFNCGridBinder makes
  possible by giving both grids a name. The math libraries add functions to the formulas: PMT for the loan that
  pays the trip (TTMSFNCFinanceMathLib), KGTOLB and CELSTOFAHR for the luggage and the weather
  (TTMSFNCConversionMathLib), CAPITALIZE for the destination (TTMSFNCStringMathLib) and GEOMEAN
  (TTMSFNCMiscMathLib). The formula bar shows the formula of the selected cell; change a rate and the budget follows.
  FMX and VCL: the spread grid does not compile for TMS WEB Core yet. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Winapi.Windows,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCGridData, VCL.TMSFNCCustomGrid, VCL.TMSFNCGrid,
  VCL.TMSFNCSpreadGridLibs, VCL.TMSFNCFormulaParser,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCPanel, VCL.TMSFNCSegmentedControl, VCL.TMSFNCEdit, VCL.TMSFNCSpreadGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCGridData, FMX.TMSFNCCustomGrid, FMX.TMSFNCGrid,
  FMX.TMSFNCSpreadGridLibs, FMX.TMSFNCFormulaParser,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCPanel, FMX.TMSFNCSegmentedControl, FMX.TMSFNCEdit, FMX.TMSFNCSpreadGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    WorkbookCaption: TTMSFNCHTMLText;
    ShowFormulaCheck: TTMSFNCCheckBox;
    ResetButton: TTMSFNCButton;
    TryCaption: TTMSFNCHTMLText;
    TryText: TTMSFNCHTMLText;
    SheetBar: TTMSFNCPanel;
    Sheets: TTMSFNCSegmentedControl;
    CellName: TTMSFNCHTMLText;
    Formula: TTMSFNCEdit;
    Budget: TTMSFNCSpreadGrid;
    Rates: TTMSFNCSpreadGrid;
    procedure FormCreate(Sender: TObject);
    procedure SheetChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ResetClick(Sender: TObject);
    procedure CellSelected(Sender: TObject; ACol, ARow: Integer);
    procedure FormulaError(Sender: TObject; ACol, ARow, ErrType, ErrPos, ErrParam: Integer; ErrStr: string);
  private
    FBinder: TTMSFNCGridBinder;
    procedure AddLibs(AGrid: TTMSFNCSpreadGrid);
    procedure FillRates;
    procedure FillBudget;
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

procedure TForm1.FormCreate(Sender: TObject);
var
  item: TTMSFNCGridBinderItem;
begin
  Budget.DefaultColumnWidth := Px(110);
  Rates.DefaultColumnWidth := Px(110);
  AddLibs(Budget);
  AddLibs(Rates);
  { one name per sheet: =Rates!B2 in the budget finds the rates grid }
  FBinder := TTMSFNCGridBinder.Create(Self);
  item := FBinder.Grids.Add;
  item.Grid := Budget;
  item.Name := 'Budget';
  item := FBinder.Grids.Add;
  item.Grid := Rates;
  item.Name := 'Rates';
  FillRates;
  FillBudget;
  SheetChange(nil);
end;

procedure TForm1.AddLibs(AGrid: TTMSFNCSpreadGrid);
begin
  AGrid.Libs.Add.MathLib := TTMSFNCFinanceMathLib.Create(Self);
  AGrid.Libs.Add.MathLib := TTMSFNCConversionMathLib.Create(Self);
  AGrid.Libs.Add.MathLib := TTMSFNCStringMathLib.Create(Self);
  AGrid.Libs.Add.MathLib := TTMSFNCMiscMathLib.Create(Self);
end;

procedure TForm1.FillRates;
begin
  Rates.BeginUpdate;
  try
    Rates.ClearNormalCells;
    Rates.Cells[1, 1] := 'Fact';
    Rates.Cells[2, 1] := 'Value';
    Rates.Cells[1, 2] := 'EUR to USD';
    Rates.Floats[2, 2] := 1.08;
    Rates.Cells[1, 3] := 'EUR to GBP';
    Rates.Floats[2, 3] := 0.85;
    Rates.Cells[1, 4] := 'Nights';
    Rates.Ints[2, 4] := 6;
    Rates.Cells[1, 5] := 'Flight (USD)';
    Rates.Ints[2, 5] := 640;
    Rates.Cells[1, 6] := 'Hotel per night (GBP)';
    Rates.Ints[2, 6] := 120;
    Rates.Cells[1, 7] := 'Luggage (kg)';
    Rates.Ints[2, 7] := 18;
    Rates.Cells[1, 8] := 'Expected (deg C)';
    Rates.Ints[2, 8] := 24;
    Rates.ColumnWidths[1] := Px(170);
  finally
    Rates.EndUpdate;
  end;
  Rates.Recalc;
end;

procedure TForm1.FillBudget;
begin
  Budget.BeginUpdate;
  try
    Budget.ClearNormalCells;
    Budget.Cells[1, 1] := 'Item';
    Budget.Cells[2, 1] := 'EUR';
    Budget.Cells[3, 1] := 'How';
    Budget.Cells[1, 2] := 'Flight';
    Budget.Cells[2, 2] := '=Rates!B5/Rates!B2';
    Budget.Cells[3, 2] := 'USD price / rate';
    Budget.Cells[1, 3] := 'Hotel';
    Budget.Cells[2, 3] := '=Rates!B6*Rates!B4/Rates!B3';
    Budget.Cells[3, 3] := 'GBP x nights / rate';
    Budget.Cells[1, 4] := 'Food';
    Budget.Cells[2, 4] := '=45*Rates!B4';
    Budget.Cells[3, 4] := '45 a day';
    Budget.Cells[1, 5] := 'Total';
    Budget.Cells[2, 5] := '=SUM(B2:B4)';
    Budget.Cells[1, 7] := 'Loan, 12 months';
    { TTMSFNCFinanceMathLib: PMT(principal, rate per period, periods), not the order of Excel; the parameters are
      separated by ';', which every locale reads (with a decimal comma a ',' is part of a number) }
    Budget.Cells[2, 7] := '=PMT(B5;5/1200;12)';
    Budget.Cells[3, 7] := 'PMT at 5 % a year';
    Budget.Cells[1, 8] := 'Luggage (lb)';
    Budget.Cells[2, 8] := '=KGTOLB(Rates!B7)';
    Budget.Cells[1, 9] := 'Weather (deg F)';
    Budget.Cells[2, 9] := '=CELSTOFAHR(Rates!B8)';
    Budget.Cells[1, 10] := 'A day';
    Budget.Cells[2, 10] := '=B5/Rates!B4';
    Budget.Cells[3, 10] := 'total / nights';
    Budget.Cells[1, 11] := 'Typical item';
    Budget.Cells[2, 11] := '=GEOMEAN(B2:B4)';
    Budget.Cells[3, 11] := 'geometric mean';
    Budget.Cells[1, 13] := 'Destination';
    Budget.Cells[2, 13] := '=CAPITALIZE("lisbon")';
    Budget.ColumnWidths[1] := Px(150);
    Budget.ColumnWidths[3] := Px(170);
  finally
    Budget.EndUpdate;
  end;
  Budget.Recalc;
end;

function TForm1.ActiveSheet: TTMSFNCSpreadGrid;
begin
  if Sheets.ItemIndex = 1 then
    Result := Rates
  else
    Result := Budget;
end;

procedure TForm1.ShowCell(AGrid: TTMSFNCSpreadGrid; ACol, ARow: Integer);
begin
  CellName.Text := '<b>' + ColName(ACol) + IntToStr(ARow) + '</b>';
  Formula.Text := AGrid.Cells[ACol, ARow];
end;

procedure TForm1.SheetChange(Sender: TObject);
begin
  if not Assigned(Rates) then
    Exit;
  Budget.Visible := Sheets.ItemIndex = 0;
  Rates.Visible := Sheets.ItemIndex = 1;
  { a rate changed on the other sheet: the budget calculates again }
  Budget.Recalc;
  ShowCell(ActiveSheet, 2, 2);
  if Assigned(Sender) then
    ShowLastAction('Sheet ' + Sheets.Items[Sheets.ItemIndex].Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if not Assigned(Rates) then
    Exit;
  Budget.ShowFormula := ShowFormulaCheck.Checked;
  Rates.ShowFormula := ShowFormulaCheck.Checked;
  ShowLastAction('Formulas shown: ' + BoolToStr(ShowFormulaCheck.Checked, True));
end;

procedure TForm1.ResetClick(Sender: TObject);
begin
  FillRates;
  FillBudget;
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
