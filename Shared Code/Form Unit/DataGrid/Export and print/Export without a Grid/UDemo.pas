unit UDemo;

{ TMS FNC UI Pack - DataGrid Export without a Grid

  The data of train.csv is held by a TTMSFNCDataGridRenderer that is never shown: no grid is on the form. It exports
  to CSV and HTML itself, to XLS through TTMSFNCDataGridExcelIO (not on WEB) and to PDF through TTMSFNCDataGridPDFIO.
  The files are written next to the application (WEB: downloaded by the browser); each export is listed. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCListBox, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCPDFIO, VCL.TMSFNCDataGridPDFIO,
  VCL.TMSFNCDataGridExcelIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCListBox, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCPDFIO, FMX.TMSFNCDataGridPDFIO,
  FMX.TMSFNCDataGridExcelIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCListBox, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCPDFIO,
  WEBLib.TMSFNCDataGridPDFIO, WEBLib.TMSFNCPDFLib,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ExportCaption: TTMSFNCHTMLText;
    CsvButton: TTMSFNCButton;
    HtmlButton: TTMSFNCButton;
    XlsButton: TTMSFNCButton;
    PdfButton: TTMSFNCButton;
    OptionsCaption: TTMSFNCHTMLText;
    OpenCheck: TTMSFNCCheckBox;
    DataText: TTMSFNCHTMLText;
    ExportsCaption: TTMSFNCHTMLText;
    ExportsList: TTMSFNCListBox;
    PDFExport: TTMSFNCDataGridPDFIO;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CsvButtonClick(Sender: TObject);
    procedure HtmlButtonClick(Sender: TObject);
    procedure XlsButtonClick(Sender: TObject);
    procedure PdfButtonClick(Sender: TObject);
  private
    FData: TTMSFNCDataGridRenderer;
    procedure Exported(const AFile: string);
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  { the renderer is the data, not a control: it is never shown }
  FData := TTMSFNCDataGridRenderer.Create;
  FData.Options.IO.StartRow := 0;
  FData.Options.IO.StartColumn := 0;
  FData.Options.IO.OpenAfterCreation := OpenCheck.Checked;
  {$IFDEF WEBLIB}
  { a PDF in the browser embeds its font: the export waits until Roboto is in the font cache }
  XlsButton.Visible := False;
  PdfButton.Enabled := False;
  Application.OnFontCacheReady := FontCacheReady;
  AddFontToCache('https://download.tmssoftware.com/tmsweb/pdf/fonts/Roboto-Regular.ttf');
  AddFontToCache('https://download.tmssoftware.com/tmsweb/pdf/fonts/Roboto-Bold.ttf');
  FData.GlobalFont.Name := 'Roboto';
  PDFExport.Options.DefaultFont.Name := 'Roboto';
  PDFExport.Options.HeaderFont.Name := 'Roboto';
  PDFExport.Options.FooterFont.Name := 'Roboto';
  PDFExport.Options.PageNumberFont.Name := 'Roboto';
  FData.LoadFromCSVData('train.csv', TEncoding.UTF8);
  {$ELSE}
  FData.LoadFromCSVData('train.csv');
  {$ENDIF}
  DataText.Text := '<b>train.csv</b> is held by a TTMSFNCDataGridRenderer without a grid. Each export writes the '
    + 'whole data set.';
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FData.Free;
end;

{$IFDEF WEBLIB}
procedure TForm1.FontCacheReady(Sender: TObject);
begin
  PdfButton.Enabled := True;
end;
{$ENDIF}

procedure TForm1.SettingChange(Sender: TObject);
begin
  FData.Options.IO.OpenAfterCreation := OpenCheck.Checked;
  PDFExport.Options.OpenInPDFReader := OpenCheck.Checked;
end;

procedure TForm1.Exported(const AFile: string);
begin
  ExportsList.Items.Add.Text := AFile + ' (' + TimeToStr(Now) + ')';
  ShowLastAction('Exported ' + AFile);
end;

procedure TForm1.CsvButtonClick(Sender: TObject);
begin
  FData.SaveToCSVData('Export.csv');
  Exported('Export.csv');
end;

procedure TForm1.HtmlButtonClick(Sender: TObject);
begin
  FData.SaveToHTMLData('Export.html');
  Exported('Export.html');
end;

{ hidden on WEB: the Excel export writes a file with the platform's file system }
procedure TForm1.XlsButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  x: TTMSFNCDataGridExcelIO;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  x := TTMSFNCDataGridExcelIO.Create(nil);
  try
    x.Renderer := FData;
    x.Options.ExportOverwrite := TOverwriteMode.omAlways;
    x.Options.ExportShowInExcel := OpenCheck.Checked;
    x.DataGridStartCol := 0;
    x.DataGridStartRow := 0;
    x.XLSExport('Export.xls');
  finally
    x.Free;
  end;
  Exported('Export.xls');
  {$ENDIF}
end;

procedure TForm1.PdfButtonClick(Sender: TObject);
begin
  PDFExport.Renderer := FData;
  PDFExport.Save('Export.pdf');
  Exported('Export.pdf');
end;

end.
