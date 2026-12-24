unit UDemo;

{ TMS FNC UI Pack - DataGrid FireDAC SQLite

  The Customers table of an SQLite database (fddemo.sdb next to the application) in a data grid through FireDAC and
  the database adapter, with the FNC data navigator above it. The settings choose where the adapter sorts and filters
  (automatic, in the dataset or in the grid) and whether the filter ignores case. Edits are validated per cell: a
  company name may not be empty and a phone number holds no letters; a refused post keeps the record in edit mode. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, FireDAC.VCLUI.Wait,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox,
  VCL.TMSFNCCustomControl, VCL.TMSFNCDataNavigator, VCL.TMSFNCDataTools, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FireDAC.FMXUI.Wait,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox,
  FMX.TMSFNCCustomControl, FMX.TMSFNCDataNavigator, FMX.TMSFNCDataTools, FMX.TMSFNCDataGridCell,
  FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  FMX.TMSFNCDataGridDatabaseAdapter,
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
    AdapterCaption: TTMSFNCHTMLText;
    SortCombo: TTMSFNCComboBox;
    FilterCombo: TTMSFNCComboBox;
    CaseCheck: TTMSFNCCheckBox;
    EditNote: TTMSFNCHTMLText;
    Navigator: TTMSFNCDataNavigator;
    Grid: TTMSFNCDataGrid;
    Adapter: TTMSFNCDataGridDatabaseAdapter;
    CustomersSource: TDataSource;
    Connection: TFDConnection;
    Customers: TFDTable;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure AdapterValidateCell(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; AField: TField;
      var AValue: TTMSFNCDataGridCellValue; var AError: string);
    procedure AdapterDataPostError(Sender: TObject; AItem: TObject; AError: Exception; var AMessage: string;
      var AAction: TTMSFNCDataPostErrorAction);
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
  Modes: array[0..2] of TTMSFNCDataGridDatabaseAdapterOperationMode = (aomAuto, aomDataSet, aomGrid);

procedure TForm1.FormCreate(Sender: TObject);
begin
  Connection.Connected := True;
  SettingChange(Self);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Customers.Active := ActiveCheck.Checked;
  Adapter.SortTarget := Modes[SortCombo.ItemIndex];
  Adapter.FilterTarget := Modes[FilterCombo.ItemIndex];
  if CaseCheck.Checked then
    Adapter.FilterOptions := [afoCaseInsensitive]
  else
    Adapter.FilterOptions := [];
  if Customers.Active then
    ShowLastAction(Format('Customers table open: %d records', [Customers.RecordCount]))
  else
    ShowLastAction('Customers table closed');
end;

procedure TForm1.AdapterValidateCell(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; AField: TField;
  var AValue: TTMSFNCDataGridCellValue; var AError: string);
var
  s: string;
  c: Char;
begin
  s := Trim(AValue.AsString);
  if SameText(AField.FieldName, 'CompanyName') and (s = '') then
    AError := 'A customer needs a company name.'
  else if SameText(AField.FieldName, 'Phone') then
    for c in s do
      if not CharInSet(c, ['0'..'9', ' ', '(', ')', '+', '-', '.']) then
      begin
        AError := 'A phone number holds digits, spaces and ( ) + - . only.';
        Break;
      end;
  if AError <> '' then
    ShowLastAction(AError)
  else
    ShowLastAction('Saved ' + AField.FieldName + ' of ' + Customers.FieldByName('CompanyName').AsString);
end;

procedure TForm1.AdapterDataPostError(Sender: TObject; AItem: TObject; AError: Exception; var AMessage: string;
  var AAction: TTMSFNCDataPostErrorAction);
begin
  ShowLastAction('The record was not saved: ' + AError.Message);
  AAction := dpeKeepEditing;
end;

end.
