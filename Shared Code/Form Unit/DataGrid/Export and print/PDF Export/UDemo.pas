unit UDemo;

{ TMS FNC UI Pack - DataGrid PDF Export

  TTMSFNCDataGridPDFIO writes the grid to gridexport.pdf with a header, a footer that numbers the pages, and the cell
  properties: fills, alignment, rotated text, font styles, merged cells and images from a bitmap container. "Text only"
  leaves the fills and images out of the export (OnBeforeDrawCell with ACell.IsExporting). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.UITypes, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCBitmapContainer, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCBitmapContainer, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData,
  FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCBitmapContainer,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridPDFIO, WEBLib.TMSFNCPDFLib,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ExportCaption: TTMSFNCHTMLText;
    ExportNote: TTMSFNCHTMLText;
    TextOnlyCheck: TTMSFNCCheckBox;
    OpenPdfCheck: TTMSFNCCheckBox;
    ExportButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    BitmapContainer: TTMSFNCBitmapContainer;
    PDFIO: TTMSFNCDataGridPDFIO;
    procedure FormCreate(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
    procedure GridBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell;
      var ACanDraw: Boolean);
    procedure PDFIOGetFooter(Sender, AExportObject: TObject; APageIndex: Integer; var AFooter: string);
  private
    function CellLayout(AColumn, ARow: Integer): TTMSFNCDataGridCellLayout;
    {$IFDEF WEBLIB}
    procedure FontCacheReady(Sender: TObject);
    {$ENDIF}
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
  ExportFile = 'gridexport.pdf';
  OnOff: array[Boolean] of string = ('off', 'on');
  {$IFDEF WEBLIB}
  { a PDF made in the browser embeds its fonts: they are loaded into the font cache first }
  WebFont = 'Roboto';
  WebFontsURL = 'https://download.tmssoftware.com/tmsweb/pdf/fonts/';
  WebFonts: array[0..3] of string = ('Roboto-Regular.ttf', 'Roboto-Bold.ttf', 'Roboto-BoldItalic.ttf', 'Roboto-Italic.ttf');
  {$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
{$IFDEF WEBLIB}
var
  I: Integer;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  ExportButton.Enabled := False;
  Application.OnFontCacheReady := FontCacheReady;
  for I := Low(WebFonts) to High(WebFonts) do
    AddFontToCache(WebFontsURL + WebFonts[I]);
  Grid.GlobalFont.Name := WebFont;
  PDFIO.Options.DefaultFont.Name := WebFont;
  PDFIO.Options.HeaderFont.Name := WebFont;
  PDFIO.Options.FooterFont.Name := WebFont;
  PDFIO.Options.PageNumberFont.Name := WebFont;
  PDFIO.Options.FontFallBackList.Insert(0, WebFont);
  {$ENDIF}

  Grid.BeginUpdate;
  try
    Grid.LoadSampleData;
    Grid.AutoNumberColumn(0);
    CellLayout(2, 2).Fill.Color := gcRed;
    CellLayout(3, 3).Fill.Color := gcLime;
    CellLayout(4, 4).Fill.Color := gcYellow;
    CellLayout(4, 5).TextAngle := 90;
    CellLayout(2, 3).TextAlign := gtaCenter;
    CellLayout(3, 4).TextAlign := gtaTrailing;
    CellLayout(1, 1).Font.Style := [TFontStyle.fsBold];
    CellLayout(1, 2).Font.Style := [TFontStyle.fsItalic];
    Grid.MergeCells(1, 4, 2, 2);
    Grid.AddBitmap(1, 7, '1');
    Grid.AddBitmap(1, 8, '2');
    Grid.AddBitmap(1, 9, '3');
    Grid.AutoSizeGrid;
    Grid.ColumnWidths[0] := 50;
  finally
    Grid.EndUpdate;
  end;
end;

{ the layout of one cell; on WEB in the font the PDF embeds }
function TForm1.CellLayout(AColumn, ARow: Integer): TTMSFNCDataGridCellLayout;
begin
  Result := Grid.Layouts[AColumn, ARow];
  {$IFDEF WEBLIB}
  Result.Font.Name := WebFont;
  {$ENDIF}
end;

{$IFDEF WEBLIB}
procedure TForm1.FontCacheReady(Sender: TObject);
begin
  ExportButton.Enabled := True;
end;
{$ENDIF}

{ gridexport.pdf next to the application (WEB: a download); the PDF reader opens it when the setting asks for it }
procedure TForm1.ExportButtonClick(Sender: TObject);
begin
  PDFIO.Options.OpenInPDFReader := OpenPdfCheck.Checked;
  PDFIO.Save(ExportFile);
  ShowLastAction('Exported to ' + ExportFile);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

{ the last column in red, right aligned: the export takes the layout along }
procedure TForm1.GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
begin
  if ACell.Column = 5 then
  begin
    ACell.Layout.Font.Color := gcRed;
    ACell.Layout.TextAlign := gtaTrailing;
  end;
end;

{ "Text only": while exporting, a cell draws its text and border, no fill and no image }
procedure TForm1.GridBeforeDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell;
  var ACanDraw: Boolean);
begin
  if TextOnlyCheck.Checked and ACell.IsExporting then
    ACell.DrawElements := [gcdText, gcdStroke];
end;

procedure TForm1.PDFIOGetFooter(Sender, AExportObject: TObject; APageIndex: Integer; var AFooter: string);
begin
  AFooter := 'Page ' + IntToStr(APageIndex + 1);
end;

end.
