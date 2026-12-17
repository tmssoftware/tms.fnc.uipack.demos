unit UDemo;

{ TMS FNC UI Pack - DataGrid Filtering

  A list of cars grouped by country and brand. Type the first letters of a brand or a price to filter the rows from
  code while you type, or use the filter buttons in the column headers; the groups follow the filter. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCEdit,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCEdit,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCEdit, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CodeCaption: TTMSFNCHTMLText;
    BrandLabel: TTMSFNCHTMLText;
    BrandEdit: TTMSFNCEdit;
    PriceLabel: TTMSFNCHTMLText;
    PriceEdit: TTMSFNCEdit;
    AButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    HeaderCaption: TTMSFNCHTMLText;
    HeaderNote: TTMSFNCHTMLText;
    FilterButtonsCheck: TTMSFNCCheckBox;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure BrandEditChange(Sender: TObject);
    procedure PriceEditChange(Sender: TObject);
    procedure AButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridGetCellProperties(Sender: TObject; ACell: TTMSFNCDataGridCell);
  private
    procedure FilterOn(AColumn: Integer; const AStart: string);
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
begin
  {$IFDEF WEBLIB}
  Grid.LoadFromCSVData('CARS.csv', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('CARS.csv');
  {$ENDIF}
  for I := Low(Headers) to High(Headers) do
    Grid.Cells[I, 0] := Headers[I];
  Grid.Group([CountryColumn, BrandColumn]);
end;

{ one filter at a time: the rows whose value in AColumn starts with AStart, case ignored }
procedure TForm1.FilterOn(AColumn: Integer; const AStart: string);
var
  f: TTMSFNCDataGridDataFilterData;
begin
  Grid.ClearFilter;
  if AStart <> '' then
  begin
    f := Grid.Filter.Add;
    f.Column := AColumn;
    f.CaseSensitive := False;
    f.Condition := AStart + '*';
    Grid.ApplyFilter;
    ShowLastAction('Filter: ' + Headers[AColumn] + ' starts with ' + AStart);
  end
  else
    ShowLastAction('Filter cleared');
end;

procedure TForm1.BrandEditChange(Sender: TObject);
begin
  FilterOn(BrandColumn, BrandEdit.Text);
end;

procedure TForm1.PriceEditChange(Sender: TObject);
begin
  FilterOn(PriceColumn, PriceEdit.Text);
end;

procedure TForm1.AButtonClick(Sender: TObject);
begin
  BrandEdit.Text := 'A';
  FilterOn(BrandColumn, BrandEdit.Text);
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  BrandEdit.Text := '';
  PriceEdit.Text := '';
  FilterOn(BrandColumn, '');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Filtering.Enabled := FilterButtonsCheck.Checked;
  ShowLastAction(FilterButtonsCheck.Text + ': ' + OnOff[FilterButtonsCheck.Checked]);
end;

{ no filter button on the fixed column }
procedure TForm1.GridGetCellProperties(Sender: TObject; ACell: TTMSFNCDataGridCell);
begin
  if ACell.Column = 0 then
    ACell.FilterButton := False;
end;

end.
