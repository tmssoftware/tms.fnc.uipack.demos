unit UDemo;

{ TMS FNC UI Pack - HotSpotImage

  A quiz on a map of Europe: every country is a hot spot with the flag of the country as its hover texture. Start asks
  for the country of a capital; a wrong click costs half a point and after the second one the right country turns red.
  The hot spot editor draws, moves and names the hot spots at run time. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCCustomControl, VCL.TMSFNCHotSpotImage, VCL.TMSFNCHotSpotImageEditor,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCCustomControl, FMX.TMSFNCHotSpotImage, FMX.TMSFNCHotSpotImageEditor,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCHotSpotImage, WEBLib.TMSFNCHotSpotImageEditor,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    QuizCaption: TTMSFNCHTMLText;
    StartButton: TTMSFNCButton;
    HintCheck: TTMSFNCCheckBox;
    EditButton: TTMSFNCButton;
    ScoreCaption: TTMSFNCHTMLText;
    ScoreText: TTMSFNCHTMLText;
    QuestionCaption: TTMSFNCHTMLText;
    QuestionText: TTMSFNCHTMLText;
    AnswerCaption: TTMSFNCHTMLText;
    AnswerText: TTMSFNCHTMLText;
    HelpCaption: TTMSFNCHTMLText;
    HelpText: TTMSFNCHTMLText;
    Map: TTMSFNCHotSpotImage;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure MapSelectedHotSpotChange(Sender: TObject; AIndex: Integer; var Allow: Boolean);
    procedure MapSelectedHotSpotChanged(Sender: TObject; AIndex: Integer);
  private
    FEditor: TTMSFNCHotSpotImageEditor;
    FCities, FCountries: TArray<string>;
    FIndex: Integer;
    FScore, FPoint: Single;
    FPlaying: Boolean;
    procedure NewGame;
    procedure NextCapital;
    procedure Answer(AColor: TTMSFNCGraphicsColor; const AText: string);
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
var
  i: Integer;
begin
  QuestionText.Text := 'Click Start to test your knowledge of the capitals of Europe.';
  for i := 0 to Map.HotSpots.Count - 1 do
    Map.HotSpots[i].Appearance.SelectedFill.Kind := gfkTexture;
end;

{ the flag of a country as hover texture, or a plain colour }
procedure TForm1.SettingChange(Sender: TObject);
var
  i: Integer;
begin
  for i := 0 to Map.HotSpots.Count - 1 do
    if HintCheck.Checked then
      Map.HotSpots[i].Appearance.HoverFill.Kind := gfkTexture
    else
    begin
      Map.HotSpots[i].Appearance.HoverFill.Kind := gfkSolid;
      Map.HotSpots[i].Appearance.HoverFill.Color := gcLavender;
    end;
end;

procedure TForm1.StartButtonClick(Sender: TObject);
var
  i: Integer;
begin
  FPlaying := not FPlaying;
  for i := 0 to Map.HotSpots.Count - 1 do
  begin
    Map.HotSpots[i].Selected := False;
    if FPlaying then
      Map.HotSpots[i].Appearance.SelectedFill.Kind := gfkSolid
    else
      Map.HotSpots[i].Appearance.SelectedFill.Kind := gfkTexture;
  end;
  if FPlaying then
  begin
    StartButton.Text := 'Stop';
    Map.SelectedHotSpot := -1;
    NewGame;
    NextCapital;
  end
  else
  begin
    StartButton.Text := 'Start';
    QuestionText.Text := 'Hover, press and select the countries to see their states.';
  end;
end;

procedure TForm1.NewGame;
begin
  FCities := ['Brussels', 'Paris', 'Madrid', 'Tallinn', 'Reykjavik', 'Budapest', 'Berlin', 'Dublin', 'Rome', 'Helsinki'];
  FCountries := ['Belgium', 'France', 'Spain', 'Estonia', 'Iceland', 'Hungary', 'Germany', 'Ireland', 'Italy', 'Finland'];
  AnswerText.Text := '';
  FScore := 0;
  ScoreText.Text := '0/10';
  Map.Invalidate;
end;

procedure TForm1.NextCapital;
begin
  FPoint := 1;
  if Length(FCities) > 0 then
  begin
    FIndex := Random(Length(FCities));
    QuestionText.Text := 'Of which country is <b>' + FCities[FIndex] + '</b> the capital?';
  end
  else
  begin
    QuestionText.Text := Format('Your final score is %s/10. Click Stop and Start to play again.', [FScore.ToString]);
    AnswerText.Text := '';
  end;
end;

procedure TForm1.Answer(AColor: TTMSFNCGraphicsColor; const AText: string);
begin
  AnswerText.Font.Color := AColor;
  AnswerText.Text := AText;
end;

{ while playing, a click selects a country that is not selected yet }
procedure TForm1.MapSelectedHotSpotChange(Sender: TObject; AIndex: Integer; var Allow: Boolean);
begin
  if FPlaying then
    Allow := (AIndex >= 0) and not Map.HotSpots[AIndex].Selected;
end;

procedure TForm1.MapSelectedHotSpotChanged(Sender: TObject; AIndex: Integer);
var
  clicked: string;
  right: Integer;
begin
  if not FPlaying or (Length(FCountries) = 0) or (AIndex < 0) then
    Exit;
  clicked := Map.HotSpots[AIndex].Name;
  if clicked = FCountries[FIndex] then
  begin
    FScore := FScore + FPoint;
    ScoreText.Text := FScore.ToString + '/10';
    Answer(gcGreen, Format('%s is the capital of %s (%s)', [FCities[FIndex], clicked, FPoint.ToString]));
  end
  else
  begin
    Map.HotSpots[AIndex].Selected := False;
    FPoint := FPoint - 0.5;
    if FPoint > 0 then
    begin
      Answer(gcOrange, Format('%s is not the capital of %s (%s)', [FCities[FIndex], clicked, FPoint.ToString]));
      Exit;
    end;
    right := Map.GetHotSpotIndexByName(FCountries[FIndex]);
    if right >= 0 then
    begin
      Map.HotSpots[right].Appearance.SelectedFill.Color := gcTomato;
      Map.HotSpots[right].Selected := True;
    end;
    Answer(gcRed, Format('%s is not the capital of %s but of %s', [FCities[FIndex], clicked, FCountries[FIndex]]));
  end;
  Delete(FCities, FIndex, 1);
  Delete(FCountries, FIndex, 1);
  NextCapital;
end;

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  if FPlaying then
    StartButtonClick(Self);
  if not Assigned(FEditor) then
    FEditor := TTMSFNCHotSpotImageEditor.Create(Self);
  {$IFDEF WEBLIB}
  FEditor.HotSpotImage := Map;
  FEditor.Execute;
  {$ELSE}
  EditButton.Enabled := False;  // one editor at a time
  try
    FEditor.ExecuteModal(Map);
  finally
    EditButton.Enabled := True;
  end;
  {$ENDIF}
end;

end.
