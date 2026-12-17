unit UDemo;

{ TMS FNC UI Pack - DataGrid Renderer Source

  One grid, three data layers: its own built-in layer and two TTMSFNCDataGridRendererSource components on the form,
  each with its own renderer, data and colours (Sales by Region in blue, Product Inventory in green). One assignment
  of RendererSource swaps the whole layer; nil brings back the grid's own. A row added through the grid goes to the
  layer on show and stays with it when you switch away and back. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText,
  VCL.TMSFNCRadioButton, VCL.TMSFNCButton, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText,
  FMX.TMSFNCRadioButton, FMX.TMSFNCButton, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGridCore,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LayerCaption: TTMSFNCHTMLText;
    OwnRadio: TTMSFNCRadioButton;
    SalesRadio: TTMSFNCRadioButton;
    InventoryRadio: TTMSFNCRadioButton;
    LayerText: TTMSFNCHTMLText;
    EditCaption: TTMSFNCHTMLText;
    EditNote: TTMSFNCHTMLText;
    AddRowButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    SalesLayer: TTMSFNCDataGridRendererSource;
    InventoryLayer: TTMSFNCDataGridRendererSource;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure AddRowButtonClick(Sender: TObject);
  private
    procedure BuildSalesLayer;
    procedure BuildInventoryLayer;
    procedure SeedGridOwnData;
    procedure ShowLayer;
  end;

var
  Form1: TForm1;

implementation

{ demo-colors: SalesLayer.Renderer, InventoryLayer.Renderer - each layer's own colours are the subject of this demo }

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
  SeedGridOwnData;
  BuildSalesLayer;
  BuildInventoryLayer;
  ShowLayer;
end;

{ the layers are freed with the form: the grid lets go of them first }
procedure TForm1.FormDestroy(Sender: TObject);
begin
  Grid.RendererSource := nil;
end;

procedure TForm1.BuildSalesLayer;
var
  r: TTMSFNCDataGridRenderer;
const
  CRegions: array[0..4] of string = (
    'North America', 'Europe', 'Asia Pacific', 'Latin America', 'Middle East');
  CSales: array[0..4, 0..3] of Integer = (
    (412, 458, 501, 530),
    (388, 401, 444, 470),
    (295, 360, 410, 502),
    (120, 134, 150, 168),
    ( 88,  95, 110, 121));
var
  i, q, total: Integer;
begin
  // Configure the layer's own renderer: a blue theme and its own sales data.
  r := SalesLayer.Renderer;
  r.BeginUpdate;
  try
    r.CellAppearance.FixedLayout.Fill.Color := gcSteelblue;
    r.CellAppearance.FixedLayout.Font.Color := gcWhite;
    r.CellAppearance.NormalLayout.Fill.Color := gcAliceblue;
    r.CellAppearance.SelectedLayout.Fill.Color := gcLightsteelblue;
    r.Options.Column.Stretching.Enabled := True;

    r.FixedRowCount := 1;
    r.ColumnCount := 6;
    r.RowCount := Length(CRegions) + 1;

    r.Cells[0, 0] := 'Region';
    r.Cells[1, 0] := 'Q1';
    r.Cells[2, 0] := 'Q2';
    r.Cells[3, 0] := 'Q3';
    r.Cells[4, 0] := 'Q4';
    r.Cells[5, 0] := 'Total';

    for i := 0 to High(CRegions) do
    begin
      r.Cells[0, i + 1] := CRegions[i];
      total := 0;
      for q := 0 to 3 do
      begin
        r.Cells[q + 1, i + 1] := CSales[i, q].ToString;
        Inc(total, CSales[i, q]);
      end;
      r.Cells[5, i + 1] := total.ToString;
    end;
  finally
    r.EndUpdate;
  end;
end;

procedure TForm1.BuildInventoryLayer;
var
  r: TTMSFNCDataGridRenderer;
const
  CProducts: array[0..5] of string = (
    'Wireless Mouse', 'Mechanical Keyboard', 'USB-C Hub', '27" Monitor',
    'Laptop Stand', 'Webcam 1080p');
  CSku: array[0..5] of string = (
    'WM-100', 'KB-220', 'HUB-09', 'MON-27', 'LS-014', 'CAM-08');
  CStock: array[0..5] of Integer = (340, 75, 12, 58, 0, 210);
  CReorder: array[0..5] of Integer = (100, 80, 40, 30, 25, 120);
var
  i: Integer;
  status: string;
begin
  // Configure the layer's own renderer: a green theme and its own inventory data.
  r := InventoryLayer.Renderer;
  r.BeginUpdate;
  try
    r.CellAppearance.FixedLayout.Fill.Color := gcSeagreen;
    r.CellAppearance.FixedLayout.Font.Color := gcWhite;
    r.CellAppearance.NormalLayout.Fill.Color := gcHoneydew;
    r.CellAppearance.SelectedLayout.Fill.Color := gcDarkseagreen;
    r.Options.Column.Stretching.Enabled := True;

    r.FixedRowCount := 1;
    r.ColumnCount := 5;
    r.RowCount := Length(CProducts) + 1;

    r.Cells[0, 0] := 'Product';
    r.Cells[1, 0] := 'SKU';
    r.Cells[2, 0] := 'In Stock';
    r.Cells[3, 0] := 'Reorder Level';
    r.Cells[4, 0] := 'Status';

    for i := 0 to High(CProducts) do
    begin
      r.Cells[0, i + 1] := CProducts[i];
      r.Cells[1, i + 1] := CSku[i];
      r.Cells[2, i + 1] := CStock[i].ToString;
      r.Cells[3, i + 1] := CReorder[i].ToString;
      if CStock[i] = 0 then
        status := 'Out of stock'
      else if CStock[i] < CReorder[i] then
        status := 'Reorder'
      else
        status := 'OK';
      r.Cells[4, i + 1] := status;
    end;
  finally
    r.EndUpdate;
  end;
end;

procedure TForm1.SeedGridOwnData;
begin
  // Data that belongs to the grid's own built-in renderer. It stays intact while
  // an external layer is shown and reappears when RendererSource is set to nil.
  Grid.BeginUpdate;
  try
    Grid.Cells[0, 0] := 'Topic';
    Grid.Cells[1, 0] := 'Description';
    Grid.Cells[0, 1] := 'This grid';
    Grid.Cells[1, 1] := 'Shows its own built-in layer (RendererSource = nil).';
    Grid.Cells[0, 2] := 'Sales by Region';
    Grid.Cells[1, 2] := 'A separate renderer layer with its own blue theme and data.';
    Grid.Cells[0, 3] := 'Product Inventory';
    Grid.Cells[1, 3] := 'Another renderer layer with its own green theme and data.';
  finally
    Grid.EndUpdate;
  end;
end;

procedure TForm1.AddRowButtonClick(Sender: TObject);
var
  newRow: Integer;
begin
  // The grid facade always targets the ACTIVE layer, whichever it is. Adding a
  // row here edits the layer that is currently displayed; that change is kept
  // by that layer even after you switch to another one and back.
  Grid.BeginUpdate;
  try
    newRow := Grid.RowCount;
    Grid.RowCount := newRow + 1;
    Grid.Cells[0, newRow] := Format('Added row %d', [newRow]);
  finally
    Grid.EndUpdate;
  end;
  ShowLastAction(Format('Row %d added to the layer on show', [newRow]));
  ShowLayer;
end;

{ the layer of the radio button that is checked; the line under them says what the grid shows }
procedure TForm1.ShowLayer;
begin
  if SalesRadio.Checked then
    Grid.RendererSource := SalesLayer
  else if InventoryRadio.Checked then
    Grid.RendererSource := InventoryLayer
  else
    Grid.RendererSource := nil;
  LayerText.Text := Format('%d columns x %d rows', [Grid.ColumnCount, Grid.RowCount]);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  { a radio button that is switched off reports the change too: only the one switched on swaps the layer }
  if not (Sender as TTMSFNCRadioButton).Checked then
    Exit;
  ShowLayer;
  ShowLastAction('Layer on show: ' + (Sender as TTMSFNCRadioButton).Text);
end;

end.
