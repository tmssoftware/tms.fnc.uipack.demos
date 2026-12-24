unit UDemo;

{ TMS FNC UI Pack - DataGrid ClientDataSet Filtering and Sorting

  The fish table of a client data set in a data grid through the database adapter. The grid filters and sorts the
  data: the settings filter on the category (wildcards, for example S*) and on the length (a condition, for example
  >= 100) together, and sort on the species name; a click on a column header sorts too, except on the memo and
  picture columns. }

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
    FilterCaption: TTMSFNCHTMLText;
    CategoryLabel: TTMSFNCHTMLText;
    CategoryEdit: TTMSFNCEdit;
    LengthLabel: TTMSFNCHTMLText;
    LengthEdit: TTMSFNCEdit;
    CategorySButton: TTMSFNCButton;
    SortCaption: TTMSFNCHTMLText;
    SortUpButton: TTMSFNCButton;
    SortDownButton: TTMSFNCButton;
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
    procedure GridBeforeSortColumn(Sender: TObject; AColumn: Integer; var ACanSort: Boolean);
    procedure FilterChange(Sender: TObject);
    procedure CategorySButtonClick(Sender: TObject);
    procedure SortButtonClick(Sender: TObject);
  private
    procedure AddFilter(AColumn: Integer; const ACondition: string);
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
  CategoryColumn = 1;
  SpeciesNameColumn = 3;
  LengthColumn = 4;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Grid.Options.Sorting.Enabled := True;
  Grid.Options.Filtering.Enabled := True;
  Grid.ScrollMode := gsmCellScrolling;
  SettingChange(Self);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Fish.Active := ActiveCheck.Checked;
  Adapter.ShowPictureFields := PictureCheck.Checked;
  Adapter.ShowMemoFields := MemoCheck.Checked;
  if Fish.Active then
    ShowLastAction(Format('Fish table open: %d records', [Fish.RecordCount]))
  else
    ShowLastAction('Fish table closed');
end;

procedure TForm1.AddFilter(AColumn: Integer; const ACondition: string);
var
  f: TTMSFNCDataGridDataFilterData;
begin
  if ACondition = '' then
    Exit;
  f := Grid.Filter.Add;
  f.Column := AColumn;
  f.CaseSensitive := False;
  f.Condition := ACondition;
end;

{ both filters at once: the category and the length }
procedure TForm1.FilterChange(Sender: TObject);
begin
  Grid.ClearFilter;
  AddFilter(CategoryColumn, CategoryEdit.Text);
  AddFilter(LengthColumn, LengthEdit.Text);
  if Grid.Filter.Count > 0 then
    Grid.ApplyFilter;
end;

procedure TForm1.CategorySButtonClick(Sender: TObject);
begin
  CategoryEdit.Text := 'S*';
  FilterChange(Sender);
end;

procedure TForm1.SortButtonClick(Sender: TObject);
begin
  if Sender = SortUpButton then
    Grid.Sort(SpeciesNameColumn, gsdAscending)
  else
    Grid.Sort(SpeciesNameColumn, gsdDescending);
end;

{ no sorting on the memo and picture columns }
procedure TForm1.GridBeforeSortColumn(Sender: TObject; AColumn: Integer; var ACanSort: Boolean);
begin
  ACanSort := not (AColumn in [6, 7]);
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
