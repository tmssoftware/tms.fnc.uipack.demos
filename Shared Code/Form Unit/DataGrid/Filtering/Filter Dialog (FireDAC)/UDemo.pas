unit UDemo;

{ TMS FNC UI Pack - DataGrid Filter Dialog (FireDAC)

  A data grid shows the Customers table of an SQLite database (fddemo.sdb next to the application) through FireDAC.
  The filter dialog builds a dataset filter from conditions; it opens with the filter text of the settings and filters
  the table when it is closed with OK. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, FireDAC.VCLUI.Wait,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCCustomDialog, VCL.TMSFNCFilterDialog, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FireDAC.FMXUI.Wait,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCCustomDialog, FMX.TMSFNCFilterDialog, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.Phys.SQLiteWrapper.Stat, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ActiveCheck: TTMSFNCCheckBox;
    FilterCaption: TTMSFNCHTMLText;
    FilterTextLabel: TTMSFNCHTMLText;
    FilterTextEdit: TTMSFNCEdit;
    FilterButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    FilterNote: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    Adapter: TTMSFNCDataGridDatabaseAdapter;
    FilterDialog: TTMSFNCDataSetFilterDialog;
    CustomersSource: TDataSource;
    Connection: TFDConnection;
    Customers: TFDTable;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure FilterButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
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
  Customers.Active := ActiveCheck.Checked;
  FilterTextEdit.Text := '([ContactName] LIKE ' + QuotedStr('Mar%') + ' AND [ContactTitle] = ' + QuotedStr('Owner') +
    ') OR ([PostalCode] LIKE ' + QuotedStr('1____') + ' AND [Region] is NULL)';
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Customers.Active := ActiveCheck.Checked;
  if Customers.Active then
    ShowLastAction(Format('Customers table open: %d records', [Customers.RecordCount]))
  else
    ShowLastAction('Customers table closed');
end;

procedure TForm1.FilterButtonClick(Sender: TObject);
begin
  FilterDialog.FilterText := FilterTextEdit.Text;
  FilterDialog.Execute;
  FilterTextEdit.Text := FilterDialog.FilterText;
  ShowLastAction(Format('Filter applied: %d customers', [Customers.RecordCount]));
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Customers.Filtered := False;
  ShowLastAction(Format('All customers: %d', [Customers.RecordCount]));
end;

end.
