unit UDemo;

{ TMS FNC UI Pack - DataGrid Bands and Fixed Columns

  Captions over several columns (ColumnGroups, made in the designer): drag a caption to move all its columns, drag a
  column header to move one column. Fixed columns stay on the left and on the right, frozen columns stay after the left
  ones; scroll to see the rest move under them. The settings switch each of these. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCTheme, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridCell,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCTheme, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridCell,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, System.UITypes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCDataGridCore,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridCell,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CaptionsCaption: TTMSFNCHTMLText;
    ShowCheck: TTMSFNCCheckBox;
    MoveCheck: TTMSFNCCheckBox;
    LeaveCheck: TTMSFNCCheckBox;
    StickyCheck: TTMSFNCCheckBox;
    StayCaption: TTMSFNCHTMLText;
    StayRow: TTMSFNCPanel;
    StayRowLeft: TTMSFNCPanel;
    LeftLabel: TTMSFNCHTMLText;
    LeftCombo: TTMSFNCComboBox;
    StayRowRight: TTMSFNCPanel;
    RightLabel: TTMSFNCHTMLText;
    RightCombo: TTMSFNCComboBox;
    FreezeLabel: TTMSFNCHTMLText;
    FreezeCombo: TTMSFNCComboBox;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridAfterMoveColumnGroup(Sender: TObject; AGroup: TTMSFNCDataGridColumnGroup);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
    procedure GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
    procedure GridColumnDropped(Sender: TObject; AFromColumn, AToColumn: Integer);
  private
    FUpdating: Boolean;
    procedure ShowFreezeItems;
    procedure ShowMoved(const AText: string; AColumn: Integer);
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
  { the columns: 0 the number, 1-5 a text of Customers, 6-7 the sales of a half year, 8 their total }
  City = 3;
  FirstHalf = 6;
  Total = 8;
  Customers: array[1..11, 1..FirstHalf - 1] of string = (
    ('Brunner Interiors', 'Seestrasse 14', 'Zurich', 'Switzerland', 'Lena Brunner'),
    ('Studio Lindqvist', 'Storgatan 8', 'Malmo', 'Sweden', 'Eva Lindqvist'),
    ('Hotel Marisol', 'Calle del Mar 21', 'Valencia', 'Spain', 'Pablo Marin'),
    ('Dental Noord', 'Herestraat 55', 'Groningen', 'Netherlands', 'Joost Bakker'),
    ('Atelier Fontaine', 'Rue des Ateliers 3', 'Lyon', 'France', 'Claire Fontaine'),
    ('Harbor Books', 'Quay Street 40', 'Bristol', 'England', 'Tom Hughes'),
    ('Nordlys Design', 'Strandgaten 17', 'Bergen', 'Norway', 'Ida Solberg'),
    ('Casa Verde', 'Rua das Flores 9', 'Porto', 'Portugal', 'Rui Costa'),
    ('Maple Dental', 'King Street 112', 'Toronto', 'Canada', 'Anna Reid'),
    ('Alpine Outdoor', 'Bergweg 6', 'Innsbruck', 'Austria', 'Max Huber'),
    ('Lumen Optics', 'Keizerslaan 30', 'Brussels', 'Belgium', 'Sofie Peeters'));
  Sales: array[1..11, FirstHalf..FirstHalf + 1] of Integer = (
    (214, 188), (163, 171), (587, 402), (91, 118), (64, 72), (142, 97), (205, 233), (78, 104),
    (156, 149), (98, 127), (311, 286));

procedure TForm1.FormCreate(Sender: TObject);
var
  C, R: Integer;
begin
  Grid.BeginUpdate;
  for R := Low(Customers) to High(Customers) do
  begin
    Grid.Ints[0, R] := R;
    for C := 1 to FirstHalf - 1 do
      Grid.Strings[C, R] := Customers[R, C];
    Grid.Ints[FirstHalf, R] := Sales[R, FirstHalf];
    Grid.Ints[FirstHalf + 1, R] := Sales[R, FirstHalf + 1];
    Grid.Ints[Total, R] := Sales[R, FirstHalf] + Sales[R, FirstHalf + 1];
  end;
  Grid.EndUpdate;
  Grid.LeftColumn := City;
  ShowFreezeItems;
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
begin
  if FUpdating or (csLoading in ComponentState) then
    Exit;
  Grid.BeginUpdate;
  for I := 0 to Grid.ColumnGroups.Count - 1 do
    Grid.ColumnGroups[I].Visible := ShowCheck.Checked;
  Grid.Options.ColumnGroups.Moving := MoveCheck.Checked;
  Grid.Options.ColumnGroups.ColumnsLeave := LeaveCheck.Checked;
  Grid.Options.ColumnGroups.StickyText := StickyCheck.Checked;
  Grid.FixedColumnCount := LeftCombo.ItemIndex;
  Grid.FixedRightColumnCount := RightCombo.ItemIndex;
  Grid.FreezeColumnCount := FreezeCombo.ItemIndex;
  Grid.EndUpdate;
  if Sender is TTMSFNCCheckBox then
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked])
  else
    ShowLastAction(Format('Columns that stay: %d left, %d right, %d frozen',
      [Grid.FixedColumnCount, Grid.FixedRightColumnCount, Grid.FreezeColumnCount]));
  ShowFreezeItems;
end;

{ the choices of the frozen columns: the first columns after the left ones, by their headers }
procedure TForm1.ShowFreezeItems;
var
  frozen: Integer;
  first: string;
begin
  FUpdating := True;
  frozen := FreezeCombo.ItemIndex;
  first := Grid.Strings[Grid.FixedColumnCount, 0];
  FreezeCombo.Items[1] := first;
  FreezeCombo.Items[2] := first + ', ' + Grid.Strings[Grid.FixedColumnCount + 1, 0];
  FreezeCombo.ItemIndex := frozen;
  FUpdating := False;
end;

{ the columns with numbers are aligned right, also after they are moved: they are found by their header }
procedure TForm1.GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
var
  header: string;
begin
  header := Grid.Strings[ACell.Column, 0];
  if (header = 'Half 1') or (header = 'Half 2') or (header = 'Total') then
    ACell.Layout.TextAlign := gtaTrailing;
  if (header = 'Total') and (ACell.Row > 0) then
  begin
    { the text of the rows, not the smaller one of the fixed cells }
    ACell.Layout.Font.Assign(Grid.CellAppearance.NormalLayout.Font);
    ACell.Layout.Font.Style := [TFontStyle.fsBold];
  end;
end;

{ a line where the columns that stay meet the ones that scroll }
procedure TForm1.GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
var
  stay: Integer;
  X: Single;
begin
  stay := Grid.FixedColumnCount + Grid.FreezeColumnCount;
  if (stay > 0) and (ACell.Column = stay - 1) then
    X := ACell.Rect.Right - 1
  else if (Grid.FixedRightColumnCount > 0) and (ACell.Column = Grid.ColumnCount - Grid.FixedRightColumnCount) then
    X := ACell.Rect.Left + 1
  else
    Exit;
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Width := 1;
  AGraphics.Stroke.Color := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current)[ttBorderStrong];
  AGraphics.DrawLine(PointF(X, ACell.Rect.Top), PointF(X, ACell.Rect.Bottom));
end;

procedure TForm1.GridAfterMoveColumnGroup(Sender: TObject; AGroup: TTMSFNCDataGridColumnGroup);
begin
  ShowMoved(AGroup.Text, Grid.ColumnGroupColumns(AGroup)[0]);
end;

procedure TForm1.GridColumnDropped(Sender: TObject; AFromColumn, AToColumn: Integer);
begin
  ShowMoved(Grid.Strings[AToColumn, 0], AToColumn);
end;

procedure TForm1.ShowMoved(const AText: string; AColumn: Integer);
begin
  if AColumn > 0 then
    ShowLastAction(AText + ' moved after ' + Grid.Strings[AColumn - 1, 0])
  else
    ShowLastAction(AText + ' moved to the front');
  ShowFreezeItems;
end;

end.
