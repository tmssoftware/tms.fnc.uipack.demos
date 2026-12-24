unit UDemo;

{ TMS FNC UI Pack - DataGrid XLS Export

  TTMSFNCDataGridExcelIO reads an .xls file into the grid and writes the grid to one, with the cell properties: fill
  colours, alignment, font styles, merged cells and images from a bitmap container. Import CARS.xls, export to
  gridexport.xls, or put the sample cells back. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.UITypes, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCBitmapContainer, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCDataGridExcelIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCBitmapContainer, FMX.TMSFNCDataGridCore,
  FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  FMX.TMSFNCDataGridExcelIO,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ImportCaption: TTMSFNCHTMLText;
    ImportNote: TTMSFNCHTMLText;
    ImportButton: TTMSFNCButton;
    SampleButton: TTMSFNCButton;
    ExportCaption: TTMSFNCHTMLText;
    OpenFileCheck: TTMSFNCCheckBox;
    ExportButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    BitmapContainer: TTMSFNCBitmapContainer;
    ExcelIO: TTMSFNCDataGridExcelIO;
    procedure FormCreate(Sender: TObject);
    procedure ImportButtonClick(Sender: TObject);
    procedure SampleButtonClick(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
  private
    procedure FillSample;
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
  ImportFile = 'CARS.xls';
  ExportFile = 'gridexport.xls';
  OnOff: array[Boolean] of string = ('off', 'on');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillSample;
end;

{ random values with a cell fill, alignment, font style, a merged cell and three images, for the export to carry }
procedure TForm1.FillSample;
begin
  Grid.BeginUpdate;
  try
    Grid.Clear;
    Grid.ColumnCount := 6;
    Grid.RowCount := 10;
    Grid.RandomFill;
    Grid.AutoNumberColumn(0);
    Grid.Layouts[2, 2].Fill.Color := gcRed;
    Grid.Layouts[3, 3].Fill.Color := gcLime;
    Grid.Layouts[4, 4].Fill.Color := gcYellow;
    Grid.Layouts[2, 3].TextAlign := gtaCenter;
    Grid.Layouts[3, 4].TextAlign := gtaTrailing;
    Grid.Layouts[1, 1].Font.Style := [TFontStyle.fsBold];
    Grid.Layouts[1, 2].Font.Style := [TFontStyle.fsItalic];
    Grid.MergeCells(1, 4, 2, 2);
    Grid.AddBitmap(1, 7, '1');
    Grid.AddBitmap(1, 8, '2');
    Grid.AddBitmap(1, 9, '3');
  finally
    Grid.EndUpdate;
  end;
end;

procedure TForm1.ImportButtonClick(Sender: TObject);
begin
  ExcelIO.XLSImport(ImportFile);
  ShowLastAction(Format('Imported %s: %d rows', [ImportFile, Grid.RowCount]));
end;

procedure TForm1.SampleButtonClick(Sender: TObject);
begin
  FillSample;
  ShowLastAction('Sample cells back in the grid');
end;

{ the file is written next to the application; the spreadsheet application opens it when the setting asks for it }
procedure TForm1.ExportButtonClick(Sender: TObject);
begin
  ExcelIO.XLSExport(ExportFile);
  if OpenFileCheck.Checked then
    TTMSFNCUtils.OpenFile(ExportFile);
  ShowLastAction('Exported to ' + ExportFile);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction(OpenFileCheck.Text + ': ' + OnOff[OpenFileCheck.Checked]);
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

end.
