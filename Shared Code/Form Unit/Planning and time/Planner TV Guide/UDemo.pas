unit UDemo;

{ TMS FNC UI Pack - Planner TV Guide

  demo-colors: the item colours set in FormCreate (DefaultItem, ItemsAppearance.Stroke) and LoadGuide (shows on
  air) are the subject

  Today's programmes of ten channels from tvguide.json (FMX and VCL: the file next to the demo; WEB: requested from
  the page's folder) in a horizontal planner: a channel per position, 5-minute units over the day, the current
  time marked over the items. Shows on air now are green; the hint of a show gives its start and end time. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.IOUtils, System.DateUtils, System.JSON, Vcl.Controls,
  Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCustomPicker, VCL.TMSFNCComboBox, VCL.TMSFNCPlannerBase, VCL.TMSFNCPlannerData,
  VCL.TMSFNCPlanner,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.IOUtils, System.DateUtils, System.JSON,
  FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCustomPicker, FMX.TMSFNCComboBox, FMX.TMSFNCPlannerBase, FMX.TMSFNCPlannerData,
  FMX.TMSFNCPlanner,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, DateUtils, WEBLib.JSON, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCustomPicker, WEBLib.TMSFNCComboBox,
  WEBLib.TMSFNCPlannerBase, WEBLib.TMSFNCPlannerData, WEBLib.TMSFNCPlanner, WEBLib.TMSFNCCloudBase,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ChannelCaption: TTMSFNCHTMLText;
    ChannelCombo: TTMSFNCComboBox;
    ChannelNote: TTMSFNCHTMLText;
    LegendCaption: TTMSFNCHTMLText;
    LegendNote: TTMSFNCHTMLText;
    GuideCaption: TTMSFNCHTMLText;
    StatusText: TTMSFNCHTMLText;
    Planner: TTMSFNCPlanner;
    procedure FormCreate(Sender: TObject);
    procedure ChannelComboChange(Sender: TObject);
  private
    {$IFDEF WEBLIB}
    FRequest: TTMSFNCCloudBase;
    procedure GuideReceived(const ARequestResult: TTMSFNCCloudBaseRequestResult);
    {$ENDIF}
    procedure SetupPlanner;
    procedure LoadGuide(const AJSON: string);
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
  GuideFile = 'tvguide.json';

function GenreName(AId: Integer): string;
begin
  case AId of
    1: Result := 'Amusement';
    2: Result := 'Animation';
    3: Result := 'Comedy';
    4: Result := 'Documentary';
    6: Result := 'Movie';
    7: Result := 'Informative';
    8: Result := 'Kids';
    9: Result := 'Culture';
    10: Result := 'Crime';
    11: Result := 'Music';
    12: Result := 'Nature';
    13: Result := 'News';
    15: Result := 'Religion';
    16: Result := 'Soap';
    17: Result := 'Sports';
    18: Result := 'Theatre';
    19: Result := 'Science';
    21: Result := 'Popular';
    23: Result := 'Cars';
    31: Result := 'Series';
  else
    Result := 'Other';
  end;
end;

{$IFNDEF WEBLIB}
{ the sample guide sits in the project folder; a build in a platform subfolder (Win32\Debug) finds it two levels up }
function DataFile(const AName: string): string;
begin
  Result := TPath.Combine(ExtractFilePath(ParamStr(0)), AName);
  if not FileExists(Result) then
    Result := TPath.Combine(ExtractFilePath(ParamStr(0)), '..\..\' + AName);
end;
{$ENDIF}

procedure TForm1.SetupPlanner;
begin
  Planner.BeginUpdate;
  try
    Planner.Items.Clear;
    Planner.Resources.Clear;
    Planner.OrientationMode := pomHorizontal;
    Planner.VerticalScrollBarVisible := True;
    Planner.PositionsAppearance.Stretch := False;
    Planner.PositionsAppearance.Size := Planner.ScalePaintValue(120);
    Planner.PositionsAppearance.Layouts := [pplTop, pplBottom];
    Planner.DefaultItem.TitleColor := gcSlategray;
    { dark text on the light show colours, also in a dark theme (gcBlack would be taken over by the theme) }
    Planner.DefaultItem.TitleFontColor := MakeGraphicsColor(40, 40, 40);
    Planner.DefaultItem.FontColor := MakeGraphicsColor(40, 40, 40);
    Planner.DefaultItem.Color := gcWhitesmoke;
    Planner.DefaultItem.ActiveColor := gcSlateGray;
    Planner.Interaction.ReadOnly := True;
    Planner.ItemsAppearance.Stroke.Color := gcWhite;
    Planner.ItemsAppearance.Stroke.Kind := gskSolid;
    Planner.ItemsAppearance.Stroke.Width := 2;
    Planner.ItemsAppearance.TitleStroke.Assign(Planner.ItemsAppearance.Stroke);
    Planner.GridCellAppearance.InActiveFill.Assign(Planner.GridCellAppearance.Fill);
    Planner.ModeSettings.StartTime := Now;
    Planner.ModeSettings.EndTime := Now;
    Planner.Mode := pmDay;
    Planner.TimeLineAppearance.Layouts := [ptlLeft, ptlRight];
    Planner.TimeLineAppearance.RightVerticalTextAlign := gtaTrailing;
    Planner.TimeLineAppearance.RightSubVerticalTextAlign := gtaLeading;
    Planner.TimeLine.CurrentTimePosition := pctpOverItems;
    Planner.TimeLine.DisplayUnitType := pduMinute;
    Planner.TimeLine.DisplayUnit := 5;
    Planner.TimeLine.DisplayStart := 0;
    Planner.TimeLine.DisplayEnd := (MinsPerDay div Planner.TimeLine.DisplayUnit) - 1;
    TTMSFNCUtils.SetFontSize(Planner.ItemsAppearance.TitleFont, Planner.ScalePaintValue(14));
    TTMSFNCUtils.SetFontSize(Planner.PositionsAppearance.BottomFont, Planner.ScalePaintValue(14));
    TTMSFNCUtils.SetFontSize(Planner.PositionsAppearance.TopFont, Planner.ScalePaintValue(14));
  finally
    Planner.EndUpdate;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Planner.Visible := False;
  SetupPlanner;
  {$IFDEF WEBLIB}
  FRequest := TTMSFNCCloudBase.Create;
  FRequest.Request.Path := GuideFile;
  FRequest.ExecuteRequest(@GuideReceived);
  {$ELSE}
  if FileExists(DataFile(GuideFile)) then
    LoadGuide(TFile.ReadAllText(DataFile(GuideFile), TEncoding.UTF8))
  else
    StatusText.Text := 'The sample guide ' + GuideFile + ' is not in the folder of the demo.';
  {$ENDIF}
end;

{$IFDEF WEBLIB}
procedure TForm1.GuideReceived(const ARequestResult: TTMSFNCCloudBaseRequestResult);
begin
  if ARequestResult.ResultString = '' then
    StatusText.Text := 'The sample guide ' + GuideFile + ' could not be loaded.'
  else
    LoadGuide(ARequestResult.ResultString);
end;
{$ENDIF}

procedure TForm1.LoadGuide(const AJSON: string);
var
  o, ch, show: TJSONValue;
  channels, shows: TJSONArray;
  I, K: Integer;
  day, st, et: TDateTime;
  it: TTMSFNCPlannerItem;
begin
  o := TTMSFNCUtils.ParseJSON(AJSON);
  if not Assigned(o) then
    Exit;
  day := Int(Now);
  Planner.BeginUpdate;
  try
    channels := TTMSFNCUtils.GetJSONValue(o, 'data') as TJSONArray;
    Planner.Positions.Count := TTMSFNCUtils.GetJSONArraySize(channels);
    for I := 0 to TTMSFNCUtils.GetJSONArraySize(channels) - 1 do
    begin
      ch := TTMSFNCUtils.GetJSONArrayItem(channels, I);
      Planner.Resources.Add.Text := TTMSFNCUtils.GetJSONProp(ch, 'ch_name');
      ChannelCombo.Items.Add(TTMSFNCUtils.GetJSONProp(ch, 'ch_name'));
      shows := TTMSFNCUtils.GetJSONValue(ch, 'prog') as TJSONArray;
      for K := 0 to TTMSFNCUtils.GetJSONArraySize(shows) - 1 do
      begin
        show := TTMSFNCUtils.GetJSONArrayItem(shows, K);
        { s and e: minutes after midnight of the day the demo runs }
        st := day + StrToInt(TTMSFNCUtils.GetJSONProp(show, 's')) / MinsPerDay;
        et := day + StrToInt(TTMSFNCUtils.GetJSONProp(show, 'e')) / MinsPerDay;
        it := Planner.AddOrUpdateItem(st, et, TTMSFNCUtils.GetJSONProp(show, 'title'),
          TTMSFNCUtils.GetJSONProp(show, 'subgenre') + ' (' +
          GenreName(StrToInt(TTMSFNCUtils.GetJSONProp(show, 'g_id'))) + ')');
        it.Resource := I;
        it.Hint := it.Title + ' [' + FormatDateTime('hh:nn', st) + ' - ' + FormatDateTime('hh:nn', et) + ']';
        if (Now >= st) and (Now <= et) then
        begin
          it.Color := gcYellowgreen;
          it.FontColor := gcWhite;
          it.TitleFontColor := gcWhite;
        end;
      end;
    end;
  finally
    Planner.EndUpdate;
    o.Free;
  end;
  ChannelCombo.ItemIndex := 0;
  Planner.Visible := True;
  Planner.TimeLine.ViewStart := IncHour(Now, -2);
  StatusText.Text := IntToStr(Planner.Positions.Count) + ' channels loaded from ' + GuideFile + '.';
end;

procedure TForm1.ChannelComboChange(Sender: TObject);
var
  c: TTMSFNCPlannerCell;
begin
  if csLoading in ComponentState then
    Exit;
  if ChannelCombo.ItemIndex < 0 then
    Exit;
  c.Row := 0;
  c.Col := ChannelCombo.ItemIndex;
  Planner.Navigate(c, True, False, True);
  ShowLastAction('Channel: ' + ChannelCombo.Items[ChannelCombo.ItemIndex]);
end;

end.
