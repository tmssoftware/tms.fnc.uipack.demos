unit UDemo;

{ TMS FNC UI Pack - DataGrid Filter Row

  A list of cars grouped by country and brand with a filter row under the column headers: type in it to filter that
  column, its button chooses how the column compares. The same filters can be set from code: brand contains, a price
  comparison picked from the grid's own filter type names, brands starting with A. The settings switch filtering on
  more columns at once and hiding the groups a filter leaves empty. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCComboBox, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCComboBox, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCEdit, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RowCaption: TTMSFNCHTMLText;
    RowNote: TTMSFNCHTMLText;
    MultiColumnCheck: TTMSFNCCheckBox;
    HideEmptyCheck: TTMSFNCCheckBox;
    CodeCaption: TTMSFNCHTMLText;
    BrandLabel: TTMSFNCHTMLText;
    BrandEdit: TTMSFNCEdit;
    PriceLabel: TTMSFNCHTMLText;
    PriceTypeCombo: TTMSFNCComboBox;
    PriceEdit: TTMSFNCEdit;
    AButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure BrandEditChange(Sender: TObject);
    procedure PriceChange(Sender: TObject);
    procedure AButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
  private
    procedure FilterOn(AColumn: Integer; AType: TTMSFNCDataGridDataFilterType; const ACondition: string);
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
  Headers: array[1..8] of string = ('Brand', 'Type', 'CC', 'Hp', 'Cyl', 'Kw', 'Price', 'Country');
  BrandColumn = 1;
  PriceColumn = 7;
  CountryColumn = 8;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  t: TTMSFNCDataGridDataFilterNumberType;
begin
  Grid.BeginUpdate;
  {$IFDEF WEBLIB}
  Grid.LoadFromCSVData('CARS.csv', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('CARS.csv');
  {$ENDIF}
  for I := Low(Headers) to High(Headers) do
    Grid.Cells[I, 0] := Headers[I];
  { the filter row is row 1, under the headers }
  Grid.InsertRow(1);
  Grid.FixedRowCount := 2;
  Grid.Group([CountryColumn, BrandColumn]);
  Grid.Columns[0].Width := 30;
  Grid.EndUpdate;

  for t := Low(TTMSFNCDataGridDataFilterNumberType) to High(TTMSFNCDataGridDataFilterNumberType) do
    PriceTypeCombo.Items.Add(Grid.GetFilterTypeName(t));
  PriceTypeCombo.ItemIndex := 0;
end;

{ one filter from code at a time; an empty condition only removes the filter }
procedure TForm1.FilterOn(AColumn: Integer; AType: TTMSFNCDataGridDataFilterType; const ACondition: string);
var
  f: TTMSFNCDataGridDataFilterData;
begin
  Grid.RemoveFilter;
  if ACondition <> '' then
  begin
    f := Grid.Filter.ColumnFilter[AColumn];
    f.CaseSensitive := False;
    f.&Type := AType;
    f.Condition := ACondition;
    ShowLastAction('Filter: ' + Headers[AColumn] + ' ' + Grid.GetFilterTypeName(AType) + ' ' + ACondition);
  end
  else
    ShowLastAction('Filter cleared');
  Grid.ApplyFilter;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Filtering.MultiColumn := MultiColumnCheck.Checked;
  Grid.Options.Filtering.HideEmptyGroups := HideEmptyCheck.Checked;
  Grid.RemoveFilter;
  Grid.ApplyFilter;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.BrandEditChange(Sender: TObject);
begin
  FilterOn(BrandColumn, gftContains, BrandEdit.Text);
end;

procedure TForm1.PriceChange(Sender: TObject);
begin
  if PriceTypeCombo.ItemIndex < 0 then
    Exit;
  FilterOn(PriceColumn, TTMSFNCDataGridDataFilterNumberType(PriceTypeCombo.ItemIndex +
    Ord(Low(TTMSFNCDataGridDataFilterNumberType))), PriceEdit.Text);
end;

procedure TForm1.AButtonClick(Sender: TObject);
begin
  FilterOn(BrandColumn, gftStartsWith, 'A');
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  BrandEdit.Text := '';
  PriceEdit.Text := '';
  FilterOn(BrandColumn, gftContains, '');
end;

end.
