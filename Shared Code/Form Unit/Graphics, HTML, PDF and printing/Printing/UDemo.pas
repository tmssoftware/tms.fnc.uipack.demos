unit UDemo;

{ TMS FNC UI Pack - Printing

  A data grid with colours, alignments, font styles and a merged cell prints two ways: as a graphic with
  TTMSFNCGraphicsPrintIO (the grid as drawn, on one page) or as data with TTMSFNCDataGridPrintIO (all rows over as many
  pages as needed). Both print the page number in the header and a footer. Windows and macOS ask for the printer
  first; a browser shows its own print dialog. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.UITypes, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCPrintIO, VCL.TMSFNCDataGridPrintIO,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Dialogs,
  FMX.Printer, FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  FMX.TMSFNCPrintIO, FMX.TMSFNCDataGridPrintIO,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCPrintIO, WEBLib.TMSFNCDataGridPrintIO,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PrintCaption: TTMSFNCHTMLText;
    GraphicsPrintButton: TTMSFNCButton;
    GraphicsPrintNote: TTMSFNCHTMLText;
    GridPrintButton: TTMSFNCButton;
    GridPrintNote: TTMSFNCHTMLText;
    OptionsCaption: TTMSFNCHTMLText;
    AsOnScreenCheck: TTMSFNCCheckBox;
    OptionsNote: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    GraphicsPrint: TTMSFNCGraphicsPrintIO;
    GridPrint: TTMSFNCDataGridPrintIO;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GraphicsPrintButtonClick(Sender: TObject);
    procedure GridPrintButtonClick(Sender: TObject);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
  private
    function PrinterChosen: Boolean;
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

{ demo-colors: the cell colours of Grid (FormCreate, GridGetCellLayout) are the subject of the printout }

procedure TForm1.FormCreate(Sender: TObject);
begin
  Grid.RandomFill;
  Grid.AutoNumberColumn(0);
  Grid.Colors[2, 2] := gcRed;
  Grid.Colors[3, 3] := gcLime;
  Grid.Colors[4, 4] := gcYellow;
  Grid.TextAligns[2, 3] := gtaCenter;
  Grid.TextAligns[3, 4] := gtaTrailing;
  Grid.FontStyles[1, 1] := [TFontStyle.fsBold];
  Grid.FontStyles[1, 2] := [TFontStyle.fsItalic];
  Grid.MergeCells(1, 4, 2, 2);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  GraphicsPrint.Options.ExportAsOnScreen := AsOnScreenCheck.Checked;
  GridPrint.Options.ExportAsOnScreen := AsOnScreenCheck.Checked;
end;

{ Windows and macOS: the printer dialog (a dialog of the framework, so made here); a browser prints through its own
  dialog }
function TForm1.PrinterChosen: Boolean;
{$IFNDEF WEBLIB}
var
  d: TPrintDialog;
{$ENDIF}
begin
  {$IFDEF WEBLIB}
  Result := True;
  {$ELSE}
  d := TPrintDialog.Create(nil);
  try
    Result := d.Execute;
  finally
    d.Free;
  end;
  {$ENDIF}
end;

procedure TForm1.GraphicsPrintButtonClick(Sender: TObject);
var
  m: TRectF;
begin
  if not PrinterChosen then
    Exit;
  m := RectF(GraphicsPrint.Options.Margins.Left, GraphicsPrint.Options.Margins.Top,
    GraphicsPrint.Options.Margins.Left + Grid.Width, GraphicsPrint.Options.Margins.Top + Grid.Height);
  GraphicsPrint.Print(Grid, m);
  ShowLastAction('Printed as a graphic');
end;

procedure TForm1.GridPrintButtonClick(Sender: TObject);
begin
  if not PrinterChosen then
    Exit;
  GridPrint.Print;
  ShowLastAction('Printed the data grid');
end;

procedure TForm1.GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
begin
  if ACell.Column = 5 then
  begin
    ACell.Layout.Font.Color := gcRed;
    ACell.Layout.TextAlign := gtaTrailing;
  end;
end;

end.
