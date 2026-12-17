unit UDemo;

{ TMS FNC UI Pack - DataGrid Merging

  A list of cars, sorted by brand, with two cells merged from the start. Drag over cells to select a range and merge
  it into one cell, or select a merged cell and split it again. The settings switch sorting on a click on a column
  header and the fixed first column. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    MergeCaption: TTMSFNCHTMLText;
    MergeNote: TTMSFNCHTMLText;
    MergeButton: TTMSFNCButton;
    SplitButton: TTMSFNCButton;
    SplitAllButton: TTMSFNCButton;
    GridCaption: TTMSFNCHTMLText;
    SortCheck: TTMSFNCCheckBox;
    FixedCheck: TTMSFNCCheckBox;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure MergeButtonClick(Sender: TObject);
    procedure SplitButtonClick(Sender: TObject);
    procedure SplitAllButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
  private
    function RangeText(const ARange: TTMSFNCDataGridCellCoordRange): string;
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
  Headers: array[1..8] of string = ('Brand', 'Type', 'CC', 'Hp', 'Cyl', 'Kw', 'Price', 'Country');

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  {$IFDEF WEBLIB}
  Grid.LoadFromCSVData('CARS.CSV', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('CARS.CSV');
  {$ENDIF}
  Grid.Sort(1, gsdAscending);
  for I := Low(Headers) to High(Headers) do
    Grid.Cells[I, 0] := Headers[I];
  Grid.MergeCells(3, 3, 3, 3);
  Grid.MergeCells(7, 10, 2, 4);
end;

function TForm1.RangeText(const ARange: TTMSFNCDataGridCellCoordRange): string;
begin
  Result := Format('columns %d-%d, rows %d-%d', [ARange.StartCell.Column, ARange.StopCell.Column,
    ARange.StartCell.Row, ARange.StopCell.Row]);
end;

procedure TForm1.MergeButtonClick(Sender: TObject);
begin
  Grid.MergeRange(Grid.Selection);
  ShowLastAction('Merged ' + RangeText(Grid.Selection));
end;

procedure TForm1.SplitButtonClick(Sender: TObject);
begin
  if not Grid.IsCellMerged(Grid.Selection.StartCell) then
  begin
    ShowLastAction('The selected cell is not merged');
    Exit;
  end;
  Grid.SplitCell(Grid.Selection.StartCell);
  ShowLastAction('Split the cell at ' + RangeText(Grid.Selection));
end;

procedure TForm1.SplitAllButtonClick(Sender: TObject);
var
  C, R: Integer;
begin
  for R := 0 to Grid.RowCount - 1 do
    for C := 0 to Grid.ColumnCount - 1 do
      if Grid.IsCellMerged(MakeCell(C, R)) then
        Grid.SplitCell(MakeCell(C, R));
  ShowLastAction('Every merged cell split');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Sorting.Enabled := SortCheck.Checked;
  Grid.FixedColumnCount := Ord(FixedCheck.Checked);
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

end.
