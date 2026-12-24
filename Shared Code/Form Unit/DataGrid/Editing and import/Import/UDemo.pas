unit UDemo;

{ TMS FNC UI Pack - DataGrid Import

  The import dialog brings a CSV, JSON, XML or tab separated text file into the grid: pick the file, see the
  preview with the detected delimiter, header row and column types, change a type and import. Sample files of
  every format lie next to the demo in Shared Code\Business Logic\DataGrid Import; the dialog starts there.
  The imported rows replace or follow the data already in the grid. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.IOUtils, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCPanel, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridImportDialog,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.IOUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCPanel, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridImportDialog,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FormatCaption: TTMSFNCHTMLText;
    Format0Radio: TTMSFNCRadioButton;
    Format1Radio: TTMSFNCRadioButton;
    Format2Radio: TTMSFNCRadioButton;
    Format3Radio: TTMSFNCRadioButton;
    Format4Radio: TTMSFNCRadioButton;
    OptionsCaption: TTMSFNCHTMLText;
    ReplaceCheck: TTMSFNCCheckBox;
    HeaderCheck: TTMSFNCCheckBox;
    TypesCheck: TTMSFNCCheckBox;
    ImportCaption: TTMSFNCHTMLText;
    ChooseButton: TTMSFNCButton;
    Sample0Button: TTMSFNCButton;
    Sample1Button: TTMSFNCButton;
    Sample2Button: TTMSFNCButton;
    Sample3Button: TTMSFNCButton;
    ResultBar: TTMSFNCPanel;
    ResetButton: TTMSFNCButton;
    ResultText: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    ImportDialog: TTMSFNCDataGridImportDialog;
    procedure FormCreate(Sender: TObject);
    procedure ImportClick(Sender: TObject);
    procedure ImportSampleClick(Sender: TObject);
    procedure ResetClick(Sender: TObject);
  private
    FFormatRadios: array[TTMSFNCDataGridImportFormat] of TTMSFNCRadioButton;
    FSampleFolder: string;
    procedure FillSample;
    procedure RunImport(const AFileName: string);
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  { the radios by the order of the import formats (their Tag) }
  FFormatRadios[gifAuto] := Format0Radio;
  FFormatRadios[gifCSV] := Format1Radio;
  FFormatRadios[gifJSON] := Format2Radio;
  FFormatRadios[gifXML] := Format3Radio;
  FFormatRadios[gifText] := Format4Radio;
  { the sample files of the demo, next to the shared code }
  FSampleFolder := TPath.GetFullPath(TPath.Combine(ExtractFilePath(ParamStr(0)),
    '..\..\..\..\..\..\Shared Code\Business Logic\DataGrid Import'));
  if not TDirectory.Exists(FSampleFolder) then
    FSampleFolder := TPath.GetFullPath(TPath.Combine(ExtractFilePath(ParamStr(0)),
      '..\..\..\..\Shared Code\Business Logic\DataGrid Import'));
  FillSample;
end;

procedure TForm1.FillSample;
var
  I: Integer;
begin
  { a small grid of orders to start from }
  Grid.BeginUpdate;
  Grid.Clear;
  Grid.ColumnCount := 4;
  Grid.RowCount := 6;
  Grid.FixedRowCount := 1;
  Grid.Cells[0, 0] := 'Order';
  Grid.Cells[1, 0] := 'Customer';
  Grid.Cells[2, 0] := 'Date';
  Grid.Cells[3, 0] := 'Total';
  for I := 1 to 5 do
  begin
    Grid.Cells[0, I] := 'ORD-' + IntToStr(1000 + I);
    Grid.Cells[1, I] := 'Customer ' + IntToStr(I);
    Grid.Cells[2, I] := DateToStr(EncodeDate(2026, 11, I));
    Grid.Cells[3, I] := FormatFloat('0.00', 120 * I + 0.5);
  end;
  Grid.EndUpdate;
  { the columns as wide as their text }
  Grid.AutoSizeColumns;
  ResultText.Text := 'The sample grid. Import a file to replace it or to add rows.';
end;

procedure TForm1.RunImport(const AFileName: string);
var
  f: TTMSFNCDataGridImportFormat;
begin
  ImportDialog.FileName := AFileName;
  for f := Low(TTMSFNCDataGridImportFormat) to High(TTMSFNCDataGridImportFormat) do
    if FFormatRadios[f].Checked then
      ImportDialog.Format := f;
  ImportDialog.ReplaceData := ReplaceCheck.Checked;
  ImportDialog.HeaderRow := HeaderCheck.Checked;
  ImportDialog.AllowColumnTypes := TypesCheck.Checked;
  if ImportDialog.Execute then
  begin
    Grid.AutoSizeColumns;
    ResultText.Text := '<b>' + IntToStr(ImportDialog.ImportedRows) + ' rows</b> imported from ' +
      ExtractFileName(ImportDialog.FileName);
    ShowLastAction('Imported ' + ExtractFileName(ImportDialog.FileName));
  end
  else if ImportDialog.LastError <> '' then
    ResultText.Text := 'Import failed: ' + ImportDialog.LastError
  else
    ResultText.Text := 'Import cancelled';
end;

procedure TForm1.ImportClick(Sender: TObject);
begin
  { an empty file name: the dialog asks for the file }
  RunImport('');
end;

procedure TForm1.ImportSampleClick(Sender: TObject);
const
  Files: array[0..3] of string = ('products.csv', 'customers.json', 'employees.xml', 'sales.txt');
begin
  RunImport(TPath.Combine(FSampleFolder, Files[TTMSFNCButton(Sender).Tag]));
end;

procedure TForm1.ResetClick(Sender: TObject);
begin
  FillSample;
  ShowLastAction('Back to the sample grid');
end;

end.
