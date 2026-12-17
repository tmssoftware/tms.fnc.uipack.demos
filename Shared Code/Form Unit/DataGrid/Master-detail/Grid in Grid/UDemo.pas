unit UDemo;

{ TMS FNC UI Pack - DataGrid Grid in Grid

  Ten rows that each expand into a node of five rows: a complete grid inside one merged cell, HTML text with images
  from a bitmap container, check boxes with a summary row that counts the checked ones, and an HTML editor column.
  Expand or collapse a row with its node icon or its button, or all rows at once; export the grid to PDF. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCBitmapContainer, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCBitmapContainer, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData,
  FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridPDFIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCBitmapContainer,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridPDFIO,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RowsCaption: TTMSFNCHTMLText;
    RowsNote: TTMSFNCHTMLText;
    ExpandButton: TTMSFNCButton;
    CollapseButton: TTMSFNCButton;
    PdfCaption: TTMSFNCHTMLText;
    OpenPdfCheck: TTMSFNCCheckBox;
    PdfButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    BitmapContainer: TTMSFNCBitmapContainer;
    PDFIO: TTMSFNCDataGridPDFIO;
    procedure FormCreate(Sender: TObject);
    procedure ExpandButtonClick(Sender: TObject);
    procedure CollapseButtonClick(Sender: TObject);
    procedure PdfButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure RowButtonClick(Sender: TObject);
    procedure GridGetCellProperties(Sender: TObject; ACell: TTMSFNCDataGridCell);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
    procedure GridCellCheckBoxChange(Sender: TObject; AColumn, ARow: Integer);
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

procedure TForm1.FormCreate(Sender: TObject);
var
  I, K: Integer;
  g: TTMSFNCDataGridRenderer;
  b: TTMSFNCButton;
  idx, m, nr: Integer;
begin
  Grid.BeginUpdate;
  Grid.RowCount := 1;
  Grid.Columns[0].Header := '';
  Grid.Columns[1].Header := 'Grid';
  Grid.Columns[2].Header := '<b>HTML</b> <i>Formatted</i> Text';
  Grid.Columns[3].Header := 'Checkboxes';
  Grid.Columns[4].Header := 'More <b>HTML</b>';
  Grid.MergeCells(4, 0, 2, 1);
  Grid.AddCheckBox(3, 0);

  for I := 0 to 9 do
  begin
    Grid.AddRow;
    idx := Grid.RowCount - 1;
    nr := idx;
    Grid.Cells[0, idx] := (I + 1).ToString;
    Grid.Cells[1, idx] := 'Click on the node icon or button to expand/collapse this row';
    b := TTMSFNCButton.Create(Self);
    b.OnClick := RowButtonClick;
    b.Tag := idx;
    Grid.Controls[1, idx] := b;

    Grid.AddRow;
    idx := Grid.RowCount - 1;
    g := Grid.AddGrid(1, idx);
    g.LoadSampleData;
    g.Options.Column.Stretching.Enabled := True;
    Grid.RowHeights[idx] := 150;
    Grid.Cells[2, idx] := 'The grid is capable of <font color="gcDarkOrange">expanding</font> and <font color="gcYellowGreen">collapsing</font> <u>multiple</u> rows, but did '+
      'you know that the grid is also capable of filtering ' + '<IMG src="filter.svg" height="24"/> and sorting <IMG src="sort.svg" height="24"/>';

    m := idx;

    Grid.RowCount := Grid.RowCount + 4;

    for K := m to m + 4 do
    begin
      Grid.AddCheckBox(3, K);
      Grid.ControlPositions[3, K] := gcpCenterCenter;
      Grid.Booleans[3, K] := RandomRange(-1, 1) = 0;
    end;

    Grid.AddRow;

    Grid.Cells[4, idx + 1] := 'Did you know that the grid is also capable of <font color="gcred">adding</font> and <font color="gcred">updating</font> calculations across multiple '+
      '<font color="gcYellowGreen">columns</font> and <font color="gcYellowGreen">rows</font>';

    idx := Grid.RowCount - 1;
    Grid.RowTypes[idx] := grtSummary;

    Grid.ColumnCalculations[3, 'Total Checked' + IntToStr(idx)] := [CreateNormalColumnCalculation(gcmCustom,
    procedure(AColumn: Integer; ALevel: Integer; var AOptions: TTMSFNCDataGridDataColumnCalculationOptions)
    begin
      AOptions.CalculationFormat := 'Total Checked: %.0f';
    end
    ,
    function(AColumn: Integer; ALevel: Integer; AFromRow: Integer; AToRow: Integer): Double
    var
      r: Integer;
    begin
      Result := 0;
      for r := AFromRow to AToRow do
      begin
        if Grid.Booleans[AColumn, r] then
        begin
          Result := Result + 1;
        end;
      end;

    end, idx - 5, idx - 1, idx
    )];

    Grid.MergeCells(1, m, 1, 5);
    Grid.MergeCells(4, m + 1, 2, 4);

    Grid.SetNodeRow(nr, 5, 0, True);
  end;

  Grid.ColumnWidths[2] := 200;
  Grid.Columns[2].AddSetting(gcsEditor);
  Grid.Columns[2].Editor := getHTMLEditor;
  Grid.AutoSizeColumn(0);

  Grid.EndUpdate;
  {$IFDEF WEBLIB}
  { a PDF on WEB needs its fonts in the font cache first: the PDF Export demo shows how }
  PdfCaption.Visible := False;
  OpenPdfCheck.Visible := False;
  PdfButton.Visible := False;
  {$ENDIF}
end;

procedure TForm1.ExpandButtonClick(Sender: TObject);
begin
  Grid.ExpandAllNodes;
  ShowLastAction('Every row expanded');
end;

procedure TForm1.CollapseButtonClick(Sender: TObject);
begin
  Grid.CollapseAllNodes;
  ShowLastAction('Every row collapsed');
end;

{ Export.pdf next to the application; the PDF reader opens it when the setting asks for it }
procedure TForm1.PdfButtonClick(Sender: TObject);
begin
  PDFIO.Options.OpenInPDFReader := OpenPdfCheck.Checked;
  PDFIO.Options.Header := 'Grid in Grid';
  PDFIO.Options.Footer := '';
  PDFIO.Save('Export.pdf');
  ShowLastAction('Exported to Export.pdf');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction(OpenPdfCheck.Text + ': ' + OnOff[OpenPdfCheck.Checked]);
end;

procedure TForm1.RowButtonClick(Sender: TObject);
var
  t: Integer;
begin
  t := (Sender as TTMSFNCButton).Tag;
  Grid.ToggleNode(t);
  ShowLastAction(Format('Row %d toggled', [t]));
end;

procedure TForm1.GridCellCheckBoxChange(Sender: TObject; AColumn,
  ARow: Integer);
begin
  Grid.UpdateCalculations;
end;

procedure TForm1.GridGetCellLayout(Sender: TObject;
  ACell: TTMSFNCDataGridCell);
begin
  if (ACell.Column in [2, 4]) and (ACell.Row >= Grid.FixedRowCount) then
  begin
    ACell.Layout.TextAlign := gtaLeading;
    ACell.Layout.VerticalTextAlign := gtaLeading;
    ACell.Layout.WordWrapping := True;
  end;

  if Grid.IsRowNode(ACell.Row) then
    ACell.Layout.Assign(Grid.CellAppearance.GroupLayout)
  else if Grid.IsRowSummary(ACell.Row) then
    ACell.Layout.Assign(Grid.CellAppearance.SummaryLayout);
end;

procedure TForm1.GridGetCellProperties(Sender: TObject;
  ACell: TTMSFNCDataGridCell);
var
  c: TControl;
  t: Integer;
begin
  c := ACell.Control;
  if Assigned(c) then
  begin
    t := c.Tag;
    if c is TTMSFNCButton then
    begin
      case Grid.RowNodeState[t] of
        grnsCollapsed: (c as TTMSFNCButton).Text := 'Expand';
        grnsExpanded: (c as TTMSFNCButton).Text := 'Collapse';
      end;
    end;
  end;
end;

end.
