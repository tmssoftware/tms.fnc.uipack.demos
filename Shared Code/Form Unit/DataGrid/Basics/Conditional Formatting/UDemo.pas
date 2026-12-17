unit UDemo;

{ TMS FNC UI Pack - DataGrid Conditional Formatting

  A sales team in a grid, formatted by its values only: a colour scale on the sales, the top five rows tinted, data
  bars, icon sets (arrows, traffic lights, stars), red and green values and text rules on the status. Every group of
  rules has a switch in the settings; edit a value and the formatting follows. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridConditionalFormatting,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridConditionalFormatting,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, System.UITypes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  WEBLib.TMSFNCDataGridConditionalFormatting,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RulesCaption: TTMSFNCHTMLText;
    RulesNote: TTMSFNCHTMLText;
    ScaleCheck: TTMSFNCCheckBox;
    TopCheck: TTMSFNCCheckBox;
    BarsCheck: TTMSFNCCheckBox;
    IconsCheck: TTMSFNCCheckBox;
    ValuesCheck: TTMSFNCCheckBox;
    StatusCheck: TTMSFNCCheckBox;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
  private
    procedure FillData;
    procedure AddRules;
  end;

var
  Form1: TForm1;

implementation

{ demo-colors: Grid.ConditionalFormatting - the rule colours are the subject of this demo }

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

type
  TSalesRow = record
    Rep, Region, Team: string;
    Sales, Quota, Pipeline, Deals, WinRate: Integer;
    Growth, CSAT: Double;
    Status: string;
  end;

const
  COL_REP      = 0;
  COL_REGION   = 1;
  COL_TEAM     = 2;
  COL_SALES    = 3;
  COL_QUOTA    = 4;
  COL_PIPELINE = 5;
  COL_DEALS    = 6;
  COL_WIN      = 7;
  COL_GROWTH   = 8;
  COL_CSAT     = 9;
  COL_STATUS   = 10;

  SAMPLE: array[0..26] of TSalesRow = (
    (Rep: 'Alice Chen';    Region: 'EMEA'; Team: 'Enterprise';  Sales: 2450; Quota: 112; Pipeline: 4200; Deals: 22; WinRate: 58; Growth:  18.5; CSAT: 4.6; Status: 'Active'),
    (Rep: 'Bob Martins';   Region: 'APAC'; Team: 'SMB';         Sales:  780; Quota:  68; Pipeline: 1100; Deals:  9; WinRate: 34; Growth:  -6.0; CSAT: 3.2; Status: 'At Risk'),
    (Rep: 'Carol Diaz';    Region: 'AMER'; Team: 'Enterprise';  Sales: 3120; Quota: 128; Pipeline: 5600; Deals: 31; WinRate: 67; Growth:  34.0; CSAT: 4.9; Status: 'Active'),
    (Rep: 'Dan Osei';      Region: 'AMER'; Team: 'Mid-Market';  Sales: 1490; Quota:  96; Pipeline: 2600; Deals: 17; WinRate: 45; Growth:   4.5; CSAT: 4.0; Status: 'Active'),
    (Rep: 'Eve Novak';     Region: 'EMEA'; Team: 'Enterprise';  Sales: 2670; Quota: 118; Pipeline: 4800; Deals: 26; WinRate: 61; Growth:  22.0; CSAT: 4.7; Status: 'Active'),
    (Rep: 'Frank Bauer';   Region: 'APAC'; Team: 'SMB';         Sales:  410; Quota:  52; Pipeline:  700; Deals:  5; WinRate: 22; Growth: -14.0; CSAT: 2.6; Status: 'Churned'),
    (Rep: 'Grace Kim';     Region: 'APAC'; Team: 'Enterprise';  Sales: 2980; Quota: 133; Pipeline: 5200; Deals: 29; WinRate: 70; Growth:  41.0; CSAT: 4.8; Status: 'Active'),
    (Rep: 'Heidi Ross';    Region: 'EMEA'; Team: 'Mid-Market';  Sales: 1180; Quota:  88; Pipeline: 2100; Deals: 14; WinRate: 41; Growth:  -2.5; CSAT: 3.6; Status: 'Active'),
    (Rep: 'Ivan Petrov';   Region: 'EMEA'; Team: 'SMB';         Sales:  640; Quota:  61; Pipeline:  950; Deals:  7; WinRate: 28; Growth:  -9.0; CSAT: 3.0; Status: 'At Risk'),
    (Rep: 'Julia Santos';  Region: 'AMER'; Team: 'Enterprise';  Sales: 2210; Quota: 105; Pipeline: 3900; Deals: 21; WinRate: 55; Growth:  12.0; CSAT: 4.4; Status: 'Active'),
    (Rep: 'Karl Weiss';    Region: 'APAC'; Team: 'Mid-Market';  Sales: 1875; Quota:  99; Pipeline: 3100; Deals: 18; WinRate: 48; Growth:   7.5; CSAT: 4.1; Status: 'Active'),
    (Rep: 'Lena Haas';     Region: 'EMEA'; Team: 'Enterprise';  Sales: 3050; Quota: 124; Pipeline: 5400; Deals: 30; WinRate: 66; Growth:  29.0; CSAT: 4.8; Status: 'Active'),
    (Rep: 'Mohammed Ali';  Region: 'AMER'; Team: 'SMB';         Sales:  520; Quota:  58; Pipeline:  820; Deals:  6; WinRate: 24; Growth: -11.5; CSAT: 2.8; Status: 'Churned'),
    (Rep: 'Nadia Farah';   Region: 'APAC'; Team: 'Mid-Market';  Sales: 1640; Quota:  92; Pipeline: 2800; Deals: 16; WinRate: 43; Growth:   1.0; CSAT: 3.8; Status: 'Active'),
    (Rep: 'Oscar Lund';    Region: 'EMEA'; Team: 'Enterprise';  Sales: 2380; Quota: 109; Pipeline: 4100; Deals: 23; WinRate: 57; Growth:  16.0; CSAT: 4.5; Status: 'Active'),
    (Rep: 'Priya Nair';    Region: 'AMER'; Team: 'SMB';         Sales:  990; Quota:  74; Pipeline: 1500; Deals: 10; WinRate: 33; Growth:  -4.0; CSAT: 3.3; Status: 'At Risk'),
    (Rep: 'Quinn Doyle';   Region: 'APAC'; Team: 'Enterprise';  Sales: 2760; Quota: 121; Pipeline: 4900; Deals: 27; WinRate: 63; Growth:  25.5; CSAT: 4.7; Status: 'Active'),
    (Rep: 'Rosa Vidal';    Region: 'EMEA'; Team: 'Mid-Market';  Sales: 1330; Quota:  90; Pipeline: 2300; Deals: 15; WinRate: 42; Growth:   0.0; CSAT: 3.7; Status: 'Active'),
    (Rep: 'Sven Larsen';   Region: 'EMEA'; Team: 'Enterprise';  Sales: 2890; Quota: 126; Pipeline: 5100; Deals: 28; WinRate: 64; Growth:  31.0; CSAT: 4.8; Status: 'Active'),
    (Rep: 'Tara Singh';    Region: 'APAC'; Team: 'SMB';         Sales:  700; Quota:  64; Pipeline: 1000; Deals:  8; WinRate: 26; Growth:  -7.5; CSAT: 3.1; Status: 'At Risk'),
    (Rep: 'Uma Reddy';     Region: 'AMER'; Team: 'Mid-Market';  Sales: 1720; Quota:  94; Pipeline: 2900; Deals: 17; WinRate: 46; Growth:   3.0; CSAT: 3.9; Status: 'Active'),
    (Rep: 'Viktor Ilic';   Region: 'EMEA'; Team: 'Enterprise';  Sales: 2540; Quota: 114; Pipeline: 4400; Deals: 24; WinRate: 59; Growth:  19.5; CSAT: 4.6; Status: 'Active'),
    (Rep: 'Wendy Cole';    Region: 'AMER'; Team: 'SMB';         Sales:  460; Quota:  55; Pipeline:  760; Deals:  5; WinRate: 23; Growth: -12.5; CSAT: 2.7; Status: 'Churned'),
    (Rep: 'Xavier Roy';    Region: 'APAC'; Team: 'Mid-Market';  Sales: 1560; Quota:  91; Pipeline: 2700; Deals: 16; WinRate: 44; Growth:   2.5; CSAT: 3.8; Status: 'Active'),
    (Rep: 'Yara Haddad';   Region: 'EMEA'; Team: 'Enterprise';  Sales: 3210; Quota: 131; Pipeline: 5800; Deals: 32; WinRate: 69; Growth:  38.0; CSAT: 4.9; Status: 'Active'),
    (Rep: 'Zack Turner';   Region: 'AMER'; Team: 'SMB';         Sales:  880; Quota:  71; Pipeline: 1300; Deals:  9; WinRate: 31; Growth:  -3.0; CSAT: 3.4; Status: 'At Risk'),
    (Rep: 'Ana Duarte';    Region: 'AMER'; Team: 'Mid-Market';  Sales: 2050; Quota: 101; Pipeline: 3500; Deals: 20; WinRate: 52; Growth:   9.0; CSAT: 4.2; Status: 'Active')
  );

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillData;
  AddRules;
  Grid.AutoSizeColumns;
end;

procedure TForm1.FillData;
const
  Headers: array[COL_REP..COL_STATUS] of string = ('Sales Rep', 'Region', 'Team', 'Sales', 'Quota %', 'Pipeline',
    'Deals', 'Win %', 'Growth %', 'CSAT', 'Status');
var
  i: Integer;
begin
  Grid.BeginUpdate;
  try
    Grid.RowCount := 1 + Length(SAMPLE);
    for i := COL_REP to COL_STATUS do
      Grid.Cells[i, 0] := Headers[i];
    for i := 0 to High(SAMPLE) do
    begin
      Grid.Cells[COL_REP,      i + 1] := SAMPLE[i].Rep;
      Grid.Cells[COL_REGION,   i + 1] := SAMPLE[i].Region;
      Grid.Cells[COL_TEAM,     i + 1] := SAMPLE[i].Team;
      Grid.Cells[COL_SALES,    i + 1] := SAMPLE[i].Sales;
      Grid.Cells[COL_QUOTA,    i + 1] := SAMPLE[i].Quota;
      Grid.Cells[COL_PIPELINE, i + 1] := SAMPLE[i].Pipeline;
      Grid.Cells[COL_DEALS,    i + 1] := SAMPLE[i].Deals;
      Grid.Cells[COL_WIN,      i + 1] := SAMPLE[i].WinRate;
      Grid.Cells[COL_GROWTH,   i + 1] := SAMPLE[i].Growth;
      Grid.Cells[COL_CSAT,     i + 1] := SAMPLE[i].CSAT;
      Grid.Cells[COL_STATUS,   i + 1] := SAMPLE[i].Status;
    end;
  finally
    Grid.EndUpdate;
  end;
end;

{ the rules of the groups switched on in the settings }
procedure TForm1.AddRules;
begin
  Grid.ConditionalFormatting.Clear;
  // Sales: 3-colour scale (low=red .. high=green) in soft tones that dark text reads on in every theme, lowest
  // priority so highlights overlay it.
  if ScaleCheck.Checked then
  begin
    Grid.ConditionalFormatting.AddColorScale(COL_SALES, TTMSFNCGraphics.HTMLToColor('#F8696B'),
      TTMSFNCGraphics.HTMLToColor('#FFEB84'), TTMSFNCGraphics.HTMLToColor('#63BE7B')).Priority := 100;
  end;
  // Sales: top 5 performers -> tint the whole row + bold.
  if TopCheck.Checked then
  begin
    with Grid.ConditionalFormatting.AddTopBottomRule(COL_SALES, rkTop, 5) do
    begin
      Priority := 10;
      ApplyToEntireRow := True;
      Appearance.Fill.Color := gcLightgoldenrodyellow;
      Appearance.Font.Color := gcBlack; // fixed light fill: readable in Dark too
      Appearance.Font.Style := [TFontStyle.fsBold];
    end;
  end;
  // Data bars: Quota %, Pipeline (green), Win % (orange).
  if BarsCheck.Checked then
  begin
    Grid.ConditionalFormatting.AddDataBar(COL_QUOTA, gcDodgerblue);
    Grid.ConditionalFormatting.AddDataBar(COL_PIPELINE, gcLimegreen);
    Grid.ConditionalFormatting.AddDataBar(COL_WIN, gcOrange);
  end;
  // Icon sets: arrows on the deals, traffic lights on the growth, stars on the CSAT.
  if IconsCheck.Checked then
  begin
    Grid.ConditionalFormatting.AddIconSet(COL_DEALS, gisArrows4);
    Grid.ConditionalFormatting.AddIconSet(COL_GROWTH, gisTrafficLights3);
    Grid.ConditionalFormatting.AddIconSet(COL_CSAT, gisStars5);
  end;
  // Values: Quota % below target and a negative growth in red, a positive growth in green.
  if ValuesCheck.Checked then
  begin
    with Grid.ConditionalFormatting.AddCellValueRule(COL_QUOTA, gfcLess, '100') do
      Appearance.Font.Color := gcRed;
    with Grid.ConditionalFormatting.AddCellValueRule(COL_GROWTH, gfcLess, '0') do
      Appearance.Font.Color := gcRed;
    with Grid.ConditionalFormatting.AddCellValueRule(COL_GROWTH, gfcGreater, '0') do
      Appearance.Font.Color := gcSeagreen;
  end;
  // Status: text rules; a fixed light fill with a dark text colour, readable in Dark too.
  if StatusCheck.Checked then
  begin
    with Grid.ConditionalFormatting.AddTextRule(COL_STATUS, gfcEqual, 'Active') do
      Appearance.Font.Color := gcSeagreen;
    with Grid.ConditionalFormatting.AddTextRule(COL_STATUS, gfcEqual, 'At Risk') do
    begin
      Appearance.Fill.Color := gcOldlace;
      Appearance.Font.Color := TTMSFNCGraphics.HTMLToColor('#9A4D00');
    end;
    with Grid.ConditionalFormatting.AddTextRule(COL_STATUS, gfcEqual, 'Churned') do
    begin
      Appearance.Fill.Color := gcMistyrose;
      Appearance.Font.Color := TTMSFNCGraphics.HTMLToColor('#B42318');
    end;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
const
  OnOff: array[Boolean] of string = ('off', 'on');
begin
  if csLoading in ComponentState then
    Exit;
  Grid.BeginUpdate;
  try
    AddRules;
  finally
    Grid.EndUpdate;
  end;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

end.
