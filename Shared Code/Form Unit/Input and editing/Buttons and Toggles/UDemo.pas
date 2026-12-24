unit UDemo;

{ TMS FNC UI Pack - Buttons and Toggles

  The notification settings of a workspace, made of the controls every form has: switches for the channels, check
  boxes for the topics, radio buttons for the digest and buttons with a primary default button, each row with a
  disabled control or the setting that disables it. Switch the theme in the header and the look of every control
  changes with it; switch the theme manager off to see every control in its own Look, Modern or Classic. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCLooks,
  VCL.TMSFNCTheme, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCRadioButton, VCL.TMSFNCSwitch,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCLooks,
  FMX.TMSFNCTheme, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCRadioButton, FMX.TMSFNCSwitch,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCSwitch,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ThemeCaption: TTMSFNCHTMLText;
    ThemedCheck: TTMSFNCCheckBox;
    ThemedNote: TTMSFNCHTMLText;
    LookCaption: TTMSFNCHTMLText;
    ModernRadio: TTMSFNCRadioButton;
    ClassicRadio: TTMSFNCRadioButton;
    StateCaption: TTMSFNCHTMLText;
    EnabledCheck: TTMSFNCCheckBox;
    CardPanel: TTMSFNCPanel;
    CardHeader: TTMSFNCPanel;
    CardOwner: TTMSFNCHTMLText;
    CardCaption: TTMSFNCHTMLText;
    ChannelsHeader: TTMSFNCPanel;
    ChannelsClass: TTMSFNCHTMLText;
    ChannelsCaption: TTMSFNCHTMLText;
    ChannelsRow: TTMSFNCPanel;
    EmailGroup: TTMSFNCPanel;
    EmailSwitch: TTMSFNCSwitch;
    EmailLabel: TTMSFNCHTMLText;
    PushGroup: TTMSFNCPanel;
    PushSwitch: TTMSFNCSwitch;
    PushLabel: TTMSFNCHTMLText;
    TextGroup: TTMSFNCPanel;
    TextSwitch: TTMSFNCSwitch;
    TextLabel: TTMSFNCHTMLText;
    TopicsHeader: TTMSFNCPanel;
    TopicsClass: TTMSFNCHTMLText;
    TopicsCaption: TTMSFNCHTMLText;
    TopicsRow: TTMSFNCPanel;
    AlertsCheck: TTMSFNCCheckBox;
    NewsCheck: TTMSFNCCheckBox;
    SummaryCheck: TTMSFNCCheckBox;
    DigestHeader: TTMSFNCPanel;
    DigestClass: TTMSFNCHTMLText;
    DigestCaption: TTMSFNCHTMLText;
    DigestRow: TTMSFNCPanel;
    DailyRadio: TTMSFNCRadioButton;
    WeeklyRadio: TTMSFNCRadioButton;
    MonthlyRadio: TTMSFNCRadioButton;
    ActionsHeader: TTMSFNCPanel;
    ActionsClass: TTMSFNCHTMLText;
    ActionsCaption: TTMSFNCHTMLText;
    ActionsRow: TTMSFNCPanel;
    SaveButton: TTMSFNCButton;
    CancelButton: TTMSFNCButton;
    OptionsButton: TTMSFNCButton;
    TestButton: TTMSFNCButton;
    HintText: TTMSFNCHTMLText;
    procedure ThemedCheckChange(Sender: TObject);
    procedure LookRadioChange(Sender: TObject);
    procedure EnabledCheckChange(Sender: TObject);
    procedure ButtonClick(Sender: TObject);
    procedure ToggleChange(Sender: TObject);
  private
    { what the theme manager had before the theme was switched off }
    FTheme: string;
    FFollowSystem: Boolean;
    procedure ApplyLook;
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
  CheckedText: array[Boolean] of string = ('unchecked', 'checked');

{ a manager that follows the system applies Fluent when it has no theme, so it stops following as well }
procedure TForm1.ThemedCheckChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if ThemedCheck.Checked then
  begin
    ThemeManager.Theme := FTheme;
    ThemeManager.FollowSystem := FFollowSystem;
  end
  else
  begin
    FTheme := ThemeManager.Theme;
    FFollowSystem := ThemeManager.FollowSystem;
    ThemeManager.FollowSystem := False;
    ThemeManager.Theme := '';
  end;
  ApplyLook;
  ThemeModeSelector.Enabled := ThemedCheck.Checked;
  ThemeFamilyButton.Enabled := ThemedCheck.Checked;
  ShowLastAction('Theme manager: ' + OnOff[ThemedCheck.Checked]);
end;

procedure TForm1.LookRadioChange(Sender: TObject);
begin
  if (csLoading in ComponentState) or not (Sender as TTMSFNCRadioButton).Checked then
    Exit;
  ApplyLook;
  ShowLastAction('Look without a theme: ' + TTMSFNCRadioButton(Sender).Text);
end;

{ the Look of the buttons and the switches; on WEB a button is the browser's own and has no Look }
procedure TForm1.ApplyLook;
var
  look: TTMSFNCControlLook;
begin
  if ClassicRadio.Checked then
    look := lkClassic
  else
    look := lkModern;
  {$IFNDEF WEBLIB}
  SaveButton.Look := look;
  CancelButton.Look := look;
  OptionsButton.Look := look;
  TestButton.Look := look;
  {$ENDIF}
  EmailSwitch.Look := look;
  PushSwitch.Look := look;
  TextSwitch.Look := look;
end;

{ the text message switch and the test button stay disabled: they show the disabled state next to the others }
procedure TForm1.EnabledCheckChange(Sender: TObject);
var
  enable: Boolean;
begin
  if csLoading in ComponentState then
    Exit;
  enable := EnabledCheck.Checked;
  EmailSwitch.Enabled := enable;
  PushSwitch.Enabled := enable;
  AlertsCheck.Enabled := enable;
  NewsCheck.Enabled := enable;
  SummaryCheck.Enabled := enable;
  DailyRadio.Enabled := enable;
  WeeklyRadio.Enabled := enable;
  MonthlyRadio.Enabled := enable;
  SaveButton.Enabled := enable;
  CancelButton.Enabled := enable;
  OptionsButton.Enabled := enable;
  ShowLastAction('Controls enabled: ' + OnOff[enable]);
end;

procedure TForm1.ButtonClick(Sender: TObject);
begin
  ShowLastAction('Button ' + (Sender as TTMSFNCButton).Text);
end;

{ a switch has no text: its hint is its name; a radio button that is switched off reports the change too, the one
  switched on says it }
procedure TForm1.ToggleChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if Sender is TTMSFNCSwitch then
    ShowLastAction(TTMSFNCSwitch(Sender).Hint + ': ' + OnOff[TTMSFNCSwitch(Sender).Checked])
  else if Sender is TTMSFNCCheckBox then
    ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + CheckedText[TTMSFNCCheckBox(Sender).Checked])
  else if (Sender is TTMSFNCRadioButton) and TTMSFNCRadioButton(Sender).Checked then
    ShowLastAction('Digest: ' + TTMSFNCRadioButton(Sender).Text);
end;

end.
