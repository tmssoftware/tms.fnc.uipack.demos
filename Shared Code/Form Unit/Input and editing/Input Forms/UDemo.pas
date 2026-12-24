unit UDemo;

{ TMS FNC UI Pack - Input Forms

  One form with every FNC input: edits with a clear button, a lookup that completes while typing and a password
  reveal, a mask edit, an IP edit, a directory edit (desktop), a number box with currency and limits, a spin edit, a knob, a
  tag edit with suggestions, a label edit, a switch, a radio group and a check group. Validate checks the
  values and marks the fields; the options on the left switch the clear buttons, the reveal and read only for
  the whole form. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCScrollBox, VCL.TMSFNCEdit,
  VCL.TMSFNCMaskEdit, VCL.TMSFNCNumberBox, VCL.TMSFNCTagEdit, VCL.TMSFNCKnob, VCL.TMSFNCIPEdit,
  VCL.TMSFNCLabelEdit, VCL.TMSFNCSpinEdit, VCL.TMSFNCSwitch, VCL.TMSFNCDirectoryEdit, VCL.TMSFNCCheckGroup,
  VCL.TMSFNCRadioGroup,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCScrollBox, FMX.TMSFNCEdit,
  FMX.TMSFNCMaskEdit, FMX.TMSFNCNumberBox, FMX.TMSFNCTagEdit, FMX.TMSFNCKnob, FMX.TMSFNCIPEdit,
  FMX.TMSFNCLabelEdit, FMX.TMSFNCSpinEdit, FMX.TMSFNCSwitch, FMX.TMSFNCDirectoryEdit, FMX.TMSFNCCheckGroup,
  FMX.TMSFNCRadioGroup,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCScrollBox, WEBLib.TMSFNCEdit, WEBLib.TMSFNCMaskEdit, WEBLib.TMSFNCNumberBox,
  WEBLib.TMSFNCTagEdit, WEBLib.TMSFNCKnob, WEBLib.TMSFNCIPEdit, WEBLib.TMSFNCLabelEdit, WEBLib.TMSFNCSpinEdit,
  WEBLib.TMSFNCSwitch, WEBLib.TMSFNCCheckGroup, WEBLib.TMSFNCRadioGroup,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    EditsCaption: TTMSFNCHTMLText;
    ClearCheck: TTMSFNCCheckBox;
    RevealCheck: TTMSFNCCheckBox;
    ContainsCheck: TTMSFNCCheckBox;
    FormCaption: TTMSFNCHTMLText;
    ReadOnlyCheck: TTMSFNCCheckBox;
    ValidateButton: TTMSFNCButton;
    ResetButton: TTMSFNCButton;
    ValidateNote: TTMSFNCHTMLText;
    ResultCaption: TTMSFNCHTMLText;
    StatusText: TTMSFNCHTMLText;
    FormCard: TTMSFNCPanel;
    FormBox: TTMSFNCScrollBox;
    LeftColumn: TTMSFNCPanel;
    NameCaption: TTMSFNCHTMLText;
    NameEdit: TTMSFNCEdit;
    MailCaption: TTMSFNCHTMLText;
    MailEdit: TTMSFNCEdit;
    DepartmentCaption: TTMSFNCHTMLText;
    DepartmentEdit: TTMSFNCEdit;
    PasswordCaption: TTMSFNCHTMLText;
    PasswordEdit: TTMSFNCEdit;
    PhoneCaption: TTMSFNCHTMLText;
    PhoneEdit: TTMSFNCMaskEdit;
    AddressCaption: TTMSFNCHTMLText;
    AddressEdit: TTMSFNCIPEdit;
    FolderCaption: TTMSFNCHTMLText;
    RightColumn: TTMSFNCPanel;
    SalaryCaption: TTMSFNCHTMLText;
    SalaryBox: TTMSFNCNumberBox;
    NumbersRow: TTMSFNCPanel;
    HoursCaption: TTMSFNCHTMLText;
    HoursSpin: TTMSFNCSpinEdit;
    RemoteCaption: TTMSFNCHTMLText;
    RemoteSwitch: TTMSFNCSwitch;
    WorkloadCaption: TTMSFNCHTMLText;
    WorkloadKnob: TTMSFNCKnob;
    SkillsCaption: TTMSFNCHTMLText;
    SkillsEdit: TTMSFNCTagEdit;
    NicknameCaption: TTMSFNCHTMLText;
    NicknameEdit: TTMSFNCLabelEdit;
    ContractCaption: TTMSFNCHTMLText;
    ContractGroup: TTMSFNCRadioGroup;
    ChannelsCaption: TTMSFNCHTMLText;
    ChannelsGroup: TTMSFNCCheckGroup;
    FormNote: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure ValidateButtonClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure WorkloadChange(Sender: TObject);
  private
    {$IFNDEF WEBLIB}
    FolderEdit: TTMSFNCDirectoryEdit;
    {$ENDIF}
    procedure ApplySettings;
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
  NicknameDefault = 'The new one';
  BoolToChecked: array[Boolean] of string = ('unchecked', 'checked');
  BoolToValid: array[Boolean] of string = ('please correct', 'valid');

{ the directory edit exists on the desktop only, so it is the one control made in code; the check group and the
  switch have no published selection }
procedure TForm1.DoShow;
begin
  inherited;
  {$IFNDEF WEBLIB}
  FolderEdit := TTMSFNCDirectoryEdit.Create(Self);
  FolderEdit.Parent := LeftColumn;
  { as high as the edits of the column, which the form scales with the DPI }
  FolderEdit.SetBounds(FolderCaption.Left, FolderCaption.Top + FolderCaption.Height + 4, FolderCaption.Width, NameEdit.Height);
  FolderEdit.EmptyText := 'Pick a folder';
  {$ELSE}
  FolderCaption.Visible := False;
  {$ENDIF}
  NicknameEdit.Text := NicknameDefault;
  ChannelsGroup.Checked[0] := True;
  ChannelsGroup.Checked[1] := True;
  RemoteSwitch.Checked := True;
  ApplySettings;
end;

procedure TForm1.ApplySettings;
begin
  { the clear and reveal buttons of the edit are desktop only; the mask edit and number box have them everywhere }
  {$IFNDEF WEBLIB}
  NameEdit.ShowClearButton := ClearCheck.Checked;
  MailEdit.ShowClearButton := ClearCheck.Checked;
  DepartmentEdit.ShowClearButton := ClearCheck.Checked;
  PasswordEdit.PasswordReveal := RevealCheck.Checked;
  {$ENDIF}
  PhoneEdit.ShowClearButton := ClearCheck.Checked;
  SalaryBox.ShowClearButton := ClearCheck.Checked;
  if ContainsCheck.Checked then
    DepartmentEdit.Lookup.MatchMode := elmContains
  else
    DepartmentEdit.Lookup.MatchMode := elmStartsWith;
  NameEdit.ReadOnly := ReadOnlyCheck.Checked;
  MailEdit.ReadOnly := ReadOnlyCheck.Checked;
  DepartmentEdit.ReadOnly := ReadOnlyCheck.Checked;
  PasswordEdit.ReadOnly := ReadOnlyCheck.Checked;
  PhoneEdit.ReadOnly := ReadOnlyCheck.Checked;
  SalaryBox.ReadOnly := ReadOnlyCheck.Checked;
  SkillsEdit.ReadOnly := ReadOnlyCheck.Checked;
  NicknameEdit.Editable := not ReadOnlyCheck.Checked;
  HoursSpin.Enabled := not ReadOnlyCheck.Checked;
  WorkloadKnob.Enabled := not ReadOnlyCheck.Checked;
  RemoteSwitch.Enabled := not ReadOnlyCheck.Checked;
  AddressEdit.Enabled := not ReadOnlyCheck.Checked;
  ContractGroup.Enabled := not ReadOnlyCheck.Checked;
  ChannelsGroup.Enabled := not ReadOnlyCheck.Checked;
  {$IFNDEF WEBLIB}
  FolderEdit.Enabled := not ReadOnlyCheck.Checked;
  {$ENDIF}
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + BoolToChecked[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.ValidateButtonClick(Sender: TObject);
var
  errors: string;
  I, n: Integer;
begin
  errors := '';
  if Trim(NameEdit.Text) = '' then
    errors := errors + '<li>The name is required</li>';
  if Pos('@', MailEdit.Text) <= 1 then
    errors := errors + '<li>The e-mail needs an @</li>';
  if Length(PasswordEdit.Text) < 8 then
    errors := errors + '<li>The password is shorter than 8 characters</li>';
  if DepartmentEdit.Lookup.DisplayList.IndexOf(DepartmentEdit.Text) < 0 then
    errors := errors + '<li>The department is not in the list</li>';

  { the mask edit and the number box show their state themselves }
  if PhoneEdit.ValidateEdit then
    PhoneEdit.ValidationState := vlsValid
  else
  begin
    PhoneEdit.ValidationState := vlsError;
    errors := errors + '<li>The phone number is incomplete</li>';
  end;
  if (SalaryBox.Value < SalaryBox.MinValue) or (SalaryBox.Value > SalaryBox.MaxValue) then
  begin
    SalaryBox.ValidationState := vlsError;
    errors := errors + '<li>The salary is outside 1,500 to 12,000</li>';
  end
  else if SalaryBox.Value > 10000 then
    SalaryBox.ValidationState := vlsWarning
  else
    SalaryBox.ValidationState := vlsValid;

  if SkillsEdit.Tags.Count = 0 then
    errors := errors + '<li>Add at least one skill</li>';
  n := 0;
  for I := 0 to ChannelsGroup.Items.Count - 1 do
    if ChannelsGroup.Checked[I] then
      Inc(n);
  if n = 0 then
    errors := errors + '<li>Pick a way to reach you</li>';

  if errors = '' then
    StatusText.Text := '<b>Valid.</b> ' + NameEdit.Text + ' works ' + IntToStr(Round(HoursSpin.Value)) +
      ' hours a week at ' + IntToStr(Round(WorkloadKnob.Value)) + '% on a ' +
      LowerCase(ContractGroup.Items[ContractGroup.ItemIndex]) + ' contract; ' + IntToStr(SkillsEdit.Tags.Count) +
      ' skills, address ' + AddressEdit.IPAddress + '.'
  else
    StatusText.Text := '<b>Please correct:</b><ul>' + errors + '</ul>';
  ShowLastAction('Validate: ' + IntToStr(n) + ' channels, ' + BoolToValid[errors = '']);
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  NameEdit.Text := '';
  MailEdit.Text := '';
  DepartmentEdit.Text := '';
  PasswordEdit.Text := '';
  PhoneEdit.Text := '';
  PhoneEdit.ValidationState := vlsNone;
  SalaryBox.Value := 4200;
  SalaryBox.ValidationState := vlsNone;
  HoursSpin.Value := 38;
  WorkloadKnob.Value := 80;
  SkillsEdit.Tags.Clear;
  NicknameEdit.Text := NicknameDefault;
  RemoteSwitch.Checked := True;
  ContractGroup.ItemIndex := 0;
  StatusText.Text := 'Not validated yet.';
  ShowLastAction('Form reset');
end;

procedure TForm1.WorkloadChange(Sender: TObject);
begin
  { the hours follow the workload of a full week }
  if not (csLoading in ComponentState) then
    HoursSpin.Value := Round(38 * WorkloadKnob.Value / 100);
end;

end.
