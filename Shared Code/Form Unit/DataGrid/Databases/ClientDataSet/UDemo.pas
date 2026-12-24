unit UDemo;

{ TMS FNC UI Pack - DataGrid ClientDataSet

  The fish table of a client data set (the data is stored in the form) in a data grid through the database adapter,
  with the FNC data navigator above it. The settings open and close the table, add the picture and memo fields as
  columns and show the rows in pages. A column header filters its column; the number columns get their format and
  editor precision in code. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCCustomControl, VCL.TMSFNCDataNavigator, VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridData,
  VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCCustomControl, FMX.TMSFNCDataNavigator, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridData,
  FMX.TMSFNCDataGridBase, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  FMX.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}
  Data.DB, Datasnap.DBClient, MidasLib,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ActiveCheck: TTMSFNCCheckBox;
    PictureCheck: TTMSFNCCheckBox;
    MemoCheck: TTMSFNCCheckBox;
    ViewCaption: TTMSFNCHTMLText;
    PagingCheck: TTMSFNCCheckBox;
    ViewNote: TTMSFNCHTMLText;
    Navigator: TTMSFNCDataNavigator;
    Grid: TTMSFNCDataGrid;
    Adapter: TTMSFNCDataGridDatabaseAdapter;
    Fish: TClientDataSet;
    FishSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridGetCellFormatting(Sender: TObject; ACell: TTMSFNCDataGridCellCoord; AData: TTMSFNCDataGridCellValue;
      var AFormatting: TTMSFNCDataGridDataFormatting; var AConvertSettings: TFormatSettings; var ACanFormat: Boolean);
    procedure GridGetInplaceEditorProperties(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
      AInplaceEditor: TTMSFNCDataGridInplaceEditor; AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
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
  Grid.Options.Filtering.Enabled := True;
  SettingChange(Self);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Fish.Active := ActiveCheck.Checked;
  Adapter.ShowPictureFields := PictureCheck.Checked;
  Adapter.ShowMemoFields := MemoCheck.Checked;
  Grid.Paging := PagingCheck.Checked;
  Grid.Footer.Visible := Grid.Paging;
  Grid.Footer.Paging.Visible := Grid.Paging;
  if Fish.Active then
    ShowLastAction(Format('Fish table open: %d records', [Fish.RecordCount]))
  else
    ShowLastAction('Fish table closed');
end;

{ Length (cm) without decimals, Length_In with two }
procedure TForm1.GridGetCellFormatting(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
  AData: TTMSFNCDataGridCellValue; var AFormatting: TTMSFNCDataGridDataFormatting; var AConvertSettings: TFormatSettings;
  var ACanFormat: Boolean);
begin
  if ACell.Column = 4 then
  begin
    AFormatting.Format := '%g';
    AFormatting.&Type := gdftNumber;
  end
  else if ACell.Column = 5 then
  begin
    AFormatting.Format := '%.2f';
    AFormatting.&Type := gdftNumber;
  end;
end;

procedure TForm1.GridGetInplaceEditorProperties(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
  AInplaceEditor: TTMSFNCDataGridInplaceEditor; AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
begin
  if AInplaceEditorType = getFloatEdit then
    if ACell.Column = 4 then
      (AInplaceEditor as TTMSFNCDataGridEdit).Precision := 0
    else
      (AInplaceEditor as TTMSFNCDataGridEdit).Precision := 2;
end;

end.
