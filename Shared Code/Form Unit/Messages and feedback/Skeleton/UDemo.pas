unit UDemo;

{ TMS FNC UI Pack - Skeleton

  Placeholders shown while content loads: the text, circle, rectangle, card and list presets and a custom layout of
  shapes, animated with a shimmer or a pulse. The "Content loaded" check box replaces the loading card by the loaded card, as
  an application does when its data arrives. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCSkeleton, VCL.TMSFNCCardPanel, VCL.TMSFNCStackPanel,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCSkeleton, FMX.TMSFNCCardPanel, FMX.TMSFNCStackPanel,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCSkeleton,
  WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCStackPanel,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    AnimationCaption: TTMSFNCHTMLText;
    NoneRadio: TTMSFNCRadioButton;
    ShimmerRadio: TTMSFNCRadioButton;
    PulseRadio: TTMSFNCRadioButton;
    ActiveCheck: TTMSFNCCheckBox;
    MotionCheck: TTMSFNCCheckBox;
    MotionNote: TTMSFNCHTMLText;
    CardCaption: TTMSFNCHTMLText;
    LoadedCheck: TTMSFNCCheckBox;
    CardNote: TTMSFNCHTMLText;
    PresetsRowCaption: TTMSFNCHTMLText;
    PresetsRow: TTMSFNCStackPanel;
    TextSkeleton: TTMSFNCSkeleton;
    CircleSkeleton: TTMSFNCSkeleton;
    RectangleSkeleton: TTMSFNCSkeleton;
    ListSkeleton: TTMSFNCSkeleton;
    CustomRowCaption: TTMSFNCHTMLText;
    CustomRow: TTMSFNCStackPanel;
    CustomSkeleton: TTMSFNCSkeleton;
    CardRowCaption: TTMSFNCHTMLText;
    CardRow: TTMSFNCStackPanel;
    LoadingCard: TTMSFNCSkeleton;
    LoadedCard: TTMSFNCCardPanel;
    LoadedText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    FSkeletons: array[0..5] of TTMSFNCSkeleton;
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

procedure TForm1.DoShow;
begin
  inherited;
  FSkeletons[0] := TextSkeleton;
  FSkeletons[1] := CircleSkeleton;
  FSkeletons[2] := RectangleSkeleton;
  FSkeletons[3] := ListSkeleton;
  FSkeletons[4] := CustomSkeleton;
  FSkeletons[5] := LoadingCard;
  SettingChange(nil);
end;

{ every skeleton of the page takes the animation settings; the loaded card replaces the loading card }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
  an: TTMSFNCSkeletonAnimation;
begin
  if not Assigned(FSkeletons[0]) then
    Exit;
  if ShimmerRadio.Checked then
    an := skaShimmer
  else if PulseRadio.Checked then
    an := skaPulse
  else
    an := skaNone;
  for I := 0 to High(FSkeletons) do
  begin
    FSkeletons[I].BeginUpdate;
    FSkeletons[I].Animation := an;
    FSkeletons[I].Active := ActiveCheck.Checked;
    FSkeletons[I].RespectReducedMotion := MotionCheck.Checked;
    FSkeletons[I].EndUpdate;
  end;
  LoadingCard.Visible := not LoadedCheck.Checked;
  LoadedCard.Visible := LoadedCheck.Checked;
end;

end.
