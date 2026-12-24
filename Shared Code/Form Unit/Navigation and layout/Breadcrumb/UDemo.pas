unit UDemo;

{ TMS FNC UI Pack - Breadcrumb

  A breadcrumb shows where the user is and lets them jump back: click a segment, open the drop-down after a
  segment to pick a sibling, or click the free space to type a path. In a narrow control the middle segments
  collapse into an ellipsis with their own drop-down. The settings change the separator and the behaviour of both
  breadcrumbs. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCBreadcrumb,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCBreadcrumb,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCBreadcrumb,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SeparatorCaption: TTMSFNCHTMLText;
    ChevronRadio: TTMSFNCRadioButton;
    SlashRadio: TTMSFNCRadioButton;
    TextRadio: TTMSFNCRadioButton;
    BehaviourCaption: TTMSFNCHTMLText;
    EditCheck: TTMSFNCCheckBox;
    TruncateCheck: TTMSFNCCheckBox;
    KeepFirstCheck: TTMSFNCCheckBox;
    FramedCheck: TTMSFNCCheckBox;
    DeeperButton: TTMSFNCButton;
    PathsPanel: TTMSFNCPanel;
    FoldersCaption: TTMSFNCHTMLText;
    ExplorerBreadcrumb: TTMSFNCBreadcrumb;
    NarrowCaption: TTMSFNCHTMLText;
    NarrowRow: TTMSFNCPanel;
    NarrowBreadcrumb: TTMSFNCBreadcrumb;
    KeyboardNote: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
    procedure DeeperButtonClick(Sender: TObject);
    procedure BreadcrumbItemClick(Sender: TObject; AIndex: Integer);
    procedure BreadcrumbPathChanged(Sender: TObject);
    procedure ExplorerBreadcrumbDropDownItemClick(Sender: TObject; AIndex, AEntry: Integer; const AText: string;
      var AAllow: Boolean);
    procedure ExplorerBreadcrumbPathEdit(Sender: TObject; var APath: string; var AAllow: Boolean);
  private
    procedure ApplySettings(ABreadcrumb: TTMSFNCBreadcrumb);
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
  ApplySettings(ExplorerBreadcrumb);
  ApplySettings(NarrowBreadcrumb);
end;

procedure TForm1.ApplySettings(ABreadcrumb: TTMSFNCBreadcrumb);
begin
  ABreadcrumb.BeginUpdate;
  if SlashRadio.Checked then
    ABreadcrumb.Separator := bcsSlash
  else if TextRadio.Checked then
    ABreadcrumb.Separator := bcsText
  else
    ABreadcrumb.Separator := bcsChevron;
  ABreadcrumb.AllowEdit := EditCheck.Checked;
  ABreadcrumb.TruncateOnClick := TruncateCheck.Checked;
  ABreadcrumb.KeepFirstItem := KeepFirstCheck.Checked;
  if FramedCheck.Checked then
  begin
    ABreadcrumb.Appearance.Fill.Kind := gfkSolid;
    ABreadcrumb.Appearance.Stroke.Kind := gskSolid;
  end
  else
  begin
    ABreadcrumb.Appearance.Fill.Kind := gfkNone;
    ABreadcrumb.Appearance.Stroke.Kind := gskNone;
  end;
  ABreadcrumb.EndUpdate;
end;

procedure TForm1.DeeperButtonClick(Sender: TObject);
begin
  ExplorerBreadcrumb.Items.AddItem('Level ' + IntToStr(ExplorerBreadcrumb.Items.Count + 1));
  NarrowBreadcrumb.Items.AddItem('Level ' + IntToStr(NarrowBreadcrumb.Items.Count + 1));
end;

procedure TForm1.BreadcrumbItemClick(Sender: TObject; AIndex: Integer);
begin
  ShowLastAction('Segment ' + IntToStr(AIndex) + ': ' + ExplorerBreadcrumb.Items[AIndex].Text);
end;

procedure TForm1.BreadcrumbPathChanged(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ShowLastAction('Path: ' + TTMSFNCBreadcrumb(Sender).Path);
end;

procedure TForm1.ExplorerBreadcrumbDropDownItemClick(Sender: TObject; AIndex, AEntry: Integer; const AText: string;
  var AAllow: Boolean);
begin
  ShowLastAction('Drop-down after segment ' + IntToStr(AIndex) + ': ' + AText);
end;

{ a typed path is accepted as is; an application would check that it exists }
procedure TForm1.ExplorerBreadcrumbPathEdit(Sender: TObject; var APath: string; var AAllow: Boolean);
begin
  AAllow := APath <> '';
  if not AAllow then
    ShowLastAction('An empty path is not accepted');
end;

end.
