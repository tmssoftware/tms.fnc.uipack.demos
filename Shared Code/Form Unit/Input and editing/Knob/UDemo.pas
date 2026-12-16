unit UDemo;

{ TMS FNC UI Pack - Knob

  Channel 3 of the mixer in studio A: volume, gain and balance from the centre, the room temperature with one decimal
  and a unit, and a compact row of effect sends. The settings change the pointer, the drag mode and the scale of every
  knob. Turn a knob with the mouse, the mouse wheel or the arrow keys; a double click resets it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCSegmentedControl,
  VCL.TMSFNCKnob,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCSegmentedControl,
  FMX.TMSFNCKnob,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCKnob,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PointerCaption: TTMSFNCHTMLText;
    PointerSegmented: TTMSFNCSegmentedControl;
    DragCaption: TTMSFNCHTMLText;
    RotaryRadio: TTMSFNCRadioButton;
    VerticalRadio: TTMSFNCRadioButton;
    ScaleCaption: TTMSFNCHTMLText;
    TicksCheck: TTMSFNCCheckBox;
    LabelsCheck: TTMSFNCCheckBox;
    ValueCheck: TTMSFNCCheckBox;
    ReadOnlyCheck: TTMSFNCCheckBox;
    ResetButton: TTMSFNCButton;
    MixerPanel: TTMSFNCPanel;
    MixerHeader: TTMSFNCPanel;
    MixerChannel: TTMSFNCHTMLText;
    MixerCaption: TTMSFNCHTMLText;
    MainRow: TTMSFNCPanel;
    VolumeGroup: TTMSFNCPanel;
    VolumeKnob: TTMSFNCKnob;
    VolumeName: TTMSFNCHTMLText;
    VolumeRange: TTMSFNCHTMLText;
    GainGroup: TTMSFNCPanel;
    GainKnob: TTMSFNCKnob;
    GainName: TTMSFNCHTMLText;
    GainRange: TTMSFNCHTMLText;
    BalanceGroup: TTMSFNCPanel;
    BalanceKnob: TTMSFNCKnob;
    BalanceName: TTMSFNCHTMLText;
    BalanceRange: TTMSFNCHTMLText;
    RoomGroup: TTMSFNCPanel;
    RoomKnob: TTMSFNCKnob;
    RoomName: TTMSFNCHTMLText;
    RoomRange: TTMSFNCHTMLText;
    EffectsHeader: TTMSFNCPanel;
    EffectsSend: TTMSFNCHTMLText;
    EffectsCaption: TTMSFNCHTMLText;
    EffectsRow: TTMSFNCPanel;
    ReverbGroup: TTMSFNCPanel;
    ReverbKnob: TTMSFNCKnob;
    ReverbName: TTMSFNCHTMLText;
    DelayGroup: TTMSFNCPanel;
    DelayKnob: TTMSFNCKnob;
    DelayName: TTMSFNCHTMLText;
    ChorusGroup: TTMSFNCPanel;
    ChorusKnob: TTMSFNCKnob;
    ChorusName: TTMSFNCHTMLText;
    FlangerGroup: TTMSFNCPanel;
    FlangerKnob: TTMSFNCKnob;
    FlangerName: TTMSFNCHTMLText;
    HintText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure KnobChange(Sender: TObject);
    procedure GainValueText(Sender: TObject; AValue: Double; var AText: string);
    procedure BalanceValueText(Sender: TObject; AValue: Double; var AText: string);
  private
    function SettingText(Sender: TObject): string;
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

{ every knob of the form takes the settings; the segments of PointerSegmented are in the order of
  TTMSFNCKnobPointerStyle }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
  k: TTMSFNCKnob;
begin
  if (csLoading in ComponentState) or (PointerSegmented.ItemIndex < 0) then
    Exit;
  for I := 0 to ComponentCount - 1 do
  begin
    if not (Components[I] is TTMSFNCKnob) then
      Continue;
    k := TTMSFNCKnob(Components[I]);
    k.BeginUpdate;
    k.PointerStyle := TTMSFNCKnobPointerStyle(PointerSegmented.ItemIndex);
    if VerticalRadio.Checked then
      k.DragMode := kdmVertical
    else
      k.DragMode := kdmRotary;
    k.ShowTicks := TicksCheck.Checked;
    k.ShowLabels := LabelsCheck.Checked;
    k.ShowValue := ValueCheck.Checked;
    k.ReadOnly := ReadOnlyCheck.Checked;
    k.EndUpdate;
  end;
  { a radio button that is switched off reports the change too: the one switched on says it }
  if not ((Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked) then
    ShowLastAction(SettingText(Sender));
end;

function TForm1.SettingText(Sender: TObject): string;
begin
  if Sender = PointerSegmented then
    Result := 'Pointer: ' + PointerSegmented.Items[PointerSegmented.ItemIndex].Text
  else if Sender = RotaryRadio then
    Result := 'Drag mode: rotary'
  else if Sender = VerticalRadio then
    Result := 'Drag mode: vertical'
  else if Sender is TTMSFNCCheckBox then
    Result := TTMSFNCCheckBox(Sender).Text + ': ' + OnOff[TTMSFNCCheckBox(Sender).Checked]
  else
    Result := '';
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TTMSFNCKnob then
      TTMSFNCKnob(Components[I]).Value := TTMSFNCKnob(Components[I]).ResetValue;
  ShowLastAction('Reset all: every knob at its first value');
end;

{ the knob's hint is its name }
procedure TForm1.KnobChange(Sender: TObject);
var
  k: TTMSFNCKnob;
begin
  if csLoading in ComponentState then
    Exit;
  k := Sender as TTMSFNCKnob;
  ShowLastAction(k.Hint + ': ' + k.ValueText(k.Value));
end;

{ a gain above 0 dB with its sign }
procedure TForm1.GainValueText(Sender: TObject; AValue: Double; var AText: string);
begin
  if AValue > 0 then
    AText := '+' + AText;
end;

{ the balance as the side it leans to: L 10, C, R 25 }
procedure TForm1.BalanceValueText(Sender: TObject; AValue: Double; var AText: string);
begin
  if Round(AValue) < 0 then
    AText := 'L ' + IntToStr(-Round(AValue))
  else if Round(AValue) > 0 then
    AText := 'R ' + IntToStr(Round(AValue))
  else
    AText := 'C';
end;

end.
