unit UDemo;

{ TMS FNC UI Pack - MaskEdit

  Fields with an input mask: a phone number, a date, an IBAN, a postal code, a time and a product key. The mask
  uses the EditMask syntax of the VCL (0 digit, 9 optional digit, L letter, A letter or digit, > upper case, !
  leading blanks). A field left incomplete shows the error state; OnValidate can set the state from the
  application's own rules. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCMaskEdit,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCMaskEdit,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCMaskEdit,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    MaskCaption: TTMSFNCHTMLText;
    FocusedRadio: TTMSFNCRadioButton;
    AlwaysRadio: TTMSFNCRadioButton;
    ClearCheck: TTMSFNCCheckBox;
    FillButton: TTMSFNCButton;
    ClearButton: TTMSFNCButton;
    ValuesCaption: TTMSFNCHTMLText;
    ValuesText: TTMSFNCHTMLText;
    FieldsCard: TTMSFNCPanel;
    LeftColumn: TTMSFNCPanel;
    PhoneCaption: TTMSFNCHTMLText;
    PhoneEdit: TTMSFNCMaskEdit;
    DateCaption: TTMSFNCHTMLText;
    DateEdit: TTMSFNCMaskEdit;
    IbanCaption: TTMSFNCHTMLText;
    IbanEdit: TTMSFNCMaskEdit;
    RightColumn: TTMSFNCPanel;
    PostalCaption: TTMSFNCHTMLText;
    PostalEdit: TTMSFNCMaskEdit;
    StartTimeCaption: TTMSFNCHTMLText;
    StartTimeEdit: TTMSFNCMaskEdit;
    ProductKeyCaption: TTMSFNCHTMLText;
    ProductKeyEdit: TTMSFNCMaskEdit;
    LicenceCaption: TTMSFNCHTMLText;
    LicenceEdit: TTMSFNCMaskEdit;
    HintText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure DateValidate(Sender: TObject; const AText: string; AComplete: Boolean; var AState: TTMSFNCValidationState);
    procedure FillButtonClick(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
  private
    procedure UpdateValues;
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
  OnOff: array[Boolean] of string = ('off', 'on');

procedure TForm1.DoShow;
begin
  inherited;
  UpdateValues;
end;

{ every field of the form takes the settings }
procedure TForm1.SettingChange(Sender: TObject);
var
  I: Integer;
  e: TTMSFNCMaskEdit;
begin
  if csLoading in ComponentState then
    Exit;
  for I := 0 to ComponentCount - 1 do
  begin
    if not (Components[I] is TTMSFNCMaskEdit) then
      Continue;
    e := TTMSFNCMaskEdit(Components[I]);
    if AlwaysRadio.Checked then
      e.MaskVisibility := memvAlways
    else
      e.MaskVisibility := memvFocused;
    e.ShowClearButton := ClearCheck.Checked and not e.ReadOnly;
  end;
  if Sender = ClearCheck then
    ShowLastAction('Clear button: ' + OnOff[ClearCheck.Checked])
  else if (Sender as TTMSFNCRadioButton).Checked then
    ShowLastAction('Mask characters: ' + (Sender as TTMSFNCRadioButton).Text);
end;

procedure TForm1.EditChange(Sender: TObject);
begin
  UpdateValues;
end;

procedure TForm1.DateValidate(Sender: TObject; const AText: string; AComplete: Boolean; var AState: TTMSFNCValidationState);
var
  d: TDateTime;
  fs: TFormatSettings;
begin
  { a complete date that lies in the past is valid, any other complete text is an error }
  if not AComplete then
    Exit;
  fs := TFormatSettings.Create;
  fs.DateSeparator := '/';
  fs.ShortDateFormat := 'dd/mm/yyyy';
  if TryStrToDate(AText, d, fs) and (d < Date) then
    AState := vlsValid
  else
    AState := vlsError;
end;

procedure TForm1.FillButtonClick(Sender: TObject);
begin
  PhoneEdit.Text := '5551234567';
  DateEdit.Text := '07112001';
  IbanEdit.Text := 'NL91ABNA0417164300';
  PostalEdit.Text := '1234AB';
  StartTimeEdit.Text := '0930';
  ShowLastAction('Sample values filled in');
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TTMSFNCMaskEdit) and not TTMSFNCMaskEdit(Components[I]).ReadOnly then
      TTMSFNCMaskEdit(Components[I]).Text := '';
  ShowLastAction('All fields cleared');
end;

{ Text is the value without the mask literals, as an application stores it }
procedure TForm1.UpdateValues;
begin
  ValuesText.Text := '<b>' + PhoneEdit.Text + '</b><br><b>' + DateEdit.Text + '</b><br><b>' + IbanEdit.Text +
    '</b><br><b>' + PostalEdit.Text + '</b><br><b>' + StartTimeEdit.Text + '</b><br><b>' + ProductKeyEdit.Text +
    '</b><br><b>' + LicenceEdit.Text + '</b>';
end;

end.
