unit UDemo;

{ TMS FNC UI Pack - Progress bar and rating

  A short survey of four ratings: half stars, whole stars, a bar of 20 blocks that shows its value and a five-star
  rating that refuses a value below 3 in OnValueChange. Every rated question adds its share to the progress bar; a full
  bar enables Submit, which shows a waiting indicator while the survey is "sent". Start over clears the survey. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCPanel,
  VCL.TMSFNCCustomControl, VCL.TMSFNCProgressBar, VCL.TMSFNCWaitingIndicator,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCPanel,
  FMX.TMSFNCCustomControl, FMX.TMSFNCProgressBar, FMX.TMSFNCWaitingIndicator,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCPanel,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCWaitingIndicator,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SurveyCaption: TTMSFNCHTMLText;
    SurveyNote: TTMSFNCHTMLText;
    RatingsCaption: TTMSFNCHTMLText;
    RatingsNote: TTMSFNCHTMLText;
    StartOverButton: TTMSFNCButton;
    SurveyTitle: TTMSFNCHTMLText;
    QualityLabel: TTMSFNCHTMLText;
    QualityRating: TTMSFNCRating;
    RangeLabel: TTMSFNCHTMLText;
    RangeRating: TTMSFNCRating;
    SupportLabel: TTMSFNCHTMLText;
    SupportRating: TTMSFNCRating;
    OverallLabel: TTMSFNCHTMLText;
    OverallRating: TTMSFNCRating;
    ProgressLabel: TTMSFNCHTMLText;
    ProgressBar: TTMSFNCProgressBar;
    ButtonRow: TTMSFNCPanel;
    SubmitButton: TTMSFNCButton;
    SendingIndicator: TTMSFNCWaitingIndicator;
    SubmitTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure RatingValueChanged(Sender: TObject; AValue: Single);
    procedure OverallRatingValueChange(Sender: TObject; AValue: Single; var AAllow: Boolean);
    procedure SubmitButtonClick(Sender: TObject);
    procedure SubmitTimerTimer(Sender: TObject);
    procedure StartOverButtonClick(Sender: TObject);
  private
    FClearing: Boolean;
    procedure ClearSurvey;
    procedure UpdateProgress;
    function QuestionOf(ARating: TObject): string;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  ClearSurvey;
end;

{ every rating back to 0, also the one that refuses a value below 3 }
procedure TForm1.ClearSurvey;
begin
  FClearing := True;
  try
    QualityRating.Value := 0;
    RangeRating.Value := 0;
    SupportRating.Value := 0;
    OverallRating.Value := 0;
  finally
    FClearing := False;
  end;
  UpdateProgress;
end;

{ a rated question adds its share: 20 + 30 + 20 + 30 makes the full bar }
procedure TForm1.UpdateProgress;
var
  v: Single;
begin
  v := 0;
  if QualityRating.Value > 0 then
    v := v + 20;
  if RangeRating.Value > 0 then
    v := v + 30;
  if SupportRating.Value > 0 then
    v := v + 20;
  if OverallRating.Value > 0 then
    v := v + 30;
  ProgressBar.Layout.ShowValue := v > 0;
  ProgressBar.Value := v;
  SubmitButton.Enabled := (v >= ProgressBar.Maximum) and not SubmitTimer.Enabled;
end;

function TForm1.QuestionOf(ARating: TObject): string;
begin
  if ARating = QualityRating then
    Result := QualityLabel.Text
  else if ARating = RangeRating then
    Result := RangeLabel.Text
  else if ARating = SupportRating then
    Result := SupportLabel.Text
  else
    Result := OverallLabel.Text;
end;

procedure TForm1.RatingValueChanged(Sender: TObject; AValue: Single);
begin
  if FClearing then
    Exit;
  UpdateProgress;
  ShowLastAction(Format('%s: %g', [QuestionOf(Sender), AValue]));
end;

procedure TForm1.OverallRatingValueChange(Sender: TObject; AValue: Single; var AAllow: Boolean);
begin
  AAllow := FClearing or (AValue >= 3);
  if not AAllow then
    ShowLastAction(Format('%g refused: the overall rating is 3 or more', [AValue]));
end;

procedure TForm1.SubmitButtonClick(Sender: TObject);
begin
  SubmitButton.Enabled := False;
  SendingIndicator.Active := True;
  SubmitTimer.Enabled := True;
  ShowLastAction('Sending the survey...');
end;

procedure TForm1.SubmitTimerTimer(Sender: TObject);
begin
  SubmitTimer.Enabled := False;
  SendingIndicator.Active := False;
  ShowLastAction('Survey sent, thank you');
  ClearSurvey;
end;

procedure TForm1.StartOverButtonClick(Sender: TObject);
begin
  ClearSurvey;
  ShowLastAction('Survey cleared');
end;

end.
