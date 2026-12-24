unit UDemo;

{ TMS FNC UI Pack - DataGrid Visual Grouping

  Titanic passengers grouped on three columns with a group bar above the grid: drag a column header onto the bar
  to group on it, or drag a group off it; the bar has its own Collapse, Expand and Ungroup buttons. Counts and fare
  averages per group and level, totals in two fixed bottom rows; the grid exports to PDF. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCBitmapContainer, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCBitmapContainer, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData,
  FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCBitmapContainer,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridPDFIO, WEBLib.TMSFNCPDFLib,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    GroupsCaption: TTMSFNCHTMLText;
    GroupsNote: TTMSFNCHTMLText;
    ExpandButton: TTMSFNCButton;
    CollapseButton: TTMSFNCButton;
    GridCaption: TTMSFNCHTMLText;
    SortCheck: TTMSFNCCheckBox;
    FilterCheck: TTMSFNCCheckBox;
    PdfCaption: TTMSFNCHTMLText;
    OpenPdfCheck: TTMSFNCCheckBox;
    PdfButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    BitmapContainer: TTMSFNCBitmapContainer;
    PDFIO: TTMSFNCDataGridPDFIO;
    procedure FormCreate(Sender: TObject);
    procedure ExpandButtonClick(Sender: TObject);
    procedure CollapseButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PdfButtonClick(Sender: TObject);
    procedure GridGetCustomGroup(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; AData: TTMSFNCDataGridCellValue;
      ALevel: Integer; var AGroup: string);
    procedure GridCanEditCell(Sender: TObject; AColumn, ARow: Integer; var ACanEdit: Boolean);
    procedure GridAfterCloseInplaceEditor(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; ACancel: Boolean;
      AValue: TTMSFNCDataGridCellValue);
    procedure GridGetCellFormatting(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; AData: TTMSFNCDataGridCellValue;
      var AFormatting: TTMSFNCDataGridDataFormatting; var AConvertSettings: TFormatSettings; var ACanFormat: Boolean);
    procedure GridAfterApplyFilter(Sender: TObject; AColumn: Integer; ACondition: string);
  private
    procedure BarCollapseClick(Sender: TObject);
    procedure BarExpandClick(Sender: TObject);
    procedure BarUngroupClick(Sender: TObject);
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
  OnOff: array[Boolean] of string = ('off', 'on');
  {$IFDEF WEBLIB}
  { a PDF made in the browser embeds its fonts: they are loaded into the font cache first }
  WebFontsURL = 'https://download.tmssoftware.com/tmsweb/pdf/fonts/';
  WebFonts: array[0..3] of string = ('Roboto-Regular.ttf', 'Roboto-Bold.ttf', 'Roboto-BoldItalic.ttf', 'Roboto-Italic.ttf');
  {$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
var
  {$IFDEF WEBLIB}
  I: Integer;
  {$ENDIF}
  btn: TTMSFNCDataGridButton;
begin
  {$IFDEF WEBLIB}
  PdfButton.Enabled := False;
  Application.OnFontCacheReady := FontCacheReady;
  for I := Low(WebFonts) to High(WebFonts) do
    AddFontToCache(WebFontsURL + WebFonts[I]);
  {$ENDIF}

  Grid.BeginUpdate;
  {$IFDEF WEBLIB}
  Grid.GlobalFont.Name := 'Roboto';
  Grid.GlobalFont.Size := 10;
  Grid.LoadFromCSVData('train.csv', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('train.csv');
  {$ENDIF}

  Grid.RowCount := Grid.RowCount + 2;
  Grid.FixedBottomRowCount := 2;

  Grid.Group(CreateGroupInfo([4, 5, 7], [11]));
  Grid.Comments[5, 6] := '<b>Hello World!</b>';

  Grid.ColumnCalculations[3, 'Total Count'] := [CreateGroupColumnCalculation(gcmCount,
  procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
  begin
    case ALevel of
      0: AOptions.CalculationFormat := 'Count: %g';
      1: AOptions.CalculationFormat := 'Sub-Count: %g';
    end;
  end)];

  Grid.ColumnCalculations[9, 'Average Fare Price'] := [CreateGroupColumnCalculation(gcmAverage,
  procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
  begin
    if ALevel = 1 then
      AOptions.CalculationFormat := 'Sub-Average Fare Price: $%.2f'
    else
      AOptions.CalculationFormat := 'Average Fare Price: $%.2f';
  end
  )];

  Grid.ColumnCalculations[9, 'Sum'] :=
  [
  CreateNormalColumnCalculation(gcmSum,
  procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
  begin
    AOptions.CalculationFormat := 'Total Sum: $%.2f';
  end),

  CreateNormalColumnCalculation(gcmMax,
  procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
  begin
    AOptions.CalculationFormat := '<br>The Maximum: $%.2f';
  end)
  ];

  Grid.ColumnCalculations[3, 'Count'] :=
  [
  CreateNormalColumnCalculation(gcmCount,
  procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
  begin
    AOptions.CalculationFormat := 'Total Count: %g';
  end)
  ];

  Grid.AutoSizeColumns;
  Grid.ColumnWidths[0] := 20;
  Grid.RowHeights[Grid.RowCount - Grid.FixedBottomRowCount] := 40;

  btn := Grid.Header.Bar.Buttons.Add;
  btn.OnClick := BarCollapseClick;
  btn.Width := 100;
  btn.Text := 'Collapse';

  btn := Grid.Header.Bar.Buttons.Add;
  btn.OnClick := BarExpandClick;
  btn.Width := 100;
  btn.Text := 'Expand';

  btn := Grid.Header.Bar.Buttons.Add;
  btn.OnClick := BarUngroupClick;
  btn.Width := 100;
  btn.Text := 'Ungroup';

  Grid.EndUpdate;
end;

{$IFDEF WEBLIB}
procedure TForm1.FontCacheReady(Sender: TObject);
begin
  PdfButton.Enabled := True;
end;
{$ENDIF}

procedure TForm1.ExpandButtonClick(Sender: TObject);
begin
  Grid.ExpandAllNodes;
  ShowLastAction('Every group expanded');
end;

procedure TForm1.CollapseButtonClick(Sender: TObject);
begin
  Grid.CollapseAllNodes;
  ShowLastAction('Every group collapsed');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Sorting.Enabled := SortCheck.Checked;
  Grid.Options.Filtering.Enabled := FilterCheck.Checked;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

{ Export.pdf next to the application (WEB: a download); the PDF reader opens it when the setting asks for it }
procedure TForm1.PdfButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  PDFIO.Options.DefaultFont.Name := 'Roboto';
  PDFIO.Options.HeaderFont.Name := 'Roboto';
  PDFIO.Options.FooterFont.Name := 'Roboto';
  PDFIO.Options.PageNumberFont.Name := 'Roboto';
  PDFIO.Options.FontFallBackList.Insert(0, 'Roboto');
  {$ENDIF}
  PDFIO.Options.Header := 'Train Data';
  PDFIO.Options.Footer := '';
  PDFIO.Options.OpenInPDFReader := OpenPdfCheck.Checked;
  PDFIO.Save('Export.pdf');
  ShowLastAction('Exported to Export.pdf');
end;

{ the buttons of the group bar }
procedure TForm1.BarCollapseClick(Sender: TObject);
begin
  Grid.CollapseAllNodes;
  ShowLastAction('Group bar: every group collapsed');
end;

procedure TForm1.BarExpandClick(Sender: TObject);
begin
  Grid.ExpandAllNodes;
  ShowLastAction('Group bar: every group expanded');
end;

procedure TForm1.BarUngroupClick(Sender: TObject);
begin
  Grid.Ungroup;
  ShowLastAction('Group bar: ungrouped');
end;

procedure TForm1.GridAfterApplyFilter(Sender: TObject;
  AColumn: Integer; ACondition: string);
begin
  Grid.UpdateCalculations;
end;

procedure TForm1.GridAfterCloseInplaceEditor(Sender: TObject;
  ACell: TTMSFNCDataGridCellCoord; ACancel: Boolean;
  AValue: TTMSFNCDataGridCellValue);
begin
  Grid.UpdateCalculations;
end;

procedure TForm1.GridCanEditCell(Sender: TObject; AColumn,
  ARow: Integer; var ACanEdit: Boolean);
begin
  ACanEdit := Grid.RowTypes[ARow] = grtDefault;
end;

procedure TForm1.GridGetCellFormatting(Sender: TObject;
  ACell: TTMSFNCDataGridCellCoord; AData: TTMSFNCDataGridCellValue;
  var AFormatting: TTMSFNCDataGridDataFormatting;
  var AConvertSettings: TFormatSettings; var ACanFormat: Boolean);
begin
  if (ACell.Column = 9) and (Grid.RowTypes[ACell.Row] = grtDefault) and (ACell.Row > Grid.FixedRowCount - 1) then
  begin
    AFormatting.&Type := gdftNumber;
    AConvertSettings.DecimalSeparator := '.';
    AFormatting.Format := '$%.2f';
  end;
end;

procedure TForm1.GridGetCustomGroup(Sender: TObject;
  ACell: TTMSFNCDataGridCellCoord; AData: TTMSFNCDataGridCellValue;
  ALevel: Integer; var AGroup: string);
var
  f, i: Integer;
begin
  if ACell.Column = 4 then
    AGroup := '<img src="graph.svg" height="95%"/> ' + AGroup
  else if ACell.Column = 11 then
    AGroup := '<img src="goal.svg" height="95%"/> ' + AGroup
  else if ACell.Column = 5 then
  begin
    f := Grid.ValueToInteger(AData);

    i := f div 10;

    AGroup := Format('%s - %s', [IntToStr(i * 10), IntToStr((i + 1) * 10)]);

    AGroup := 'Age Group: ' + AGroup;
  end;
end;

end.
