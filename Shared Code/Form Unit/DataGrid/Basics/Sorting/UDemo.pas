unit UDemo;

{ TMS FNC UI Pack - DataGrid Sorting

  A numbered list of cars. A click on a column header sorts the grid on that column, a second click reverses the
  order; text, numbers and prices are compared as what they are. The settings switch sorting by the user and case
  sensitivity, and two buttons sort in code. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SortingCaption: TTMSFNCHTMLText;
    SortingNote: TTMSFNCHTMLText;
    SortCheck: TTMSFNCCheckBox;
    CaseCheck: TTMSFNCCheckBox;
    CodeCaption: TTMSFNCHTMLText;
    BrandButton: TTMSFNCButton;
    PriceButton: TTMSFNCButton;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure BrandButtonClick(Sender: TObject);
    procedure PriceButtonClick(Sender: TObject);
    procedure GridAfterSortColumn(Sender: TObject; AColumn: Integer);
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
  Headers: array[0..8] of string = ('ID', 'Brand', 'Type', 'CC', 'Hp', 'Cyl', 'Kw', 'Price', 'Country');
  BrandColumn = 1;
  PriceColumn = 7;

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
  Grid.AutoNumberColumn(0, 1);
  Grid.Sort(BrandColumn, gsdAscending);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Sorting.Enabled := SortCheck.Checked;
  Grid.Options.Sorting.CaseSensitive := CaseCheck.Checked;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.BrandButtonClick(Sender: TObject);
begin
  Grid.Sort(BrandColumn, gsdAscending);
  ShowLastAction('Sorted in code: Brand, A to Z');
end;

procedure TForm1.PriceButtonClick(Sender: TObject);
begin
  Grid.Sort(PriceColumn, gsdDescending);
  ShowLastAction('Sorted in code: Price, highest first');
end;

procedure TForm1.GridAfterSortColumn(Sender: TObject; AColumn: Integer);
begin
  if (AColumn >= Low(Headers)) and (AColumn <= High(Headers)) then
    ShowLastAction('Sorted on ' + Headers[AColumn]);
end;

end.
