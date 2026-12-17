unit UDemo;

{ TMS FNC UI Pack - DataGrid AutoFill

  Rows 1 and 2 hold two seed values per column: numbers, floats, dates, times, day names, two custom lists (status,
  priority), item codes and letters. Select seed cells and drag the fill handle at the corner of the selection to fill
  a series, or let the buttons fill a column in code (AutoFill). A list of departments comes from
  OnAutoFillGetCustomList; letters step through the alphabet in OnAutoFillCalculateValue. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Rtti, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCButton, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Rtti, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCButton, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCell,
  FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData,
  WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FillCaption: TTMSFNCHTMLText;
    FillNote: TTMSFNCHTMLText;
    HandleCheck: TTMSFNCCheckBox;
    CodeCaption: TTMSFNCHTMLText;
    FillNumbersButton: TTMSFNCButton;
    FillDatesButton: TTMSFNCButton;
    ResetButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure FillNumbersButtonClick(Sender: TObject);
    procedure FillDatesButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure GridAutoFillGetCustomList(Sender: TObject; BaseValue: string; var Values: TArray<string>;
      var Handled: Boolean);
    procedure GridAutoFillCalculateValue(Sender: TObject; SourceCells: TTMSFNCDataGridCellCoordRange;
      SourceValues: TArray<TTMSFNCDataGridCellValue>; TargetCells: TTMSFNCDataGridCellCoordRange; FillIndex: Integer;
      Direction: TTMSFNCDataGridDataAutoFillDirection; var NewValue: TTMSFNCDataGridCellValue; var Handled: Boolean);
  private
    procedure LoadDemoData;
    procedure FillColumn(AColumn: Integer);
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
  OnOff: array[Boolean] of string = ('off', 'on');
  NumbersColumn = 0;
  DatesColumn = 2;
  Headers: array[0..8] of string = ('Numbers', 'Floats', 'Dates', 'Times', 'Days', 'Status', 'Priority', 'Item Code',
    'Letters');
  { two seed values per column, rows 1 and 2 }
  Seeds: array[0..8, 0..1] of string = (('1', '2'), ('10.5', '11.0'), ('2026-01-01', '2026-01-02'),
    ('09:00', '09:15'), ('Monday', 'Tuesday'), ('TODO', 'In Progress'), ('Low', 'Medium'), ('ITEM-001', 'ITEM-002'),
    ('a', 'b'));
  Departments: array[0..4] of string = ('Sales', 'Marketing', 'Engineering', 'Support', 'HR');

function IsLowerLetter(const S: string): Boolean;
begin
  Result := (Length(S) = 1) and (S[1] >= 'a') and (S[1] <= 'z');
end;

function IsDepartment(const S: string): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Low(Departments) to High(Departments) do
    if SameText(S, Departments[I]) then
      Exit(True);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Grid.AutoFillCustomListSet('StatusList', ['TODO', 'In Progress', 'Review', 'Done']);
  Grid.AutoFillCustomListSet('PriorityList', ['Low', 'Medium', 'High', 'Critical']);
  Grid.AutoFillCustomListSet('QuarterList', ['Q1', 'Q2', 'Q3', 'Q4']);
  Grid.AutoFillCustomListSet('RatingList', ['Poor', 'Fair', 'Good', 'Excellent']);
  LoadDemoData;
end;

procedure TForm1.LoadDemoData;
var
  c: Integer;
begin
  Grid.BeginUpdate;
  try
    Grid.ClearData;
    for c := Low(Headers) to High(Headers) do
    begin
      Grid.Cells[c, 0] := Headers[c];
      Grid.Cells[c, 1] := Seeds[c, 0];
      Grid.Cells[c, 2] := Seeds[c, 1];
    end;
    { the numbers and floats as values, not as text }
    Grid.Ints[NumbersColumn, 1] := 1;
    Grid.Ints[NumbersColumn, 2] := 2;
    Grid.Floats[1, 1] := 10.5;
    Grid.Floats[1, 2] := 11.0;
  finally
    Grid.EndUpdate;
  end;
end;

{ fills the column down to the last row from its two seed values }
procedure TForm1.FillColumn(AColumn: Integer);
begin
  Grid.AutoFill(MakeCell(AColumn, 1), MakeCell(AColumn, 2), MakeCell(AColumn, 1), MakeCell(AColumn, Grid.RowCount - 1));
  ShowLastAction(Format('%s filled from the seeds in rows 1 and 2', [Headers[AColumn]]));
end;

procedure TForm1.FillNumbersButtonClick(Sender: TObject);
begin
  FillColumn(NumbersColumn);
end;

procedure TForm1.FillDatesButtonClick(Sender: TObject);
begin
  FillColumn(DatesColumn);
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  LoadDemoData;
  ShowLastAction('Seed values back, the rest cleared');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Selection.AutoFill := HandleCheck.Checked;
  ShowLastAction(HandleCheck.Text + ': ' + OnOff[HandleCheck.Checked]);
end;

{ a list the grid does not know: any department fills with the next departments }
procedure TForm1.GridAutoFillGetCustomList(Sender: TObject; BaseValue: string; var Values: TArray<string>;
  var Handled: Boolean);
var
  I: Integer;
begin
  if not IsDepartment(BaseValue) then
    Exit;
  SetLength(Values, Length(Departments));
  for I := Low(Departments) to High(Departments) do
    Values[I] := Departments[I];
  Handled := True;
end;

{ single lower-case letters step through the alphabet by the step between the seeds, wrapping from z to a }
procedure TForm1.GridAutoFillCalculateValue(Sender: TObject; SourceCells: TTMSFNCDataGridCellCoordRange;
  SourceValues: TArray<TTMSFNCDataGridCellValue>; TargetCells: TTMSFNCDataGridCellCoordRange; FillIndex: Integer;
  Direction: TTMSFNCDataGridDataAutoFillDirection; var NewValue: TTMSFNCDataGridCellValue; var Handled: Boolean);
var
  I, step, newChar: Integer;
begin
  Handled := False;
  if Length(SourceValues) < 2 then
    Exit;
  for I := 0 to High(SourceValues) do
    if not IsLowerLetter(TTMSFNCDataGridData.ValueToString(SourceValues[I])) then
      Exit;

  step := Ord(TTMSFNCDataGridData.ValueToString(SourceValues[1])[1]) -
    Ord(TTMSFNCDataGridData.ValueToString(SourceValues[0])[1]);
  newChar := Ord(TTMSFNCDataGridData.ValueToString(SourceValues[High(SourceValues)])[1]) + FillIndex * step;

  if newChar > Ord('z') then
    newChar := Ord('a') + ((newChar - Ord('a')) mod 26)
  else if newChar < Ord('a') then
    newChar := Ord('z') - ((Ord('a') - newChar - 1) mod 26);

  NewValue := Char(newChar);
  Handled := True;
end;

end.
