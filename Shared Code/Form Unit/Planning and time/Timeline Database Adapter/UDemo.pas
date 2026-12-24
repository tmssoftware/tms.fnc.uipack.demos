unit UDemo;

{ TMS FNC UI Pack - Timeline Database Adapter

  demo-colors: the section colours (Color field of HistoryData, DefaultSectionAppearance) are the subject

  Periods (sections: a start and an end year) and events (indicators: the same start and end year) of history in a
  TClientDataSet behind the timeline through TTMSFNCTimelineDatabaseAdapter. The dataset, its fields and the
  adapter's field mapping are set up in the designer; OnFieldsToSection gives each section the colour of its Color
  field, OnSectionRead and OnIndicatorRead make them fixed. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms, Data.DB, Datasnap.DBClient,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCustomScrollControl,
  VCL.TMSFNCTimeline, VCL.TMSFNCTimelineDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  Datasnap.DBClient,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCustomScrollControl,
  FMX.TMSFNCTimeline, FMX.TMSFNCTimelineDatabaseAdapter,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    ConnectButton: TTMSFNCButton;
    DataNote: TTMSFNCHTMLText;
    Timeline: TTMSFNCTimeline;
    Adapter: TTMSFNCTimelineDatabaseAdapter;
    HistoryData: TClientDataSet;
    HistorySource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure ConnectButtonClick(Sender: TObject);
    procedure AdapterFieldsToSection(Sender: TObject; AFields: TFields; ASection: TTMSFNCTimelineSection;
      var ADefaultSet: TTMSFNCTimelineDatabaseAdapterSectionFieldsParams);
    procedure AdapterSectionRead(Sender: TObject; ASection: TTMSFNCTimelineSection);
    procedure AdapterIndicatorRead(Sender: TObject; AIndicator: TTMSFNCTimelineIndicator);
    procedure TimelineBeforeDrawIndicator(Sender: TObject; AGraphics: TTMSFNCGraphics;
      AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineIndicatorDrawingParams;
      var AAllow, ADefaultDraw: Boolean);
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

type
  THistoryRecord = record
    StartYear, EndYear: Integer;
    Text: string;
    Color: TTMSFNCGraphicsColor;
  end;

const
  { periods (a colour) and events (the same start and end year, no colour) }
  History: array[0..8] of THistoryRecord = (
    (StartYear: 410; EndYear: 1066; Text: 'Anglo-Saxons'; Color: gcLightgoldenrodyellow),
    (StartYear: 793; EndYear: 1066; Text: 'Vikings'; Color: gcLightcoral),
    (StartYear: 1485; EndYear: 1603; Text: 'The Tudors'; Color: gcLavender),
    (StartYear: 1789; EndYear: 1945; Text: 'Late Modern Period'; Color: gcLightseagreen),
    (StartYear: 1837; EndYear: 1901; Text: 'The Victorians'; Color: gcLightgreen),
    (StartYear: 1492; EndYear: 1492; Text: 'Columbus discovers America'; Color: 0),
    (StartYear: 1969; EndYear: 1969; Text: 'First Man on Moon'; Color: 0),
    (StartYear: 1776; EndYear: 1776; Text: 'USA Independence Day'; Color: 0),
    (StartYear: 1302; EndYear: 1302; Text: 'Battle of the Golden Spurs'; Color: 0));

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  HistoryData.CreateDataSet;
  for I := 0 to Length(History) - 1 do
  begin
    HistoryData.Append;
    HistoryData.FieldByName('Id').AsString := IntToStr(I + 1);
    HistoryData.FieldByName('Start').AsInteger := History[I].StartYear;
    HistoryData.FieldByName('End').AsInteger := History[I].EndYear;
    HistoryData.FieldByName('Text').AsString := History[I].Text;
    HistoryData.FieldByName('Color').AsLongWord := History[I].Color;
    HistoryData.Post;
  end;
  Timeline.Adapter := Adapter;
  Adapter.Active := True;
end;

procedure TForm1.ConnectButtonClick(Sender: TObject);
begin
  Adapter.Active := not Adapter.Active;
  if Adapter.Active then
  begin
    ConnectButton.Text := 'Disconnect';
    ShowLastAction('Connected: the sections and indicators are loaded from the dataset');
  end
  else
  begin
    ConnectButton.Text := 'Connect';
    ShowLastAction('Disconnected');
  end;
end;

procedure TForm1.AdapterFieldsToSection(Sender: TObject; AFields: TFields; ASection: TTMSFNCTimelineSection;
  var ADefaultSet: TTMSFNCTimelineDatabaseAdapterSectionFieldsParams);
var
  c: TTMSFNCGraphicsColor;
begin
  c := AFields.FieldByName('Color').AsLongWord;
  if c <> 0 then
    ASection.Appearance.Fill.Color := c
  else
    ASection.Appearance.Fill.Color := Timeline.Appearance.DefaultSectionAppearance.Fill.Color;
  { dark text on the light section colours, also in a dark theme (the default text colour follows the theme) }
  ASection.Appearance.Font.Color := MakeGraphicsColor(40, 40, 40);
  ASection.Appearance.HoverFont.Color := MakeGraphicsColor(40, 40, 40);
  ASection.Appearance.SelectedFont.Color := MakeGraphicsColor(40, 40, 40);
end;

procedure TForm1.AdapterSectionRead(Sender: TObject; ASection: TTMSFNCTimelineSection);
begin
  ASection.Fixed := True;
  ASection.Selectable := False;
end;

procedure TForm1.AdapterIndicatorRead(Sender: TObject; AIndicator: TTMSFNCTimelineIndicator);
begin
  AIndicator.Fixed := True;
end;

procedure TForm1.TimelineBeforeDrawIndicator(Sender: TObject; AGraphics: TTMSFNCGraphics;
  AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineIndicatorDrawingParams;
  var AAllow, ADefaultDraw: Boolean);
var
  r: TRectF;
begin
  { a line over the height of the timeline at the event's year }
  r := RectF(ADrawingParams.CenterPosition.X - 2, Timeline.TimelineRect.Top, ADrawingParams.CenterPosition.X + 2,
    Timeline.TimelineRect.Bottom);
  AGraphics.DrawRectangle(r);
end;

end.
