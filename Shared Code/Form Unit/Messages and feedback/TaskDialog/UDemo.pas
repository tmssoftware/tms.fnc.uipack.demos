unit UDemo;

{ TMS FNC UI Pack - TaskDialog

  Three ready-made task dialogs (radio buttons, custom buttons as command links, a footer with a verify box) and a
  designer: tick the parts the dialog shows (title, instruction, icon, HTML content, an input field that can be a
  text, a date or a color wheel, radio buttons, custom buttons, expandable text, verify box, footer and its icon) and
  show it. The button clicked, the radio button chosen, the verify box and the input show as the last action. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCEdit, VCL.TMSFNCButton, VCL.TMSFNCPanel, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCBitmapContainer, VCL.TMSFNCColorWheel, VCL.TMSFNCTaskDialog,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCEdit, FMX.TMSFNCButton, FMX.TMSFNCPanel, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCBitmapContainer, FMX.TMSFNCColorWheel, FMX.TMSFNCTaskDialog,
  {$ENDIF}
  UDemoFrame;

type
  { which dialog is open: its results differ }
  TDialogKind = (dkRadio, dkLinks, dkFooter, dkDesigned);

  TForm1 = class(TDemoFrameForm)
    ReadyCaption: TTMSFNCHTMLText;
    RadioDialogButton: TTMSFNCButton;
    LinksDialogButton: TTMSFNCButton;
    FooterDialogButton: TTMSFNCButton;
    ResultNote: TTMSFNCHTMLText;
    DesignCaption: TTMSFNCHTMLText;
    TitleRow: TTMSFNCPanel;
    TitleCheck: TTMSFNCCheckBox;
    TitleEdit: TTMSFNCEdit;
    InstructionRow: TTMSFNCPanel;
    InstructionCheck: TTMSFNCCheckBox;
    InstructionEdit: TTMSFNCEdit;
    IconRow: TTMSFNCPanel;
    IconCheck: TTMSFNCCheckBox;
    IconCombo: TTMSFNCComboBox;
    ContentRow: TTMSFNCPanel;
    ContentCheck: TTMSFNCCheckBox;
    ContentEdit: TTMSFNCEdit;
    InputRow: TTMSFNCPanel;
    InputCheck: TTMSFNCCheckBox;
    InputCombo: TTMSFNCComboBox;
    RadioRow: TTMSFNCPanel;
    RadioCheck: TTMSFNCCheckBox;
    RadioEdit: TTMSFNCEdit;
    ButtonsRow: TTMSFNCPanel;
    ButtonsCheck: TTMSFNCCheckBox;
    ButtonsEdit: TTMSFNCEdit;
    LinksRow: TTMSFNCPanel;
    LinksCheck: TTMSFNCCheckBox;
    ExpandRow: TTMSFNCPanel;
    ExpandCheck: TTMSFNCCheckBox;
    ExpandEdit: TTMSFNCEdit;
    VerifyRow: TTMSFNCPanel;
    VerifyCheck: TTMSFNCCheckBox;
    VerifyEdit: TTMSFNCEdit;
    FooterRow: TTMSFNCPanel;
    FooterCheck: TTMSFNCCheckBox;
    FooterEdit: TTMSFNCEdit;
    FooterIconRow: TTMSFNCPanel;
    FooterIconCheck: TTMSFNCCheckBox;
    FooterIconCombo: TTMSFNCComboBox;
    ShowRow: TTMSFNCPanel;
    ShowButton: TTMSFNCButton;
    ColorWheel: TTMSFNCColorWheel;
    TaskDialog: TTMSFNCTaskDialog;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ReadyButtonClick(Sender: TObject);
    procedure ShowButtonClick(Sender: TObject);
    procedure TaskDialogDialogResult(Sender: TObject; AModalResult: TModalResult);
  private
    FKind: TDialogKind;
    procedure ClearTaskDialog;
    procedure SetList(AList: TStrings; const AText: string);
    procedure ShowDialog(AKind: TDialogKind);
    function ResultText(AModalResult: TModalResult): string;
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
  OnOff: array[Boolean] of string = ('off', 'on');
  YesNo: array[Boolean] of string = ('no', 'yes');
  { the items of IconCombo, InputCombo and FooterIconCombo }
  Icons: array[0..2] of TTMSFNCTaskDialogIcon = (tdiQuestion, tdiShield, tdiError);
  InputTypes: array[0..2] of TTMSFNCTaskDialogInputType = (titEdit, titDate, titCustom);
  FooterIcons: array[0..2] of TTMSFNCTaskDialogIcon = (tdiAbout, tdiInformation, tdiWarning);
  { the item of InputCombo that shows the color wheel }
  ColorWheelInput = 2;

procedure TForm1.FormCreate(Sender: TObject);
begin
  TaskDialog.InputControl := ColorWheel;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.ClearTaskDialog;
begin
  TaskDialog.Title := '';
  TaskDialog.Instruction := '';
  TaskDialog.Icon := tdiBlank;
  TaskDialog.Content := '';
  TaskDialog.InputType := titNone;
  TaskDialog.ExpandedText := '';
  TaskDialog.VerifyText := '';
  TaskDialog.Footer := '';
  TaskDialog.FooterIcon := tdiBlank;
  TaskDialog.CustomButtons.Clear;
  TaskDialog.RadioButtons.Clear;
  TaskDialog.Options := [];
end;

{ a list typed as "first;second;third" }
procedure TForm1.SetList(AList: TStrings; const AText: string);
begin
  AList.StrictDelimiter := True;
  AList.Delimiter := ';';
  AList.DelimitedText := AText;
end;

procedure TForm1.ShowDialog(AKind: TDialogKind);
begin
  FKind := AKind;
  TaskDialog.Execute;
end;

procedure TForm1.ReadyButtonClick(Sender: TObject);
begin
  ClearTaskDialog;
  TaskDialog.Icon := tdiInformation;
  if Sender = RadioDialogButton then
  begin
    TaskDialog.Instruction := 'Task dialog with radio buttons';
    SetList(TaskDialog.RadioButtons, 'First radio button;Second radio button;Third radio button');
    ShowDialog(dkRadio);
  end
  else if Sender = LinksDialogButton then
  begin
    TaskDialog.Instruction := 'Task dialog with command links';
    SetList(TaskDialog.CustomButtons, 'First custom button;Second custom button;Third custom button');
    TaskDialog.Options := [tdoCommandLinks];
    ShowDialog(dkLinks);
  end
  else
  begin
    TaskDialog.Instruction := 'Task dialog with a footer';
    TaskDialog.Content := 'Content area of the task dialog';
    TaskDialog.FooterIcon := tdiInformation;
    TaskDialog.Footer := 'Footer area of the task dialog';
    TaskDialog.VerifyText := 'Verify box';
    ShowDialog(dkFooter);
  end;
end;

{ the designed dialog: each ticked part }
procedure TForm1.ShowButtonClick(Sender: TObject);
begin
  ClearTaskDialog;
  if TitleCheck.Checked then
    TaskDialog.Title := TitleEdit.Text;
  if InstructionCheck.Checked then
    TaskDialog.Instruction := InstructionEdit.Text;
  if IconCheck.Checked then
    TaskDialog.Icon := Icons[IconCombo.ItemIndex];
  if ContentCheck.Checked then
    TaskDialog.Content := ContentEdit.Text;
  if InputCheck.Checked then
    TaskDialog.InputType := InputTypes[InputCombo.ItemIndex];
  if RadioCheck.Checked then
    SetList(TaskDialog.RadioButtons, RadioEdit.Text);
  if ButtonsCheck.Checked then
    SetList(TaskDialog.CustomButtons, ButtonsEdit.Text);
  if LinksCheck.Checked then
    TaskDialog.Options := [tdoCommandLinks];
  if ExpandCheck.Checked then
    TaskDialog.ExpandedText := ExpandEdit.Text;
  TaskDialog.ExpandControlText := 'Expand';
  TaskDialog.CollapseControlText := 'Collapse';
  if VerifyCheck.Checked then
    TaskDialog.VerifyText := VerifyEdit.Text;
  if FooterCheck.Checked then
    TaskDialog.Footer := FooterEdit.Text;
  if FooterIconCheck.Checked then
    TaskDialog.FooterIcon := FooterIcons[FooterIconCombo.ItemIndex];
  ShowDialog(dkDesigned);
end;

function TForm1.ResultText(AModalResult: TModalResult): string;
begin
  case AModalResult of
    mrOk: Result := 'OK';
    mrYes: Result := 'Yes';
    mrNo: Result := 'No';
    mrCancel: Result := 'Cancel';
    mrClose: Result := 'Close';
    mrAbort: Result := 'Abort';
  else
    Result := 'Button ' + IntToStr(AModalResult);
  end;
end;

procedure TForm1.TaskDialogDialogResult(Sender: TObject; AModalResult: TModalResult);
var
  s: string;
begin
  s := ResultText(AModalResult);
  if (FKind = dkRadio) or ((FKind = dkDesigned) and RadioCheck.Checked) then
    s := s + ', radio button ' + IntToStr(TaskDialog.RadioButtonResult);
  if (FKind = dkFooter) or ((FKind = dkDesigned) and VerifyCheck.Checked) then
    s := s + ', verified: ' + YesNo[TaskDialog.VerifyResult];
  if (FKind = dkDesigned) and InputCheck.Checked then
  begin
    if InputCombo.ItemIndex = ColorWheelInput then
      s := s + ', color ' + ColorWheel.HEXValue
    else
      s := s + ', input ' + TaskDialog.InputText;
  end;
  ShowLastAction(s);
end;

end.
