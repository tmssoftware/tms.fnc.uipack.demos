unit UDemo;

{ TMS FNC UI Pack - SplitView

  A navigation pane for a mail application: items with icons and badges, a header, a separator and a settings
  item pinned to the footer. Docked, the pane takes room next to the content; as an overlay it slides over the
  content with a scrim and closes when you click outside it (light dismiss). Closed, it collapses to nothing or
  to a compact rail of icons. The hamburger button toggles it; a narrow window collapses it by itself. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCSplitView,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCSplitView,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox,
  WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCSplitView,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ModeCaption: TTMSFNCHTMLText;
    DockedRadio: TTMSFNCRadioButton;
    OverlayRadio: TTMSFNCRadioButton;
    ClosedCaption: TTMSFNCHTMLText;
    CompactRadio: TTMSFNCRadioButton;
    CollapseRadio: TTMSFNCRadioButton;
    PlacementCaption: TTMSFNCHTMLText;
    LeftRadio: TTMSFNCRadioButton;
    RightRadio: TTMSFNCRadioButton;
    BehaviourCaption: TTMSFNCHTMLText;
    HamburgerCheck: TTMSFNCCheckBox;
    DismissCheck: TTMSFNCCheckBox;
    AnimateCheck: TTMSFNCCheckBox;
    ToggleButton: TTMSFNCButton;
    MailCard: TTMSFNCPanel;
    MailSplit: TTMSFNCSplitView;
    MailText: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure ToggleClick(Sender: TObject);
    procedure ItemIndexChanged(Sender: TObject);
    procedure PaneOpened(Sender: TObject);
    procedure PaneClosed(Sender: TObject);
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

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  MailSplit.BeginUpdate;
  if OverlayRadio.Checked then
    MailSplit.DisplayMode := svdmOverlay
  else
    MailSplit.DisplayMode := svdmDocked;
  if CollapseRadio.Checked then
    MailSplit.CloseStyle := svcsCollapse
  else
    MailSplit.CloseStyle := svcsCompact;
  if RightRadio.Checked then
    MailSplit.Placement := svplRight
  else
    MailSplit.Placement := svplLeft;
  MailSplit.ShowHamburger := HamburgerCheck.Checked;
  MailSplit.LightDismiss := DismissCheck.Checked;
  MailSplit.Animate := AnimateCheck.Checked;
  MailSplit.EndUpdate;
end;

procedure TForm1.ToggleClick(Sender: TObject);
begin
  MailSplit.Opened := not MailSplit.Opened;
end;

procedure TForm1.ItemIndexChanged(Sender: TObject);
var
  Item: TTMSFNCSplitViewItem;
begin
  if (MailSplit.ItemIndex < 0) or (MailSplit.ItemIndex >= MailSplit.Items.Count) then
    Exit;
  Item := MailSplit.Items[MailSplit.ItemIndex];
  MailText.Text := '<b>' + Item.Text + '</b><br><br>';
  if Item.Text = 'Inbox' then
    MailText.Text := MailText.Text + 'Quarterly report ready for review<br>Team lunch moved to Friday<br>' +
      'Build 1284 passed all checks<br>Invoice 2026-118 paid<br><br>12 unread messages.'
  else if Item.Text = 'Settings' then
    MailText.Text := MailText.Text + 'Account, signature, rules and notifications.'
  else
    MailText.Text := MailText.Text + 'Nothing here yet. Pick another folder in the pane.';
  ShowLastAction('Selected: ' + Item.Text);
end;

procedure TForm1.PaneOpened(Sender: TObject);
begin
  ShowLastAction('Pane opened (' + IntToStr(Round(MailSplit.CurrentWidth)) + ' px)');
end;

procedure TForm1.PaneClosed(Sender: TObject);
begin
  ShowLastAction('Pane closed (' + IntToStr(Round(MailSplit.CurrentWidth)) + ' px)');
end;

end.
