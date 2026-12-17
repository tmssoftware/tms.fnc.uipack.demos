unit UDemo;

{ TMS FNC UI Pack - DataGrid Cell Controls

  Any control can live in a cell. Row 1 shows the five control aligns (ControlAligns), rows 2 to 4 the nine control
  positions (ControlPositions); below them data progress bars, a check box column, a radio button column and a complete
  grid in a merged cell. Each button reports its click; the grid exports to PDF with its controls. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCell,
  FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGridCore,
  WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  WEBLib.TMSFNCDataGridPDFIO,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CellsCaption: TTMSFNCHTMLText;
    CellsNote: TTMSFNCHTMLText;
    PdfCaption: TTMSFNCHTMLText;
    OpenPdfCheck: TTMSFNCCheckBox;
    PdfButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    PDFIO: TTMSFNCDataGridPDFIO;
    procedure FormCreate(Sender: TObject);
    procedure PdfButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
  private
    function AddCellButton(AColumn, ARow: Integer; const AText: string): TTMSFNCButton;
    procedure CellButtonClick(Sender: TObject);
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
  ExportFile = 'Export.pdf';
  OnOff: array[Boolean] of string = ('off', 'on');
  AlignNames: array[gcaLeft..gcaClient] of string = ('Left', 'Top', 'Right', 'Bottom', 'Client');
  PositionNames: array[TTMSFNCDataGridCellControlPosition] of string = ('Top Left', 'Top Center', 'Top Right',
    'Center Left', 'Center Center', 'Center Right', 'Bottom Left', 'Bottom Center', 'Bottom Right');
  ControlRowHeight = 100;

procedure TForm1.FormCreate(Sender: TObject);
var
  a: TTMSFNCDataGridCellControlAlign;
  p: TTMSFNCDataGridCellControlPosition;
  I: Integer;
  g: TTMSFNCDataGridRenderer;
begin
  {$IFDEF WEBLIB}
  { a PDF on WEB needs its fonts in the font cache first: the PDF Export demo shows how }
  PdfCaption.Visible := False;
  OpenPdfCheck.Visible := False;
  PdfButton.Visible := False;
  {$ENDIF}

  Grid.BeginUpdate;
  try
    Grid.LinearFill;
    for I := 1 to 4 do
      Grid.RowHeights[I] := ControlRowHeight;

    { row 1: a button per align, from column 0 }
    for a := Low(AlignNames) to High(AlignNames) do
    begin
      AddCellButton(Ord(a) - Ord(gcaLeft), 1, AlignNames[a]);
      Grid.ControlAligns[Ord(a) - Ord(gcaLeft), 1] := a;
    end;

    { rows 2 to 4: the nine positions, three per row }
    for p := Low(PositionNames) to High(PositionNames) do
    begin
      AddCellButton(Ord(p) mod 3, 2 + Ord(p) div 3, PositionNames[p]);
      Grid.ControlPositions[Ord(p) mod 3, 2 + Ord(p) div 3] := p;
    end;

    for I := 5 to 8 do
    begin
      Grid.AddDataProgressBar(0, I);
      Grid.Ints[0, I] := (I - 4) * 25;
    end;

    Grid.AddDataCheckBoxColumn(5);
    Grid.AddRadioButtonColumn(6);
    for I := 0 to Grid.RowCount - 1 do
      Grid.Booleans[5, I] := Random(2) = 0;

    Grid.MergeCells(2, 9, 4, 5);
    g := Grid.AddGrid(2, 9);
    g.ColumnCount := 10;
    g.LoadSampleData;
  finally
    Grid.EndUpdate;
  end;
end;

function TForm1.AddCellButton(AColumn, ARow: Integer; const AText: string): TTMSFNCButton;
begin
  Result := TTMSFNCButton.Create(Self);
  Result.Text := AText;
  Result.OnClick := CellButtonClick;
  Grid.Controls[AColumn, ARow] := Result;
end;

procedure TForm1.CellButtonClick(Sender: TObject);
begin
  ShowLastAction('Cell button clicked: ' + (Sender as TTMSFNCButton).Text);
end;

{ Export.pdf next to the application; the PDF reader opens it when the setting asks for it }
procedure TForm1.PdfButtonClick(Sender: TObject);
begin
  PDFIO.Options.OpenInPDFReader := OpenPdfCheck.Checked;
  PDFIO.Save(ExportFile);
  ShowLastAction('Exported to ' + ExportFile);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction(OpenPdfCheck.Text + ': ' + OnOff[OpenPdfCheck.Checked]);
end;

end.
