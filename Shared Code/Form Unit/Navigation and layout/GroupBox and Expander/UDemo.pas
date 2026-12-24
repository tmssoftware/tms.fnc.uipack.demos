unit UDemo;

{ TMS FNC UI Pack - GroupBox and Expander

  Group boxes in three styles (card, frame, header only), with a caption check box that can disable the content, and
  collapsible groups that work as an accordion: one group open at a time. The settings change every group on the
  page. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCGroupBox,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCGroupBox,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCGroupBox,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    StyleCaption: TTMSFNCHTMLText;
    CardRadio: TTMSFNCRadioButton;
    FrameRadio: TTMSFNCRadioButton;
    HeaderRadio: TTMSFNCRadioButton;
    CheckCaption: TTMSFNCHTMLText;
    DisableCheck: TTMSFNCCheckBox;
    ExpanderCaption: TTMSFNCHTMLText;
    AccordionCheck: TTMSFNCCheckBox;
    ChevronCheck: TTMSFNCCheckBox;
    AnimateCheck: TTMSFNCCheckBox;
    ExpandButton: TTMSFNCButton;
    CollapseButton: TTMSFNCButton;
    LeftColumn: TTMSFNCPanel;
    GroupsCaption: TTMSFNCHTMLText;
    NotificationsGroup: TTMSFNCGroupBox;
    MailCheck: TTMSFNCCheckBox;
    SummaryCheck: TTMSFNCCheckBox;
    MentionsCheck: TTMSFNCCheckBox;
    SyncGroup: TTMSFNCGroupBox;
    PhotosCheck: TTMSFNCCheckBox;
    DocumentsCheck: TTMSFNCCheckBox;
    AppearanceGroup: TTMSFNCGroupBox;
    CompactCheck: TTMSFNCCheckBox;
    IconsCheck: TTMSFNCCheckBox;
    RightColumn: TTMSFNCPanel;
    ExpandersCaption: TTMSFNCHTMLText;
    AccountGroup: TTMSFNCGroupBox;
    AccountOne: TTMSFNCCheckBox;
    AccountTwo: TTMSFNCCheckBox;
    AccountThree: TTMSFNCCheckBox;
    PrivacyGroup: TTMSFNCGroupBox;
    PrivacyOne: TTMSFNCCheckBox;
    PrivacyTwo: TTMSFNCCheckBox;
    PrivacyThree: TTMSFNCCheckBox;
    AdvancedGroup: TTMSFNCGroupBox;
    AdvancedOne: TTMSFNCCheckBox;
    AdvancedTwo: TTMSFNCCheckBox;
    AdvancedThree: TTMSFNCCheckBox;
    procedure SettingChange(Sender: TObject);
    procedure GroupCheckChanged(Sender: TObject);
    procedure GroupToggled(Sender: TObject);
    procedure OptionChange(Sender: TObject);
    procedure ExpandAllClick(Sender: TObject);
    procedure CollapseAllClick(Sender: TObject);
  private
    procedure ApplyGroup(AGroup: TTMSFNCGroupBox);
    procedure ForEachAccordionGroup(AExpand: Boolean);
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
  { the group that every accordion group belongs to while the accordion is on }
  AccordionName = 'Settings';

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplyGroup(NotificationsGroup);
  ApplyGroup(SyncGroup);
  ApplyGroup(AppearanceGroup);
  ApplyGroup(AccountGroup);
  ApplyGroup(PrivacyGroup);
  ApplyGroup(AdvancedGroup);
end;

procedure TForm1.ApplyGroup(AGroup: TTMSFNCGroupBox);
begin
  AGroup.BeginUpdate;
  if FrameRadio.Checked then
    AGroup.Style := gbsFrame
  else if HeaderRadio.Checked then
    AGroup.Style := gbsHeader
  else
    AGroup.Style := gbsCard;
  AGroup.CheckBoxDisablesContent := DisableCheck.Checked;
  AGroup.Animate := AnimateCheck.Checked;
  if ChevronCheck.Checked then
    AGroup.ChevronPosition := gbcpLeft
  else
    AGroup.ChevronPosition := gbcpRight;
  if AGroup.Collapsible then
    if AccordionCheck.Checked then
      AGroup.GroupName := AccordionName
    else
      AGroup.GroupName := '';
  AGroup.EndUpdate;
end;

procedure TForm1.GroupCheckChanged(Sender: TObject);
var
  g: TTMSFNCGroupBox;
begin
  g := TTMSFNCGroupBox(Sender);
  if g.Checked then
    ShowLastAction(g.Text + ' switched on')
  else
    ShowLastAction(g.Text + ' switched off');
end;

procedure TForm1.GroupToggled(Sender: TObject);
var
  g: TTMSFNCGroupBox;
begin
  g := TTMSFNCGroupBox(Sender);
  if g.Collapsed then
    ShowLastAction(g.Text + ' collapsed')
  else
    ShowLastAction(g.Text + ' expanded');
end;

procedure TForm1.OptionChange(Sender: TObject);
begin
  ShowLastAction(TTMSFNCCheckBox(Sender).Text + ' changed');
end;

procedure TForm1.ForEachAccordionGroup(AExpand: Boolean);
var
  groups: array[0..2] of TTMSFNCGroupBox;
  I: Integer;
begin
  groups[0] := AccountGroup;
  groups[1] := PrivacyGroup;
  groups[2] := AdvancedGroup;
  for I := 0 to High(groups) do
    if AExpand then
      groups[I].Expand(AnimateCheck.Checked)
    else
      groups[I].Collapse(AnimateCheck.Checked);
end;

procedure TForm1.ExpandAllClick(Sender: TObject);
begin
  { an accordion keeps one group open: switch it off to open every group }
  AccordionCheck.Checked := False;
  ForEachAccordionGroup(True);
end;

procedure TForm1.CollapseAllClick(Sender: TObject);
begin
  ForEachAccordionGroup(False);
end;

end.
