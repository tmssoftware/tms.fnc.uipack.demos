unit UDemo;

{ TMS FNC UI Pack - Grid

  The classic TTMSFNCGrid under a theme: the Modern look, sorting on a header click, a filter drop-down in the
  header row, in-place editing with the tool bar pop-up above the active cell, the database adapter that binds
  the grid to a dataset, and the PDF and print components. The PDF and the print-out of a dark theme come out
  light unless "Export as on screen" is set. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Winapi.Windows, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCLooks, VCL.TMSFNCGridOptions, VCL.TMSFNCGridData,
  VCL.TMSFNCCustomGrid, VCL.TMSFNCGridDatabaseAdapter, VCL.TMSFNCGridPDFIO, VCL.TMSFNCGridPrintIO,
  VCL.TMSFNCGridToolBarPopup, VCL.TMSFNCDataTools,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCLooks, FMX.TMSFNCGridOptions, FMX.TMSFNCGridData,
  FMX.TMSFNCCustomGrid, FMX.TMSFNCGridDatabaseAdapter, FMX.TMSFNCGridPDFIO, FMX.TMSFNCGridPrintIO,
  FMX.TMSFNCGridToolBarPopup, FMX.TMSFNCDataTools,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCLooks, WEBLib.TMSFNCGridOptions, WEBLib.TMSFNCGridData,
  WEBLib.TMSFNCCustomGrid, WEBLib.TMSFNCGridDatabaseAdapter, WEBLib.TMSFNCGridPDFIO, WEBLib.TMSFNCGridPrintIO,
  WEBLib.TMSFNCDataTools,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    LookCaption: TTMSFNCHTMLText;
    ClassicRadio: TTMSFNCRadioButton;
    ModernRadio: TTMSFNCRadioButton;
    InteractionCaption: TTMSFNCHTMLText;
    SortCheck: TTMSFNCCheckBox;
    FilterCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    DataCaption: TTMSFNCHTMLText;
    BoundCheck: TTMSFNCCheckBox;
    BoundText: TTMSFNCHTMLText;
    ExportCaption: TTMSFNCHTMLText;
    OnScreenCheck: TTMSFNCCheckBox;
    PDFButton: TTMSFNCButton;
    PrintButton: TTMSFNCButton;
    ResultText: TTMSFNCHTMLText;
    Grid: TTMSFNCGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PDFClick(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure CellChanged(Sender: TObject; ACol, ARow: Integer; CellEditor: TTMSFNCGridEditor);
  private
    FOrders: TDemoDataSet;
    FSource: TDataSource;
    FAdapter: TTMSFNCGridDatabaseAdapter;
    FPDF: TTMSFNCGridPDFIO;
    FPrint: TTMSFNCGridPrintIO;
    FBusy: Boolean;
    {$IFNDEF WEBLIB}
    FPopup: TTMSFNCGridToolBarPopup;
    {$ENDIF}
    procedure CreateData;
    procedure FillCells;
    procedure SizeColumns;
    procedure ApplySettings;
    function Px(AValue: Integer): Integer;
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

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.Px(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  { the database adapter: created once, switched on and off by the check box }
  FAdapter := TTMSFNCGridDatabaseAdapter.Create(Self);
  FAdapter.Grid := Grid;
  FAdapter.DataSource := FSource;

  { the export components take the grid as their source }
  FPDF := TTMSFNCGridPDFIO.Create(Self);
  FPDF.Grid := Grid;
  FPDF.Options.Header := 'Orders';
  FPrint := TTMSFNCGridPrintIO.Create(Self);
  FPrint.Grid := Grid;
  FPrint.Options.Header := 'Orders';

  {$IFNDEF WEBLIB}
  { the format pop-up appears above the active cell while editing }
  FPopup := TTMSFNCGridToolBarPopup.Create(Self);
  FPopup.Grid := Grid;
  {$ENDIF}
  FillCells;
  ApplySettings;
end;

procedure TForm1.CreateData;
var
  orders: TArray<TTMSFNCSampleOrder>;
  I: Integer;
begin
  { the sample orders in an in-memory dataset for the adapter }
  FOrders := NewDemoDataSet(Self);
  FOrders.FieldDefs.Add('Number', ftString, 10);
  FOrders.FieldDefs.Add('Date', ftDate);
  FOrders.FieldDefs.Add('Customer', ftString, 40);
  FOrders.FieldDefs.Add('Total', ftFloat);
  FOrders.FieldDefs.Add('Status', ftString, 20);
  FOrders.FieldDefs.Add('Progress', ftInteger);
  OpenDemoDataSet(FOrders);
  orders := TTMSFNCSampleData.Orders;
  for I := 0 to High(orders) do
  begin
    FOrders.Append;
    FOrders.FieldByName('Number').AsString := orders[I].Number;
    FOrders.FieldByName('Date').AsDateTime := orders[I].Date;
    FOrders.FieldByName('Customer').AsString := orders[I].Customer;
    FOrders.FieldByName('Total').AsFloat := orders[I].Total;
    FOrders.FieldByName('Status').AsString := orders[I].Status;
    FOrders.FieldByName('Progress').AsInteger := orders[I].Progress;
    FOrders.Post;
  end;
  FOrders.First;
  FSource := NewDemoSource(Self, FOrders);
end;

procedure TForm1.FillCells;
var
  orders: TArray<TTMSFNCSampleOrder>;
  I: Integer;
begin
  orders := TTMSFNCSampleData.Orders;
  Grid.BeginUpdate;
  Grid.Clear;
  Grid.FixedRows := 1;
  Grid.FixedColumns := 1;
  Grid.ColumnCount := 6;
  Grid.RowCount := Length(orders) + 1;
  Grid.Cells[0, 0] := 'Order';
  Grid.Cells[1, 0] := 'Date';
  Grid.Cells[2, 0] := 'Customer';
  Grid.Cells[3, 0] := 'Total';
  Grid.Cells[4, 0] := 'Status';
  Grid.Cells[5, 0] := 'Progress';
  for I := 0 to High(orders) do
  begin
    Grid.Cells[0, I + 1] := orders[I].Number;
    Grid.Cells[1, I + 1] := DateToStr(orders[I].Date);
    Grid.Cells[2, I + 1] := orders[I].Customer;
    Grid.Floats[3, I + 1] := orders[I].Total;
    Grid.Cells[4, I + 1] := orders[I].Status;
    Grid.Ints[5, I + 1] := orders[I].Progress;
  end;
  SizeColumns;
  Grid.EndUpdate;
end;

procedure TForm1.SizeColumns;
begin
  { order, date, customer (stretched), total, status, progress: the same for the cells filled in code and for the
    fields of the adapter. VCL: widths in pixels of the form (the grid scales them only when the DPI changes later) }
  if Grid.ColumnCount < 6 then
    Exit;
  Grid.ColumnWidths[0] := Px(90);
  Grid.ColumnWidths[1] := Px(110);
  Grid.ColumnWidths[2] := Px(220);
  Grid.ColumnWidths[3] := Px(100);
  Grid.ColumnWidths[4] := Px(110);
  Grid.ColumnWidths[5] := Px(90);
end;

procedure TForm1.ApplySettings;
begin
  Grid.BeginUpdate;
  if ModernRadio.Checked then
    Grid.Look := lkModern
  else
    Grid.Look := lkClassic;
  if SortCheck.Checked then
    Grid.Options.Sorting.Mode := gsmNormal
  else
    Grid.Options.Sorting.Mode := gsmNone;
  Grid.Options.Filtering.DropDown := FilterCheck.Checked;
  Grid.Options.Editing.Enabled := EditCheck.Checked;
  if BoundCheck.Checked <> FAdapter.Active then
  begin
    { the fields take every column: the fixed column of the cells filled in code kept its order numbers next to
      the Number field (two order columns) }
    if BoundCheck.Checked then
    begin
      Grid.Clear;
      Grid.FixedColumns := 0;
    end;
    FAdapter.Active := BoundCheck.Checked;
    if FAdapter.Active then
      SizeColumns
    else
      FillCells;
  end;
  Grid.EndUpdate;
  FPDF.Options.ExportAsOnScreen := OnScreenCheck.Checked;
  FPrint.Options.ExportAsOnScreen := OnScreenCheck.Checked;
  if BoundCheck.Checked then
    ResultText.Text := 'Bound: ' + IntToStr(FOrders.RecordCount) + ' records through the adapter.'
  else
    ResultText.Text := 'Unbound: ' + IntToStr(Grid.RowCount - 1) + ' rows filled in code.';
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if not Assigned(FAdapter) then
    Exit;
  ApplySettings;
  ShowLastAction(ResultText.Text);
end;

procedure TForm1.PDFClick(Sender: TObject);
var
  f: string;
begin
  {$IFDEF WEBLIB}
  f := 'orders.pdf';
  {$ELSE}
  f := TTMSFNCUtils.GetDocumentsPath + PathDelim + 'TMS FNC Grid.pdf';
  {$ENDIF}
  { a second click while the file is written, or a PDF still open in a viewer, is not an error for the user }
  if FBusy then
    Exit;
  FBusy := True;
  try
    try
      FPDF.Save(f);
      ResultText.Text := 'Saved <b>' + f + '</b>.';
      ShowLastAction('Saved the PDF');
    except
      on E: Exception do
        ResultText.Text := 'Could not save <b>' + f + '</b>: ' + E.Message;
    end;
  finally
    FBusy := False;
  end;
end;

procedure TForm1.PrintClick(Sender: TObject);
begin
  if FBusy then
    Exit;
  FBusy := True;
  try
    FPrint.Print;
    ResultText.Text := 'Sent to the printer.';
    ShowLastAction('Printed');
  finally
    FBusy := False;
  end;
end;

procedure TForm1.CellChanged(Sender: TObject; ACol, ARow: Integer; CellEditor: TTMSFNCGridEditor);
begin
  ResultText.Text := 'Cell ' + IntToStr(ACol) + ',' + IntToStr(ARow) + ' is now <b>' + Grid.Cells[ACol, ARow] + '</b>.';
  ShowLastAction('Edited cell ' + IntToStr(ACol) + ',' + IntToStr(ARow));
end;

end.
