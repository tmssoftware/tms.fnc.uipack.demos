unit UDemo;

{ TMS FNC UI Pack - SpreadGrid

  A spreadsheet grid: type values and formulas, show the formulas instead of their results, switch between A1 and
  R1C1 cell names, and load three examples (named cells, ranges over 100 rows, a CSV file). Two custom functions
  (BFS and SELECT) come from events. The bar above the sheet shows the selected cell or the last formula error. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCGridData, VCL.TMSFNCCustomGrid, VCL.TMSFNCGrid,
  VCL.TMSFNCSpreadGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCGridData, FMX.TMSFNCCustomGrid, FMX.TMSFNCGrid,
  FMX.TMSFNCSpreadGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ViewCaption: TTMSFNCHTMLText;
    ShowFormulaCheck: TTMSFNCCheckBox;
    NameModeCheck: TTMSFNCCheckBox;
    ExamplesCaption: TTMSFNCHTMLText;
    NamesButton: TTMSFNCButton;
    RangesButton: TTMSFNCButton;
    FileButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    FunctionsNote: TTMSFNCHTMLText;
    FormulaBar: TTMSFNCHTMLText;
    Sheet: TTMSFNCSpreadGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure NamesButtonClick(Sender: TObject);
    procedure RangesButtonClick(Sender: TObject);
    procedure FileButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure SheetCellEditValidateData(Sender: TObject; ACol, ARow: Integer; CellEditor: TControl;
      var CellString: string; var Allow: Boolean);
    procedure SheetSelectCell(Sender: TObject; ACol, ARow: Integer; var Allow: Boolean);
    procedure SheetFormulaError(Sender: TObject; ACol, ARow, ErrType, ErrPos, ErrParam: Integer; ErrStr: string);
    procedure SheetIsCustomFunction(Sender: TObject; var func: string; var match: Boolean);
    procedure SheetCalcCustomFunction(Sender: TObject; var func: string; var param: Double);
  private
    procedure UseNameMode(AMode: TCellNameMode);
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
  RangeRows = 100;

procedure TForm1.FormCreate(Sender: TObject);
begin
  { the formulas and the CSV file use a decimal point }
  FormatSettings.DecimalSeparator := '.';
  FormatSettings.ThousandSeparator := ',';
  Sheet.DefaultColumnWidth := 96;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Sheet.ShowFormula := ShowFormulaCheck.Checked;
  if NameModeCheck.Checked then
    Sheet.CellNameMode := nmRC
  else
    Sheet.CellNameMode := nmA1;
end;

{ the examples set the name mode their formulas use; the check box follows }
procedure TForm1.UseNameMode(AMode: TCellNameMode);
begin
  NameModeCheck.Checked := AMode = nmRC;
  Sheet.CellNameMode := AMode;
end;

procedure TForm1.NamesButtonClick(Sender: TObject);
begin
  Sheet.ClearNormalCells;
  UseNameMode(nmRC);
  Sheet.Cells[1, 1] := 'Price';
  Sheet.Cells[1, 2] := 'Tax';
  Sheet.Floats[2, 1] := 100;
  Sheet.Floats[2, 2] := 15;
  Sheet.CellName[2, 1] := 'PRICE';
  Sheet.CellName[2, 2] := 'TAX';
  Sheet.Cells[2, 3] := '=PRICE+(PRICE*TAX/100)';
  Sheet.Floats[3, 1] := 100;
  Sheet.Floats[3, 2] := 15;
  Sheet.Cells[3, 3] := '=R1C3+(R1C3*R2C3/100)';
  Sheet.Recalc;
  ShowLastAction('Named cells PRICE and TAX');
end;

procedure TForm1.RangesButtonClick(Sender: TObject);
var
  i: Integer;
  r: string;
begin
  Sheet.BeginUpdate;
  try
    Sheet.RowCount := RangeRows + 1;
    Sheet.ClearNormalCells;
    Sheet.AutoRecalc := False;
    UseNameMode(nmRC);
    for i := 1 to RangeRows do
    begin
      r := '(R' + IntToStr(i) + 'C1:R' + IntToStr(RangeRows) + 'C1)';
      Sheet.Floats[1, i] := i;
      Sheet.Cells[2, i] := '=SUM' + r;
      Sheet.Cells[3, i] := '=AVERAGE' + r;
      Sheet.Cells[4, i] := '=MIN' + r;
      Sheet.Cells[5, i] := '=MAX' + r;
      if i < RangeRows then
        Sheet.Cells[6, i] := '=STDEV' + r;
    end;
    Sheet.InsertRows(1, 1);
    Sheet.AutoHeaders := True;
    Sheet.Cells[2, 1] := 'SUM';
    Sheet.Cells[3, 1] := 'AVERAGE';
    Sheet.Cells[4, 1] := 'MIN';
    Sheet.Cells[5, 1] := 'MAX';
    Sheet.Cells[6, 1] := 'STDEV';
    Sheet.Recalc;
    Sheet.AutoRecalc := True;
  finally
    Sheet.EndUpdate;
  end;
  ShowLastAction(Format('Ranges over %d rows', [RangeRows]));
end;

{ spread.csv is next to the application }
procedure TForm1.FileButtonClick(Sender: TObject);
begin
  UseNameMode(nmA1);
  Sheet.ClearNormalCells;
  Sheet.LoadFromCSV('spread.csv');
  ShowLastAction('Loaded spread.csv');
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Sheet.ClearNormalCells;
  ShowLastAction('Sheet cleared');
end;

procedure TForm1.SheetCellEditValidateData(Sender: TObject; ACol, ARow: Integer; CellEditor: TControl;
  var CellString: string; var Allow: Boolean);
begin
  FormulaBar.Text := CellString;
end;

procedure TForm1.SheetSelectCell(Sender: TObject; ACol, ARow: Integer; var Allow: Boolean);
begin
  FormulaBar.Text := Sheet.Cells[ACol, ARow];
end;

procedure TForm1.SheetFormulaError(Sender: TObject; ACol, ARow, ErrType, ErrPos, ErrParam: Integer; ErrStr: string);
begin
  FormulaBar.Text := Format('Error in cell %d:%d at position %d: %s', [ACol, ARow, ErrPos, ErrStr]);
end;

procedure TForm1.SheetIsCustomFunction(Sender: TObject; var func: string; var match: Boolean);
begin
  match := Pos('BFS', func) = 1;
  if match then
    func := 'BFS'
  else
  begin
    match := Pos('SELECT', func) = 1;
    if match then
      func := 'SELECT';
  end;
end;

procedure TForm1.SheetCalcCustomFunction(Sender: TObject; var func: string; var param: Double);
begin
  if func = 'BFS' then
    param := param * 2;
  if func = 'SELECT' then
    param := 125;
end;

end.
