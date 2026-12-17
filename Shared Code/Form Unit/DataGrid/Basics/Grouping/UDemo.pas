unit UDemo;

{ TMS FNC UI Pack - DataGrid Grouping

  A list of cars grouped by brand or by country: every group has a header row that collapses and expands it and a
  summary row with the average horse power and price of its cars. The settings choose the group column, the summary,
  the header across the row and the row count in the header. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCButton, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCButton, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    GroupCaption: TTMSFNCHTMLText;
    NoneRadio: TTMSFNCRadioButton;
    BrandRadio: TTMSFNCRadioButton;
    CountryRadio: TTMSFNCRadioButton;
    LookCaption: TTMSFNCHTMLText;
    SummaryCheck: TTMSFNCCheckBox;
    MergeHeaderCheck: TTMSFNCCheckBox;
    CountCheck: TTMSFNCCheckBox;
    NodesCaption: TTMSFNCHTMLText;
    ExpandButton: TTMSFNCButton;
    CollapseButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ExpandButtonClick(Sender: TObject);
    procedure CollapseButtonClick(Sender: TObject);
  private
    FGrouped: Boolean;
    procedure ApplyGrouping;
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
  HpColumn = 4;
  PriceColumn = 7;
  CountryColumn = 8;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  {$IFDEF WEBLIB}
  Grid.LoadFromCSVData('CARS.CSV', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('CARS.CSV');
  {$ENDIF}
  Grid.Sort(BrandColumn, gsdAscending);
  for I := Low(Headers) to High(Headers) do
    Grid.Cells[I, 0] := Headers[I];
  ApplyGrouping;
end;

procedure TForm1.ApplyGrouping;
begin
  Grid.BeginUpdate;
  try
    if FGrouped then
      Grid.UnGroup;
    Grid.Options.Grouping.Summary := SummaryCheck.Checked;
    Grid.Options.Grouping.MergeHeader := MergeHeaderCheck.Checked;
    Grid.Options.Grouping.ShowCount := CountCheck.Checked;
    FGrouped := not NoneRadio.Checked;
    if FGrouped then
    begin
      if CountryRadio.Checked then
        Grid.Group(CountryColumn)
      else
        Grid.Group(BrandColumn);
      Grid.GroupAverage([HpColumn, PriceColumn]);
    end;
  finally
    Grid.EndUpdate;
  end;
  ExpandButton.Enabled := FGrouped;
  CollapseButton.Enabled := FGrouped;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  { a radio button that is switched off reports the change too: only the one switched on regroups }
  if (Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked then
    Exit;
  ApplyGrouping;
  if Sender is TTMSFNCRadioButton then
    ShowLastAction('Group: ' + TTMSFNCRadioButton(Sender).Text)
  else
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.ExpandButtonClick(Sender: TObject);
begin
  Grid.ExpandAllNodes;
  ShowLastAction('Every group expanded');
end;

procedure TForm1.CollapseButtonClick(Sender: TObject);
begin
  Grid.CollapseAllNodes;
  ShowLastAction('Every group collapsed');
end;

end.
