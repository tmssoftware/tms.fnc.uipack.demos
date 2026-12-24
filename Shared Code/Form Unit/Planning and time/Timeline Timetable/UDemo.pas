unit UDemo;

{ TMS FNC UI Pack - Timeline Timetable

  demo-colors: Timeline (custom drawing: the timeline colours and the colours drawn in code are the subject)

  A conference day: the sessions are records of a TClientDataSet (fields, adapter mapping and timeline look set up
  in the designer), read by TTMSFNCTimelineDatabaseAdapter. OnFieldsToSection puts a session in the row of its room
  and keeps its type; OnBeforeDrawSection and OnAfterDrawSection draw the session cards with a coloured bar and their
  times, OnAfterDraw the room labels and the day title. FMX only. }

interface

uses
  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.DateUtils, FMX.Types, FMX.Controls,
  FMX.Forms, Data.DB, Datasnap.DBClient,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCHTMLText, FMX.TMSFNCCustomScrollControl,
  FMX.TMSFNCTimeline, FMX.TMSFNCTimelineDatabaseAdapter,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DataCaption: TTMSFNCHTMLText;
    DataNote: TTMSFNCHTMLText;
    LegendCaption: TTMSFNCHTMLText;
    LegendNote: TTMSFNCHTMLText;
    Timeline: TTMSFNCTimeline;
    Adapter: TTMSFNCTimelineDatabaseAdapter;
    Timetable: TClientDataSet;
    TimetableSource: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure AdapterFieldsToSection(Sender: TObject; AFields: TFields; ASection: TTMSFNCTimelineSection;
      var ADefaultSet: TTMSFNCTimelineDatabaseAdapterSectionFieldsParams);
    procedure TimelineAfterDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF);
    procedure TimelineBeforeDrawSection(Sender: TObject; AGraphics: TTMSFNCGraphics; ASection: TTMSFNCTimelineSection;
      var ADrawingParams: TTMSFNCTimelineSectionDrawingParams; var AAllow, ADefaultDraw: Boolean);
    procedure TimelineAfterDrawSection(Sender: TObject; AGraphics: TTMSFNCGraphics; ASection: TTMSFNCTimelineSection;
      ADrawingParams: TTMSFNCTimelineSectionDrawingParams);
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}

type
  TSession = record
    StartHour, StartMinute, EndHour, EndMinute, Room, Kind: Integer;
    Title: string;
  end;

const
  { the type of a session: 0 a plenary, -1 a talk, 1 the community event (drawn yellow) }
  SocialEvent = 1;
  Sessions: array[0..10] of TSession = (
    (StartHour: 9; StartMinute: 0; EndHour: 10; EndMinute: 0; Room: 1; Kind: 0; Title: 'Let''s install: Smart Setup'),
    (StartHour: 10; StartMinute: 15; EndHour: 11; EndMinute: 15; Room: 1; Kind: -1; Title: 'Flexcel as reporting engine'),
    (StartHour: 10; StartMinute: 15; EndHour: 11; EndMinute: 15; Room: 2; Kind: -1; Title: 'Using TMS XData, TMS Sphinx and more'),
    (StartHour: 11; StartMinute: 45; EndHour: 12; EndMinute: 45; Room: 1; Kind: -1; Title: 'Project Management via Delphi'),
    (StartHour: 11; StartMinute: 45; EndHour: 12; EndMinute: 45; Room: 2; Kind: -1; Title: 'The Latest TMS BIZ developments'),
    (StartHour: 14; StartMinute: 0; EndHour: 15; EndMinute: 0; Room: 1; Kind: -1; Title: 'StellarDS.io API'),
    (StartHour: 14; StartMinute: 0; EndHour: 15; EndMinute: 0; Room: 2; Kind: -1; Title: 'TMS WEB Core integrations in Delphi'),
    (StartHour: 15; StartMinute: 15; EndHour: 16; EndMinute: 15; Room: 1; Kind: -1; Title: 'Consuming StellarDS.io from Delphi apps'),
    (StartHour: 15; StartMinute: 15; EndHour: 16; EndMinute: 15; Room: 2; Kind: -1; Title: 'Signing PDF'),
    (StartHour: 16; StartMinute: 30; EndHour: 17; EndMinute: 30; Room: 1; Kind: 0; Title: 'Roundtable: TMS Focus & Directions'),
    (StartHour: 18; StartMinute: 30; EndHour: 20; EndMinute: 0; Room: 1; Kind: SocialEvent; Title: 'Community Event'));
  { the colours of room 1, room 2 and the community event }
  Room1Color = $FF52BCF9;
  Room2Color = $FFFF006E;
  SocialColor = $FFF9DF6B;

{ a colour with the given alpha ($00..$FF) }
function WithAlpha(AColor: TTMSFNCGraphicsColor; AAlpha: Byte): TTMSFNCGraphicsColor;
begin
  Result := (AColor and $00FFFFFF) or (Cardinal(AAlpha) shl 24);
end;

function SessionColor(ASection: TTMSFNCTimelineSection): TTMSFNCGraphicsColor;
begin
  if ASection.DataInteger = SocialEvent then
    Result := SocialColor
  else if ASection.Row = 0 then
    Result := Room1Color
  else
    Result := Room2Color;
end;

procedure TForm1.FormCreate(Sender: TObject);
const
  Day: array[0..2] of Word = (2024, 9, 26);
var
  I: Integer;
begin
  Timetable.CreateDataSet;
  for I := 0 to Length(Sessions) - 1 do
  begin
    Timetable.Append;
    Timetable.FieldByName('Id').AsString := IntToStr(I + 1);
    Timetable.FieldByName('Start').AsDateTime := EncodeDateTime(Day[0], Day[1], Day[2], Sessions[I].StartHour,
      Sessions[I].StartMinute, 0, 0);
    Timetable.FieldByName('End').AsDateTime := EncodeDateTime(Day[0], Day[1], Day[2], Sessions[I].EndHour,
      Sessions[I].EndMinute, 0, 0);
    Timetable.FieldByName('Title').AsString := Sessions[I].Title;
    Timetable.FieldByName('Room').AsInteger := Sessions[I].Room;
    Timetable.FieldByName('Type').AsInteger := Sessions[I].Kind;
    Timetable.Post;
  end;
  Timeline.Sections.Clear;
  Adapter.Active := True;
  Timeline.Range.MinimumDate := EncodeDateTime(Day[0], Day[1], Day[2], 8, 30, 0, 0);
  Timeline.Range.MaximumDate := EncodeDateTime(Day[0], Day[1], Day[2], 20, 0, 0, 0);
end;

procedure TForm1.AdapterFieldsToSection(Sender: TObject; AFields: TFields; ASection: TTMSFNCTimelineSection;
  var ADefaultSet: TTMSFNCTimelineDatabaseAdapterSectionFieldsParams);
begin
  ASection.Fixed := True;
  ASection.Row := AFields.FieldByName('Room').AsInteger - 1;
  ASection.DataInteger := AFields.FieldByName('Type').AsInteger;
end;

procedure TForm1.TimelineAfterDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF);
var
  r, tlr: TRectF;
begin
  { the room labels left of the rows and the title of the day above the timeline }
  tlr := Timeline.TimelineRect;
  AGraphics.Font.Size := 20;
  AGraphics.Font.Style := [TFontStyle.fsBold];
  AGraphics.Font.Color := WithAlpha(Room1Color, $70);
  r := RectF(4, tlr.Top + 8, tlr.Left - 4, tlr.Top + ((tlr.Bottom - tlr.Top) / 2) - 8);
  AGraphics.DrawText(r, 'ROOM 1', False, gtaCenter, gtaCenter, gttNone, -90);
  AGraphics.Font.Color := WithAlpha(Room2Color, $70);
  r := RectF(4, tlr.Top + ((tlr.Bottom - tlr.Top) / 2) - 8, tlr.Left - 4, tlr.Bottom - 8);
  AGraphics.DrawText(r, 'ROOM 2', False, gtaCenter, gtaCenter, gttNone, -90);
  AGraphics.Font.Size := 26;
  AGraphics.Font.Color := gcWhite;
  r := RectF(0, 8, Timeline.Width, tlr.Top - 8);
  AGraphics.DrawText(r, 'TMS Day 1', False, gtaCenter, gtaCenter);
end;

procedure TForm1.TimelineBeforeDrawSection(Sender: TObject; AGraphics: TTMSFNCGraphics;
  ASection: TTMSFNCTimelineSection; var ADrawingParams: TTMSFNCTimelineSectionDrawingParams;
  var AAllow, ADefaultDraw: Boolean);
begin
  { a card with room for the coloured bar; a selected session fills with its colour }
  InflateRectEx(ADrawingParams.DrawRect, -2, -2);
  InflateRectEx(ADrawingParams.TextRect, -2, -2);
  ADrawingParams.TextRect.Left := ADrawingParams.TextRect.Left + 8;
  ADrawingParams.WordWrap := True;
  if ADrawingParams.Selected then
  begin
    AGraphics.Fill.Color := SessionColor(ASection);
    AGraphics.Stroke.Color := WithAlpha(SessionColor(ASection), $70);
  end;
end;

procedure TForm1.TimelineAfterDrawSection(Sender: TObject; AGraphics: TTMSFNCGraphics;
  ASection: TTMSFNCTimelineSection; ADrawingParams: TTMSFNCTimelineSectionDrawingParams);
var
  r: TRectF;
begin
  { the coloured bar on the left and the times of the session }
  if not ASection.Selected then
  begin
    AGraphics.Fill.Color := WithAlpha(SessionColor(ASection), $AA);
    r := ADrawingParams.DrawRect;
    r.Right := r.Left + 8;
    AGraphics.DrawRoundRectangle(r, ADrawingParams.Rounding, ADrawingParams.RoundedCorners - [gcTopRight, gcBottomRight]);
  end;
  AGraphics.Font.Style := [];
  AGraphics.DrawText(ADrawingParams.TextRect, Timeline.GetValueText(ASection.StartTimelineValue) + ' - ' +
    Timeline.GetValueText(ASection.EndTimelineValue), True, gtaLeading, gtaLeading, gttNone);
end;

end.
