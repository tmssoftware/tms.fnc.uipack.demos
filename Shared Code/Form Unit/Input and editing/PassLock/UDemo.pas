unit UDemo;

{ TMS FNC UI Pack - PassLock

  A keypad lock with the code 1456: the settings switch its entry, length, OK and clear buttons, keyboard input and
  learn mode (enter a new code twice). The status bar turns green or red after a check. A pattern lock covers a page
  next to it: draw 1458 to unlock the page (its text shows only while unlocked), lock it again from the settings. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCPassLock,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCPassLock,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCPassLock,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    KeypadSettingsCaption: TTMSFNCHTMLText;
    ShowEntryCheck: TTMSFNCCheckBox;
    ShowLengthCheck: TTMSFNCCheckBox;
    ShowOkCheck: TTMSFNCCheckBox;
    ShowClearCheck: TTMSFNCCheckBox;
    KeyboardCheck: TTMSFNCCheckBox;
    LearnCheck: TTMSFNCCheckBox;
    ClearButton: TTMSFNCButton;
    PatternSettingsCaption: TTMSFNCHTMLText;
    LockButton: TTMSFNCButton;
    Columns: TTMSFNCPanel;
    KeypadGroup: TTMSFNCPanel;
    KeypadCaption: TTMSFNCHTMLText;
    CodeText: TTMSFNCHTMLText;
    EntryText: TTMSFNCHTMLText;
    StatusText: TTMSFNCHTMLText;
    StatusBar: TTMSFNCPanel;
    Keypad: TTMSFNCPassLock;
    PatternGroup: TTMSFNCPanel;
    PatternCaption: TTMSFNCHTMLText;
    PatternText: TTMSFNCHTMLText;
    LockedPage: TTMSFNCPanel;
    PageText: TTMSFNCHTMLText;
    PatternLock: TTMSFNCPassLock;
    procedure SettingChange(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure LockButtonClick(Sender: TObject);
    procedure KeypadBeforeDrawEntry(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AChecked: Boolean;
      var AAllow, ADefaultDraw: Boolean);
    procedure KeypadPasswordCheck(Sender: TObject; AEntry: string; var AMatch: Boolean);
    procedure KeypadLearnPassword(Sender: TObject; APassword: string);
    procedure KeypadConfirmPassword(Sender: TObject; AEntry: string; var AMatch: Boolean);
    procedure KeypadPasswordEntryChanged(Sender: TObject; APasswordEntry, AValue: string);
    procedure PatternLockPasswordCheck(Sender: TObject; AEntry: string; var AMatch: Boolean);
  private
    FChecked: Boolean;
    FCorrect: Boolean;
    procedure ShowStatus(const AText: string; AColor: TTMSFNCGraphicsColor);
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

{ demo-colors: the status bar and the entry marks of the keypad are the pass (lime), fail (tomato) and learn (yellow)
  feedback of the demo }

procedure TForm1.ShowStatus(const AText: string; AColor: TTMSFNCGraphicsColor);
begin
  StatusText.Text := 'Status: ' + AText;
  StatusBar.Fill.Kind := gfkSolid;
  StatusBar.Fill.Color := AColor;
  ShowLastAction(AText);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Keypad.Options.ShowEntry := ShowEntryCheck.Checked;
  Keypad.Options.ShowPasswordLength := ShowLengthCheck.Checked;
  Keypad.Options.ShowOKButton := ShowOkCheck.Checked;
  Keypad.Options.ShowClearEntryButton := ShowClearCheck.Checked;
  Keypad.Options.EnableKeyboardInput := KeyboardCheck.Checked;
  Keypad.Options.LearnMode := LearnCheck.Checked;
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  Keypad.ClearPasswordEntry;
end;

procedure TForm1.LockButtonClick(Sender: TObject);
begin
  PatternLock.ClearPasswordEntry;
  PatternLock.Visible := True;
  PageText.Visible := False;
  ShowLastAction('Page locked');
end;

procedure TForm1.KeypadBeforeDrawEntry(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AChecked: Boolean;
  var AAllow, ADefaultDraw: Boolean);
begin
  if not FChecked then
    Exit;
  if FCorrect then
    AGraphics.Fill.Color := gcLime
  else
    AGraphics.Stroke.Color := gcTomato;
end;

procedure TForm1.KeypadPasswordCheck(Sender: TObject; AEntry: string; var AMatch: Boolean);
begin
  FChecked := True;
  FCorrect := AMatch;
  if AMatch then
    ShowStatus('correct code', gcLime)
  else
    ShowStatus('wrong code', gcTomato);
end;

procedure TForm1.KeypadLearnPassword(Sender: TObject; APassword: string);
begin
  ShowStatus('enter the new code again to confirm', gcYellow);
end;

procedure TForm1.KeypadConfirmPassword(Sender: TObject; AEntry: string; var AMatch: Boolean);
begin
  if AMatch then
  begin
    CodeText.Text := 'Code: ' + AEntry;
    ShowStatus('new code set', gcLime);
  end
  else
    ShowStatus('not the same code', gcTomato);
end;

procedure TForm1.KeypadPasswordEntryChanged(Sender: TObject; APasswordEntry, AValue: string);
begin
  EntryText.Text := 'Entry: ' + Keypad.PasswordEntry;
  FChecked := False;
end;

procedure TForm1.PatternLockPasswordCheck(Sender: TObject; AEntry: string; var AMatch: Boolean);
begin
  if AMatch then
  begin
    PatternLock.Visible := False;
    PageText.Visible := True;
    ShowLastAction('Page unlocked');
  end;
end;

end.
