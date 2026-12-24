unit UDemo;

{ TMS FNC UI Pack - DataGrid master-detail

  The customers of a SQLite database (FireDAC, fddemo.sdb) in a data grid through a database adapter; the adapter's
  DetailControl is a second grid that shows the orders of a customer under its row, from the Orders table that follows
  the customer through MasterSource. The settings close and open the tables and export the customers to PDF. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Rtti, Data.DB, Vcl.Controls, Vcl.Forms,
  Vcl.TMSFNCTypes, Vcl.TMSFNCGraphicsTypes, Vcl.TMSFNCHTMLText, Vcl.TMSFNCButton, Vcl.TMSFNCCustomComponent,
  Vcl.TMSFNCCustomControl, Vcl.TMSFNCDataGridCell, Vcl.TMSFNCDataGridData, Vcl.TMSFNCDataGridBase,
  Vcl.TMSFNCDataGridCore, Vcl.TMSFNCDataGridRenderer, Vcl.TMSFNCDataGrid, Vcl.TMSFNCDataGridDatabaseAdapter,
  Vcl.TMSFNCPDFIO, Vcl.TMSFNCDataGridPDFIO, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Rtti, Data.DB, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCustomComponent,
  FMX.TMSFNCCustomControl, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridBase,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridDatabaseAdapter,
  FMX.TMSFNCPDFIO, FMX.TMSFNCDataGridPDFIO, FireDAC.FMXUI.Wait,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ActiveButton: TTMSFNCButton;
    DataNote: TTMSFNCHTMLText;
    ExportCaption: TTMSFNCHTMLText;
    ExportButton: TTMSFNCButton;
    ExportNote: TTMSFNCHTMLText;
    CustomersGrid: TTMSFNCDataGrid;
    OrdersGrid: TTMSFNCDataGrid;
    CustomersAdapter: TTMSFNCDataGridDatabaseAdapter;
    OrdersAdapter: TTMSFNCDataGridDatabaseAdapter;
    PDFExport: TTMSFNCDataGridPDFIO;
    CustomersSource: TDataSource;
    Connection: TFDConnection;
    Customers: TFDTable;
    OrdersSource: TDataSource;
    Orders: TFDTable;
    procedure FormCreate(Sender: TObject);
    procedure ActiveButtonClick(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure CustomersAfterOpen(DataSet: TDataSet);
  private
    procedure ShowActive;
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
  Connection.Connected := True;
  Customers.Open;
  Orders.Open;
  ShowActive;
end;

procedure TForm1.ShowActive;
begin
  if Customers.Active then
    ActiveButton.Text := 'Close the tables'
  else
    ActiveButton.Text := 'Open the tables';
  ExportButton.Enabled := Customers.Active;
end;

procedure TForm1.ActiveButtonClick(Sender: TObject);
begin
  Customers.Active := not Customers.Active;
  Orders.Active := Customers.Active;
  ShowActive;
  if Customers.Active then
    ShowLastAction(Format('Tables opened: %d customers', [Customers.RecordCount]))
  else
    ShowLastAction('Tables closed');
end;

procedure TForm1.ExportButtonClick(Sender: TObject);
begin
  PDFExport.Options.Header := 'Customers';
  PDFExport.Options.Footer := '';
  PDFExport.Options.OpenInPDFReader := True;
  PDFExport.Save('Export.pdf');
  ShowLastAction('Exported to Export.pdf');
end;

procedure TForm1.CustomersAfterOpen(DataSet: TDataSet);
begin
  CustomersGrid.ColumnWidths[0] := 30;
  CustomersGrid.AutoSizeColumns;
end;

end.
