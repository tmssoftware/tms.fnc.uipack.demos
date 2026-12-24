unit UDemo;

{ TMS FNC UI Pack - Timeline custom drawing: project milestones

  demo-colors: Timeline (custom drawing: the timeline colours and the colours drawn in code are the subject)

  A vertical timeline with four milestones. OnUpdateIndicatorDisplay places their annotations to the left and right
  of the timeline in turn, OnBeforeDrawIndicatorAnnotation writes the HTML (name in the milestone's color, month),
  OnBeforeDrawIndicatorAnnotationLine draws the connection line in that color and OnAfterDrawIndicatorAnnotation draws
  a round picture from the bitmap container next to each annotation. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCBitmapContainer, VCL.TMSFNCCustomScrollControl,
  VCL.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCBitmapContainer, FMX.TMSFNCCustomScrollControl,
  FMX.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCBitmapContainer,
  WEBLib.TMSFNCCustomScrollControl, WEBLib.TMSFNCTimeline,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    DrawingCaption: TTMSFNCHTMLText;
    DrawingNote: TTMSFNCHTMLText;
    Timeline: TTMSFNCTimeline;
    Images: TTMSFNCBitmapContainer;
    procedure TimelineUpdateIndicatorDisplay(Sender: TObject; AIndicator: TTMSFNCTimelineIndicator;
      var AIndicatorDrawingParams: TTMSFNCTimelineIndicatorDrawingParams; var AAdd: Boolean);
    procedure TimelineBeforeDrawIndicatorAnnotation(Sender: TObject; AGraphics: TTMSFNCGraphics;
      AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineAnnotationDrawingParams;
      var AAllow, ADefaultDraw: Boolean);
    procedure TimelineAfterDrawIndicatorAnnotation(Sender: TObject; AGraphics: TTMSFNCGraphics;
      AIndicator: TTMSFNCTimelineIndicator; ADrawingParams: TTMSFNCTimelineAnnotationDrawingParams);
    procedure TimelineBeforeDrawIndicatorAnnotationLine(Sender: TObject; AGraphics: TTMSFNCGraphics;
      AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineAnnotationLineDrawingParams;
      var AAllow, ADefaultDraw: Boolean);
  private
    function IsMilestone(AIndicator: TTMSFNCTimelineIndicator): Boolean;
    function MilestoneColor(AIndicator: TTMSFNCTimelineIndicator): TTMSFNCGraphicsColor;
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
  { the milestones: indicators 1 to 4 (indicator 0 and the last one mark the start and the end) }
  MilestoneNames: array[0..3] of string = ('Planning', 'Early Birds', 'Stop Registrations', 'Training Days');
  MilestoneMonths: array[0..3] of string = ('November', 'May', 'August', 'September');
  MilestoneImages: array[0..3] of string = ('puzzle.png', 'bird.png', 'stop.png', 'user.png');
  { RGB }
  MilestoneColors: array[0..3] of Integer = ($00DBBB, $F7BE48, $FF5050, $2682FF);
  { the size of the round picture and the margin of its image }
  PictureSize = 68;
  PictureMargin = 14;
  { the space between an annotation and the timeline }
  AnnotationSpace = 40;

function TForm1.IsMilestone(AIndicator: TTMSFNCTimelineIndicator): Boolean;
begin
  Result := (AIndicator.Index >= 1) and (AIndicator.Index <= Length(MilestoneNames));
end;

function TForm1.MilestoneColor(AIndicator: TTMSFNCTimelineIndicator): TTMSFNCGraphicsColor;
var
  c: Integer;
begin
  c := MilestoneColors[AIndicator.Index - 1];
  Result := MakeGraphicsColor((c shr 16) and $FF, (c shr 8) and $FF, c and $FF);
end;

{ the annotations to the left (odd) and right (even) of the timeline }
procedure TForm1.TimelineUpdateIndicatorDisplay(Sender: TObject; AIndicator: TTMSFNCTimelineIndicator;
  var AIndicatorDrawingParams: TTMSFNCTimelineIndicatorDrawingParams; var AAdd: Boolean);
var
  t: Single;
begin
  if not IsMilestone(AIndicator) then
    Exit;
  t := AIndicatorDrawingParams.AnnotationDrawingParams.Rect.Top - 20;
  if Odd(AIndicator.Index) then
  begin
    AIndicatorDrawingParams.AnnotationDrawingParams.Rect := RectF(Timeline.WorkspaceRect.Left + 10, t,
      Timeline.TimelineRect.Left - 20, t + Timeline.DivisionSpace * 1.5);
    AIndicatorDrawingParams.AnnotationLineDrawingParams.StartPoint.X := Timeline.TimelineRect.Left;
    AIndicatorDrawingParams.AnnotationLineDrawingParams.EndPoint.X := AIndicatorDrawingParams.AnnotationDrawingParams.Rect.Right;
  end
  else
  begin
    AIndicatorDrawingParams.AnnotationDrawingParams.Rect := RectF(Timeline.TimelineRect.Right + 20, t,
      Timeline.WorkspaceRect.Right - 10, t + Timeline.DivisionSpace * 1.5);
    AIndicatorDrawingParams.AnnotationLineDrawingParams.StartPoint.X := Timeline.TimelineRect.Right;
    AIndicatorDrawingParams.AnnotationLineDrawingParams.EndPoint.X := AIndicatorDrawingParams.AnnotationDrawingParams.Rect.Left;
  end;
  AIndicatorDrawingParams.AnnotationDrawingParams.TextRect := AIndicatorDrawingParams.AnnotationDrawingParams.Rect;
end;

{ the HTML of an annotation: the name in the milestone's color, the month below }
procedure TForm1.TimelineBeforeDrawIndicatorAnnotation(Sender: TObject; AGraphics: TTMSFNCGraphics;
  AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineAnnotationDrawingParams;
  var AAllow, ADefaultDraw: Boolean);
var
  txt: string;
begin
  if not IsMilestone(AIndicator) then
    Exit;
  AGraphics.Fill.Kind := gfkNone;
  AGraphics.Stroke.Kind := gskNone;
  if Odd(AIndicator.Index) then
  begin
    txt := '<P align="right">';
    ADrawingParams.Rect.Right := ADrawingParams.Rect.Right - AnnotationSpace;
    ADrawingParams.TextRect.Right := ADrawingParams.Rect.Right - AnnotationSpace;
  end
  else
  begin
    txt := '<P align="left">';
    ADrawingParams.Rect.Left := ADrawingParams.Rect.Left + AnnotationSpace;
    ADrawingParams.TextRect.Left := ADrawingParams.Rect.Left + AnnotationSpace;
  end;
  ADrawingParams.Text := txt + '<FONT size="20" color="' + TTMSFNCGraphics.ColorToHTML(MilestoneColor(AIndicator)) + '"><B>'
    + MilestoneNames[AIndicator.Index - 1] + '</FONT><br><FONT size="16" color="'
    + TTMSFNCGraphics.ColorToHTML(Timeline.Appearance.DefaultAnnotationAppearance.Font.Color) + '">'
    + MilestoneMonths[AIndicator.Index - 1] + '</FONT></B><br>';
end;

{ a round picture next to each annotation, on the far side from the timeline }
procedure TForm1.TimelineAfterDrawIndicatorAnnotation(Sender: TObject; AGraphics: TTMSFNCGraphics;
  AIndicator: TTMSFNCTimelineIndicator; ADrawingParams: TTMSFNCTimelineAnnotationDrawingParams);
var
  r: TRectF;
begin
  if not IsMilestone(AIndicator) then
    Exit;
  if Odd(AIndicator.Index) then
    r := RectF(ADrawingParams.TextRect.Right + 10, ADrawingParams.Rect.Top, ADrawingParams.TextRect.Right + 10 + PictureSize,
      ADrawingParams.Rect.Top + PictureSize)
  else
    r := RectF(ADrawingParams.TextRect.Left - 10 - PictureSize, ADrawingParams.Rect.Top, ADrawingParams.TextRect.Left - 10,
      ADrawingParams.Rect.Top + PictureSize);
  AGraphics.Fill.Color := gcWhite;
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Stroke.Color := MilestoneColor(AIndicator);
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Width := 2;
  AGraphics.DrawEllipse(r);
  r := RectF(r.Left + PictureMargin, r.Top + PictureMargin, r.Right - PictureMargin, r.Bottom - PictureMargin);
  AGraphics.DrawBitmap(r, Images.FindBitmap(MilestoneImages[AIndicator.Index - 1]));
end;

{ the connection line in the milestone's color }
procedure TForm1.TimelineBeforeDrawIndicatorAnnotationLine(Sender: TObject; AGraphics: TTMSFNCGraphics;
  AIndicator: TTMSFNCTimelineIndicator; var ADrawingParams: TTMSFNCTimelineAnnotationLineDrawingParams;
  var AAllow, ADefaultDraw: Boolean);
begin
  if not IsMilestone(AIndicator) then
    Exit;
  AGraphics.Stroke.Color := MilestoneColor(AIndicator);
  AGraphics.Stroke.Width := 2;
end;

end.
