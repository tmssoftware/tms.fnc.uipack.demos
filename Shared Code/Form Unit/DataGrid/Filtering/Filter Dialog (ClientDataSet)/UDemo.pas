unit UDemo;

{ TMS FNC UI Pack - DataGrid Filter Dialog (ClientDataSet)

  A data grid shows the fish table of a client data set (the data is stored in the form) through the database adapter.
  The filter dialog builds a dataset filter from conditions; it opens with the filter text of the settings, shows two
  fields under a friendlier name and filters the table when it is closed with OK. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCCustomDialog, VCL.TMSFNCFilterDialog, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCCustomDialog, FMX.TMSFNCFilterDialog, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}
  Data.DB, Datasnap.DBClient, MidasLib, TMS.TMSFNCFilterBuilder,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ActiveCheck: TTMSFNCCheckBox;
    PictureCheck: TTMSFNCCheckBox;
    MemoCheck: TTMSFNCCheckBox;
    FilterCaption: TTMSFNCHTMLText;
    FilterTextLabel: TTMSFNCHTMLText;
    FilterTextEdit: TTMSFNCEdit;
    FilterButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    FilterNote: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    Adapter: TTMSFNCDataGridDatabaseAdapter;
    FilterDialog: TTMSFNCDataSetFilterDialog;
    Fish: TClientDataSet;
    FishSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure FilterButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure FilterDialogAfterAddColumn(Sender: TObject; AColumn: TTMSFNCFilterBuilderColumn);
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
  FilterTextEdit.Text := Fish.Filter;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Fish.Active := ActiveCheck.Checked;
  Adapter.ShowPictureFields := PictureCheck.Checked;
  Adapter.ShowMemoFields := MemoCheck.Checked;
  { the dialog and the filter need an open table }
  FilterButton.Enabled := Fish.Active;
  ClearButton.Enabled := Fish.Active;
  if Fish.Active then
    ShowLastAction(Format('Fish table open: %d records', [Fish.RecordCount]))
  else
    ShowLastAction('Fish table closed');
end;

procedure TForm1.FilterButtonClick(Sender: TObject);
begin
  FilterDialog.FilterText := FilterTextEdit.Text;
  FilterDialog.Execute;
  FilterTextEdit.Text := FilterDialog.FilterText;
  ShowLastAction(Format('Filter applied: %d fish', [Fish.RecordCount]));
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Fish.Filtered := False;
  ShowLastAction(Format('All fish: %d', [Fish.RecordCount]));
end;

{ friendlier names in the dialog for two fields }
procedure TForm1.FilterDialogAfterAddColumn(Sender: TObject; AColumn: TTMSFNCFilterBuilderColumn);
begin
  if AColumn.Name = 'Species No' then
    AColumn.DisplayName := 'Series Number'
  else if AColumn.Name = 'Category' then
    AColumn.DisplayName := 'Fish Type';
end;

end.
