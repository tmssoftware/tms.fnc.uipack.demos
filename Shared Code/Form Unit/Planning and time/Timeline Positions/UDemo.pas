unit UDemo;

{ TMS FNC UI Pack - Timeline positions

  demo-colors: HorizontalTimeline, VerticalTimeline (the coloured timelines, sections and annotations are the subject)

  Two timelines with the same indicators and sections, one horizontal, one vertical. Each setting in the panel applies
  to both: where the line runs, where the divisions sit and how their text is turned, where the annotations of the
  indicators go and how the texts of annotations and sections are aligned and turned. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCPanel,
  VCL.TMSFNCComboBox, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomScrollControl, VCL.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCPanel,
  FMX.TMSFNCComboBox, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomScrollControl, FMX.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCComboBox, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomScrollControl, WEBLib.TMSFNCTimeline,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TimelineCaption: TTMSFNCHTMLText;
    AnnotationCaption: TTMSFNCHTMLText;
    TimelinePositionRow: TTMSFNCPanel;
    TimelinePositionLabel: TTMSFNCHTMLText;
    TimelinePositionCombo: TTMSFNCComboBox;
    DivisionPositionRow: TTMSFNCPanel;
    DivisionPositionLabel: TTMSFNCHTMLText;
    DivisionPositionCombo: TTMSFNCComboBox;
    DivisionTextRow: TTMSFNCPanel;
    DivisionTextLabel: TTMSFNCHTMLText;
    DivisionTextCombo: TTMSFNCComboBox;
    DivisionAngleRow: TTMSFNCPanel;
    DivisionAngleLabel: TTMSFNCHTMLText;
    DivisionAngleCombo: TTMSFNCComboBox;
    AnnotationPositionRow: TTMSFNCPanel;
    AnnotationPositionLabel: TTMSFNCHTMLText;
    AnnotationPositionCombo: TTMSFNCComboBox;
    AnnotationAlignRow: TTMSFNCPanel;
    AnnotationAlignLabel: TTMSFNCHTMLText;
    AnnotationAlignCombo: TTMSFNCComboBox;
    TextHorizontalRow: TTMSFNCPanel;
    TextHorizontalLabel: TTMSFNCHTMLText;
    TextHorizontalCombo: TTMSFNCComboBox;
    TextVerticalRow: TTMSFNCPanel;
    TextVerticalLabel: TTMSFNCHTMLText;
    TextVerticalCombo: TTMSFNCComboBox;
    TextAngleRow: TTMSFNCPanel;
    TextAngleLabel: TTMSFNCHTMLText;
    TextAngleCombo: TTMSFNCComboBox;
    HorizontalTimeline: TTMSFNCTimeline;
    VerticalTimeline: TTMSFNCTimeline;
    procedure SettingChange(Sender: TObject);
  private
    procedure ApplySetting(ATimeline: TTMSFNCTimeline; ASetting: TObject);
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

function TextAlignOf(AIndex: Integer): TTMSFNCGraphicsTextAlign;
begin
  case AIndex of
    0: Result := gtaLeading;
    2: Result := gtaTrailing;
  else
    Result := gtaCenter;
  end;
end;

function PositionOf(AIndex: Integer): TTMSFNCTimelinePosition;
begin
  case AIndex of
    0: Result := tlpTopLeft;
    2: Result := tlpBottomRight;
  else
    Result := tlpMiddle;
  end;
end;

function AnnotationPositionOf(AIndex: Integer): TTMSFNCTimelineAnnotationPosition;
begin
  case AIndex of
    1: Result := tlapMiddle;
    2: Result := tlapBottomRight;
  else
    Result := tlapTopLeft;
  end;
end;

function OrientationOf(AIndex: Integer): TTMSFNCTimelineTextOrientation;
begin
  case AIndex of
    1: Result := tltoUpsideDown;
    2: Result := tltoLeft;
    3: Result := tltoRight;
  else
    Result := tltoHorizontal;
  end;
end;

procedure TForm1.ApplySetting(ATimeline: TTMSFNCTimeline; ASetting: TObject);
var
  I: Integer;
begin
  if ASetting = TimelinePositionCombo then
    ATimeline.Layout.Position := PositionOf(TimelinePositionCombo.ItemIndex)
  else if ASetting = DivisionPositionCombo then
    ATimeline.Division.Position := PositionOf(DivisionPositionCombo.ItemIndex)
  else if ASetting = DivisionTextCombo then
    ATimeline.Division.TextPosition := TextAlignOf(DivisionTextCombo.ItemIndex)
  else if ASetting = DivisionAngleCombo then
    ATimeline.Division.TextOrientation := OrientationOf(DivisionAngleCombo.ItemIndex)
  else
  begin
    for I := 0 to ATimeline.Indicators.Count - 1 do
    begin
      if ASetting = AnnotationPositionCombo then
        ATimeline.Indicators[I].Annotation.Position := AnnotationPositionOf(AnnotationPositionCombo.ItemIndex)
      else if ASetting = AnnotationAlignCombo then
        ATimeline.Indicators[I].Annotation.Appearance.Alignment := TextAlignOf(AnnotationAlignCombo.ItemIndex)
      else if ASetting = TextHorizontalCombo then
        ATimeline.Indicators[I].Annotation.Appearance.TextHorizontalAlign := TextAlignOf(TextHorizontalCombo.ItemIndex)
      else if ASetting = TextVerticalCombo then
        ATimeline.Indicators[I].Annotation.Appearance.TextVerticalAlign := TextAlignOf(TextVerticalCombo.ItemIndex)
      else if ASetting = TextAngleCombo then
        ATimeline.Indicators[I].Annotation.Appearance.TextOrientation := OrientationOf(TextAngleCombo.ItemIndex);
    end;

    for I := 0 to ATimeline.Sections.Count - 1 do
    begin
      if ASetting = TextHorizontalCombo then
        ATimeline.Sections[I].Appearance.TextHorizontalAlign := TextAlignOf(TextHorizontalCombo.ItemIndex)
      else if ASetting = TextVerticalCombo then
        ATimeline.Sections[I].Appearance.TextVerticalAlign := TextAlignOf(TextVerticalCombo.ItemIndex)
      else if ASetting = TextAngleCombo then
        ATimeline.Sections[I].Appearance.TextOrientation := OrientationOf(TextAngleCombo.ItemIndex);
    end;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  combo: TTMSFNCComboBox;
begin
  if csLoading in ComponentState then
    Exit;
  ApplySetting(HorizontalTimeline, Sender);
  ApplySetting(VerticalTimeline, Sender);
  { each combo box has its label in the same row: TextAngleCombo, TextAngleLabel }
  combo := Sender as TTMSFNCComboBox;
  ShowLastAction((FindComponent(StringReplace(combo.Name, 'Combo', 'Label', [])) as TTMSFNCHTMLText).Text + ': ' +
    combo.Text);
end;

end.
