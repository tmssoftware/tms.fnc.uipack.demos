unit UDemo;

{ TMS FNC UI Pack - Touch Keyboard

  An on-screen keyboard that types into the control with the focus: QWERTY, AZERTY, QWERTZ, DVORAK, a numeric
  pad and a phone layout, with the caps and AltGr keys highlighted and the keys scaling with the control.
  The pop-up keyboard appears on request below the form and closes by itself; the Modern look follows the
  theme. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCEdit,
  VCL.TMSFNCMemo, VCL.TMSFNCTouchKeyboard,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCEdit,
  FMX.TMSFNCMemo, FMX.TMSFNCTouchKeyboard,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCEdit, WEBLib.TMSFNCMemo, WEBLib.TMSFNCTouchKeyboard,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LayoutCaption: TTMSFNCHTMLText;
    QwertyRadio: TTMSFNCRadioButton;
    AzertyRadio: TTMSFNCRadioButton;
    QwertzRadio: TTMSFNCRadioButton;
    DvorakRadio: TTMSFNCRadioButton;
    NumericRadio: TTMSFNCRadioButton;
    PhoneRadio: TTMSFNCRadioButton;
    OptionsCaption: TTMSFNCHTMLText;
    CapsCheck: TTMSFNCCheckBox;
    ZoomCheck: TTMSFNCCheckBox;
    PopupCaption: TTMSFNCHTMLText;
    PopupButton: TTMSFNCButton;
    PopupNote: TTMSFNCHTMLText;
    KeyCaption: TTMSFNCHTMLText;
    KeyText: TTMSFNCHTMLText;
    KeysCard: TTMSFNCPanel;
    FieldsColumn: TTMSFNCPanel;
    NameCaption: TTMSFNCHTMLText;
    NameEdit: TTMSFNCEdit;
    AmountCaption: TTMSFNCHTMLText;
    AmountEdit: TTMSFNCEdit;
    NotesCaption: TTMSFNCHTMLText;
    NotesMemo: TTMSFNCMemo;
    Keyboard: TTMSFNCTouchKeyboard;
    KeyboardPopup: TTMSFNCPopupTouchKeyboard;
    procedure SettingChange(Sender: TObject);
    procedure KeyClick(Sender: TObject; AIndex: Integer);
    procedure PopupButtonClick(Sender: TObject);
    procedure PopupClosed(Sender: TObject);
    procedure AmountEnter(Sender: TObject);
  protected
    procedure DoShow; override;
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
  CheckedText: array[Boolean] of string = ('unchecked', 'checked');
  { the Tag of a layout radio button is its index here }
  Types: array[0..5] of TTMSFNCKeyboardType = (ktQWERTY, ktAZERTY, ktQWERTZ, ktDVORAK, ktNUMERIC, ktCELLPHONE);

procedure TForm1.DoShow;
begin
  inherited;
  SettingChange(nil);
end;

{ the keyboard takes the checked layout and the options; Sender is nil when the form shows }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
begin
  if csLoading in ComponentState then
    Exit;
  Keyboard.BeginUpdate;
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TTMSFNCRadioButton) and TTMSFNCRadioButton(Components[I]).Checked then
      Keyboard.KeyboardType := Types[TTMSFNCRadioButton(Components[I]).Tag];
  if CapsCheck.Checked then
  begin
    Keyboard.HighlightCaps := gcNull;
    Keyboard.HighlightAltGr := gcNull;
  end
  else
  begin
    { demo-colors: the highlight off is the key colour itself (gcNull means the theme's accent) }
    Keyboard.HighlightCaps := Keyboard.Fill.Color;
    Keyboard.HighlightAltGr := Keyboard.Fill.Color;
  end;
  Keyboard.AllowAutoZoom := ZoomCheck.Checked;
  Keyboard.EndUpdate;
  if ZoomCheck.Checked then
    Keyboard.AutoZoom;
  if Sender is TTMSFNCRadioButton then
  begin
    if TTMSFNCRadioButton(Sender).Checked then
      ShowLastAction('Layout: ' + TTMSFNCRadioButton(Sender).Text);
  end
  else if Sender is TTMSFNCCheckBox then
    ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + CheckedText[TTMSFNCCheckBox(Sender).Checked]);
end;

procedure TForm1.KeyClick(Sender: TObject; AIndex: Integer);
var
  k: TTMSFNCTouchKeyItem;
begin
  k := Keyboard.Keys[AIndex];
  if k.Caption <> '' then
    KeyText.Text := 'Key <b>' + k.Caption + '</b> (index ' + IntToStr(AIndex) + ')'
  else
    KeyText.Text := 'Key index ' + IntToStr(AIndex);
  ShowLastAction(KeyText.Text);
end;

procedure TForm1.PopupButtonClick(Sender: TObject);
begin
  NameEdit.SetFocus;
  KeyboardPopup.KeyboardType := ktQWERTY;
  KeyboardPopup.ShowKeyboard;
  ShowLastAction('Pop-up keyboard shown');
end;

procedure TForm1.PopupClosed(Sender: TObject);
begin
  KeyText.Text := 'The pop-up keyboard closed.';
  ShowLastAction(KeyText.Text);
end;

procedure TForm1.AmountEnter(Sender: TObject);
begin
  KeyboardPopup.KeyboardType := ktNUMERIC;
  KeyboardPopup.ShowKeyboard;
end;

end.
