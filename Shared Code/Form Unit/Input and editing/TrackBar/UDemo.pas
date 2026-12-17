unit UDemo;

{ TMS FNC UI Pack - TrackBar and RangeSlider

  A track bar picks one value, a range slider picks a range. Both come as a standard control and with an image skin;
  the settings switch the tick mark values, the orientation, the buttons or the track label, the step and the tick mark
  division of the standard controls. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCTrackBar, VCL.TMSFNCRangeSlider,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCTrackBar, FMX.TMSFNCRangeSlider,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TrackSettingsCaption: TTMSFNCHTMLText;
    TrackTickLabelsCheck: TTMSFNCCheckBox;
    TrackHorizontalCheck: TTMSFNCCheckBox;
    TrackButtonsCheck: TTMSFNCCheckBox;
    TrackStepCombo: TTMSFNCComboBox;
    TrackTicksCombo: TTMSFNCComboBox;
    RangeSettingsCaption: TTMSFNCHTMLText;
    RangeTickLabelsCheck: TTMSFNCCheckBox;
    RangeHorizontalCheck: TTMSFNCCheckBox;
    RangeTrackLabelCheck: TTMSFNCCheckBox;
    RangeStepCombo: TTMSFNCComboBox;
    RangeTicksCombo: TTMSFNCComboBox;
    Columns: TTMSFNCPanel;
    TrackGroup: TTMSFNCPanel;
    TrackCaption: TTMSFNCHTMLText;
    TrackValue: TTMSFNCHTMLText;
    SkinTrackLabel: TTMSFNCHTMLText;
    SkinTrackBar: TTMSFNCTrackBar;
    TrackLabel: TTMSFNCHTMLText;
    TrackBar: TTMSFNCTrackBar;
    RangeGroup: TTMSFNCPanel;
    RangeCaption: TTMSFNCHTMLText;
    RangeValue: TTMSFNCHTMLText;
    SkinRangeLabel: TTMSFNCHTMLText;
    SkinRangeSlider: TTMSFNCRangeSlider;
    RangeLabel: TTMSFNCHTMLText;
    RangeSlider: TTMSFNCRangeSlider;
    procedure SettingChange(Sender: TObject);
    procedure TrackBarValueChanged(Sender: TObject; AValue: Single);
    procedure RangeSliderValueChanged(Sender: TObject; AValue: Single; ALeft: Boolean);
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

const
  Orientations: array[Boolean] of TTMSFNCCustomTrackBarOrientation = (tboVertical, tboHorizontal);
  ButtonShapes: array[Boolean] of TTMSFNCTrackBarAppearanceButtonShape = (bsNoButton, bsRounded);
  TrackLabelPositions: array[Boolean] of TTMSFNCCustomTrackBarTrackLabelPosition = (tlpNone, tlpTopCenter);

{ every setting applies the whole settings panel to the two standard controls }
procedure TForm1.SettingChange(Sender: TObject);
begin
  TrackBar.Appearance.TickMarkLabel := TrackTickLabelsCheck.Checked;
  TrackBar.Appearance.Orientation := Orientations[TrackHorizontalCheck.Checked];
  TrackBar.Appearance.ButtonShape := ButtonShapes[TrackButtonsCheck.Checked];
  TrackBar.Interaction.Frequency := TrackStepCombo.ItemIndex + 1;
  TrackBar.Appearance.TickMarkDivision := 5 * (TrackTicksCombo.ItemIndex + 1);

  RangeSlider.Appearance.TickMarkLabel := RangeTickLabelsCheck.Checked;
  RangeSlider.Appearance.Orientation := Orientations[RangeHorizontalCheck.Checked];
  RangeSlider.Appearance.TrackLabelPosition := TrackLabelPositions[RangeTrackLabelCheck.Checked];
  RangeSlider.Interaction.Frequency := RangeStepCombo.ItemIndex + 1;
  RangeSlider.Appearance.TickMarkDivision := 5 * (RangeTicksCombo.ItemIndex + 1);
end;

procedure TForm1.TrackBarValueChanged(Sender: TObject; AValue: Single);
begin
  TrackValue.Text := Format('Selected value: %g', [AValue]);
  ShowLastAction(TrackValue.Text);
end;

procedure TForm1.RangeSliderValueChanged(Sender: TObject; AValue: Single; ALeft: Boolean);
var
  s: TTMSFNCRangeSlider;
begin
  s := Sender as TTMSFNCRangeSlider;
  RangeValue.Text := Format('Selected from %g to %g', [s.ValueLeft, s.ValueRight]);
  ShowLastAction(RangeValue.Text);
end;

end.
