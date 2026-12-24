unit UDemo;

{ TMS FNC UI Pack - App Shell

  The new controls of 8.0 together, the way an application uses them: a menu bar and the theme logo on top, a
  split view rail that switches the pages, a breadcrumb that follows the navigation, a dashboard of cards and a
  team list that shows a skeleton while it loads, a project list with a header control, an accordion of
  expanders, an onboarding stepper and toasts for every action. The whole shell is designed on the form; the code
  only navigates. Switch the theme in the header: the whole shell follows. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCMenuBar,
  VCL.TMSFNCSplitView, VCL.TMSFNCBreadcrumb, VCL.TMSFNCScrollBox, VCL.TMSFNCStackPanel, VCL.TMSFNCCardPanel,
  VCL.TMSFNCRepeater, VCL.TMSFNCListView, VCL.TMSFNCHeaderControl, VCL.TMSFNCGroupBox, VCL.TMSFNCStepper,
  VCL.TMSFNCSkeleton, VCL.TMSFNCToast, VCL.TMSFNCAvatar, VCL.TMSFNCBadge, VCL.TMSFNCDivider, VCL.TMSFNCThemeLogo,
  VCL.TMSFNCAccentSelector, VCL.TMSFNCDataTools, VCL.TMSFNCPopupMenu,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs, FMX.Menus,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCMenuBar,
  FMX.TMSFNCSplitView, FMX.TMSFNCBreadcrumb, FMX.TMSFNCScrollBox, FMX.TMSFNCStackPanel, FMX.TMSFNCCardPanel,
  FMX.TMSFNCRepeater, FMX.TMSFNCListView, FMX.TMSFNCHeaderControl, FMX.TMSFNCGroupBox, FMX.TMSFNCStepper,
  FMX.TMSFNCSkeleton, FMX.TMSFNCToast, FMX.TMSFNCAvatar, FMX.TMSFNCBadge, FMX.TMSFNCDivider, FMX.TMSFNCThemeLogo,
  FMX.TMSFNCAccentSelector, FMX.TMSFNCDataTools, FMX.TMSFNCPopupMenu,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.Dialogs, WEBLib.ExtCtrls, WEBLib.Menus,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCMenuBar, WEBLib.TMSFNCSplitView, WEBLib.TMSFNCBreadcrumb,
  WEBLib.TMSFNCScrollBox, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCCardPanel, WEBLib.TMSFNCRepeater,
  WEBLib.TMSFNCListView, WEBLib.TMSFNCHeaderControl, WEBLib.TMSFNCGroupBox, WEBLib.TMSFNCStepper,
  WEBLib.TMSFNCSkeleton, WEBLib.TMSFNCToast, WEBLib.TMSFNCAvatar, WEBLib.TMSFNCBadge, WEBLib.TMSFNCDivider,
  WEBLib.TMSFNCThemeLogo, WEBLib.TMSFNCAccentSelector, WEBLib.TMSFNCDataTools,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    GroupsCaption: TTMSFNCHTMLText;
    GroupsText: TTMSFNCHTMLText;
    RailCaption: TTMSFNCHTMLText;
    CompactCheck: TTMSFNCCheckBox;
    OverlayCheck: TTMSFNCCheckBox;
    AccentCaption: TTMSFNCHTMLText;
    Accent: TTMSFNCAccentSelector;
    AccentText: TTMSFNCHTMLText;
    Shell: TTMSFNCPanel;
    TopBar: TTMSFNCPanel;
    Logo: TTMSFNCThemeLogo;
    MenuBar: TTMSFNCMenuBar;
    ShellBody: TTMSFNCPanel;
    PageArea: TTMSFNCPanel;
    Breadcrumb: TTMSFNCBreadcrumb;
    DashboardPage: TTMSFNCPanel;
    Dashboard: TTMSFNCScrollBox;
    DashboardStack: TTMSFNCStackPanel;
    ThisWeekDivider: TTMSFNCDivider;
    CardFlow: TTMSFNCFlowPanel;
    OrdersCard: TTMSFNCCardPanel;
    OrdersValue: TTMSFNCHTMLText;
    AttentionBadge: TTMSFNCBadge;
    RevenueCard: TTMSFNCCardPanel;
    RevenueValue: TTMSFNCHTMLText;
    OnTrackBadge: TTMSFNCBadge;
    CasesCard: TTMSFNCCardPanel;
    CasesValue: TTMSFNCHTMLText;
    OverdueBadge: TTMSFNCBadge;
    BuildsCard: TTMSFNCCardPanel;
    BuildsValue: TTMSFNCHTMLText;
    StableBadge: TTMSFNCBadge;
    TeamActivityDivider: TTMSFNCDivider;
    Team: TTMSFNCRepeater;
    TeamAvatar: TTMSFNCAvatar;
    TeamName: TTMSFNCHTMLText;
    TeamTask: TTMSFNCHTMLText;
    TeamBadge: TTMSFNCBadge;
    Skeleton: TTMSFNCSkeleton;
    ProjectsPage: TTMSFNCPanel;
    ProjectHeader: TTMSFNCHeaderControl;
    Projects: TTMSFNCListView;
    TeamPage: TTMSFNCPanel;
    DesignGroupBox: TTMSFNCGroupBox;
    DesignRow: TTMSFNCStackPanel;
    OliviaBennettAvatar: TTMSFNCAvatar;
    LiamCarterAvatar: TTMSFNCAvatar;
    SofiaMartinsAvatar: TTMSFNCAvatar;
    MobileGroupBox: TTMSFNCGroupBox;
    MobileRow: TTMSFNCStackPanel;
    EmmaLaurentAvatar: TTMSFNCAvatar;
    LucasNovakAvatar: TTMSFNCAvatar;
    AvaThompsonAvatar: TTMSFNCAvatar;
    MateoRossiAvatar: TTMSFNCAvatar;
    PlatformGroupBox: TTMSFNCGroupBox;
    PlatformRow: TTMSFNCStackPanel;
    OliviaBennettAvatar2: TTMSFNCAvatar;
    LiamCarterAvatar2: TTMSFNCAvatar;
    SofiaMartinsAvatar2: TTMSFNCAvatar;
    NoahFischerAvatar: TTMSFNCAvatar;
    EmmaLaurentAvatar2: TTMSFNCAvatar;
    SettingsPage: TTMSFNCPanel;
    Stepper: TTMSFNCStepper;
    StepButtons: TTMSFNCPanel;
    NextButton: TTMSFNCButton;
    BackButton: TTMSFNCButton;
    StepText: TTMSFNCHTMLText;
    Split: TTMSFNCSplitView;
    Toast: TTMSFNCToast;
    LoadTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure LoadTimerTimer(Sender: TObject);
    procedure MenuItemClick(Sender: TObject);
    procedure RailChanged(Sender: TObject);
    procedure BreadcrumbClick(Sender: TObject; AIndex: Integer);
    procedure TeamDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AIndex: Integer;
      var AAllow: Boolean; var ADefaultDraw: Boolean);
    procedure TeamClick(Sender: TObject; AIndex: Integer; AControl: TControl);
    procedure CardClick(Sender: TObject; APart: TTMSFNCCardPanelPart);
    procedure ProjectSelected(Sender: TObject);
    procedure ProjectSorted(Sender: TObject; ASection: TTMSFNCHeaderControlSection;
      ASortIndicator: TTMSFNCHeaderControlSortIndicator);
    procedure HeaderResized(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
    procedure GroupToggled(Sender: TObject);
    procedure StepChanged(Sender: TObject);
    procedure BackClick(Sender: TObject);
    procedure NextClick(Sender: TObject);
    procedure RailOptionChanged(Sender: TObject);
  private
    FPages: array[0..3] of TTMSFNCPanel;
    FPageIndex: Integer;
    FTasks: TArray<TTMSFNCSampleProjectTask>;
    FAccordion: array[0..2] of TTMSFNCGroupBox;
    function NewMenu(const AItems: array of string): TTMSFNCMenuBarPopupMenu;
    procedure ShowPage(AIndex: Integer);
    procedure ShowStep;
    procedure StartLoading;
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
  FileMenu: array[0..3] of string = ('&New project', '&Open...', '-', 'E&xit');
  ViewMenu: array[0..5] of string = ('&Dashboard', '&Projects', '&Team', '&Settings', '-', '&Reload');
  HelpMenu: array[0..1] of string = ('&Documentation', '&About');
  PageNames: array[0..3] of string = ('Dashboard', 'Projects', 'Team', 'Settings');
  { the page each rail item opens, by item index: the header 'Recent' opens none, its two projects the projects }
  RailPages: array[0..6] of Integer = (0, 1, 2, -1, 1, 1, 3);
  StepTexts: array[0..3] of string = (
    '<b>Welcome</b><br><br>Tell the workspace who you are: the name on the avatar and the e-mail the toasts ' +
    'mention.',
    '<b>Workspace</b><br><br>Pick the projects the dashboard shows. The rail badge counts the ones that need ' +
    'attention.',
    '<b>Notifications</b><br><br>Toasts appear in the bottom right corner of the shell: choose what you want ' +
    'to hear about.',
    '<b>Ready</b><br><br>Finish closes the onboarding and the shell remembers it.');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPages[0] := DashboardPage;
  FPages[1] := ProjectsPage;
  FPages[2] := TeamPage;
  FPages[3] := SettingsPage;
  FAccordion[0] := DesignGroupBox;
  FAccordion[1] := MobileGroupBox;
  FAccordion[2] := PlatformGroupBox;
  MenuBar.Items[0].PopupMenu := NewMenu(FileMenu);
  MenuBar.Items[1].PopupMenu := NewMenu(ViewMenu);
  MenuBar.Items[2].PopupMenu := NewMenu(HelpMenu);
  { the team list draws one template per task of the sample data }
  FTasks := TTMSFNCSampleData.ProjectTasks;
  Team.ItemCount := Length(FTasks);
  FPageIndex := -1;
  ShowPage(0);
  ShowStep;
  StartLoading;
end;

function TForm1.NewMenu(const AItems: array of string): TTMSFNCMenuBarPopupMenu;
var
  I: Integer;
  mi: TMenuItem;
begin
  Result := TTMSFNCMenuBarPopupMenu.Create(Self);
  for I := 0 to High(AItems) do
  begin
    mi := TMenuItem.Create(Result);
    {$IFDEF FMX}mi.Text{$ELSE}mi.Caption{$ENDIF} := AItems[I];
    if AItems[I] <> '-' then
      mi.OnClick := {$IFDEF WEBLIB}@{$ENDIF}MenuItemClick;
    {$IFDEF FMX}
    Result.AddObject(mi);
    {$ELSE}
    { the standard items of the menu (Items of the FNC menu are its own items) }
    TPopupMenu(Result).Items.Add(mi);
    {$ENDIF}
  end;
end;

procedure TForm1.ShowPage(AIndex: Integer);
var
  I: Integer;
begin
  if AIndex = FPageIndex then
    Exit;
  FPageIndex := AIndex;
  for I := 0 to High(FPages) do
    FPages[I].Visible := I = AIndex;
  { the breadcrumb: Home > page, a third segment while a project is selected }
  Breadcrumb.BeginUpdate;
  while Breadcrumb.Items.Count > 1 do
    Breadcrumb.Items.Delete(Breadcrumb.Items.Count - 1);
  Breadcrumb.Items.AddItem(PageNames[AIndex]);
  Breadcrumb.EndUpdate;
  { the rail follows a page opened from the menu or the breadcrumb }
  if (Split.ItemIndex < 0) or (RailPages[Split.ItemIndex] <> AIndex) then
    for I := 0 to High(RailPages) do
      if RailPages[I] = AIndex then
      begin
        Split.ItemIndex := I;
        Break;
      end;
end;

procedure TForm1.ShowStep;
begin
  StepText.Text := StepTexts[Stepper.ActiveStep];
  BackButton.Enabled := Stepper.ActiveStep > 0;
  if Stepper.ActiveStep = High(StepTexts) then
    NextButton.Text := 'Finish'
  else
    NextButton.Text := 'Next';
end;

procedure TForm1.StartLoading;
begin
  Skeleton.Visible := True;
  Skeleton.Active := True;
  Dashboard.Visible := False;
  LoadTimer.Enabled := True;
end;

procedure TForm1.LoadTimerTimer(Sender: TObject);
begin
  LoadTimer.Enabled := False;
  Skeleton.Active := False;
  Skeleton.Visible := False;
  Dashboard.Visible := True;
  Dashboard.UpdateContent;
end;

procedure TForm1.MenuItemClick(Sender: TObject);
var
  s: string;
  I: Integer;
begin
  s := StringReplace({$IFDEF FMX}TMenuItem(Sender).Text{$ELSE}TMenuItem(Sender).Caption{$ENDIF}, '&', '', [rfReplaceAll]);
  ShowLastAction('Menu: ' + s);
  for I := 0 to High(PageNames) do
    if s = PageNames[I] then
    begin
      ShowPage(I);
      Exit;
    end;
  if s = 'Reload' then
  begin
    ShowPage(0);
    StartLoading;
    Toast.ShowInfo('Reloading', 'The dashboard shows its skeleton until the data is back.');
  end
  else if s = 'About' then
    Toast.Show('TMS FNC UI Pack 8.0', 'The new controls in one shell: switch the theme in the header.', tskNone)
  else if s = 'Exit' then
    Toast.ShowWarning('Not in the demo', 'Exit closes the application; here it only tells you so.')
  else
    Toast.ShowInfo(s, 'Menu command "' + s + '" chosen.');
end;

procedure TForm1.RailChanged(Sender: TObject);
var
  it: TTMSFNCSplitViewItem;
begin
  if (Split.ItemIndex < 0) or (Split.ItemIndex > High(RailPages)) or (RailPages[Split.ItemIndex] < 0) then
    Exit;
  it := Split.Items[Split.ItemIndex];
  ShowPage(RailPages[it.Index]);
  ShowLastAction('Opened ' + it.Text);
  if it.Text <> PageNames[RailPages[it.Index]] then
    Toast.ShowInfo(it.Text, 'A recent project: the projects page opens.');
end;

procedure TForm1.BreadcrumbClick(Sender: TObject; AIndex: Integer);
begin
  if AIndex = 0 then
    ShowPage(0);
end;

procedure TForm1.TeamDraw(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF; AIndex: Integer;
  var AAllow: Boolean; var ADefaultDraw: Boolean);
begin
  { the template takes the values of the task about to be drawn }
  TeamAvatar.Text := FTasks[AIndex].Owner;
  TeamName.Text := '<b>' + FTasks[AIndex].Owner + '</b>';
  TeamTask.Text := FTasks[AIndex].Project + ': ' + FTasks[AIndex].Task + ', ' +
    IntToStr(FTasks[AIndex].Progress) + '% done';
  TeamBadge.Text := FTasks[AIndex].Status;
  TeamBadge.BadgeKind := FTasks[AIndex].Kind;
end;

procedure TForm1.TeamClick(Sender: TObject; AIndex: Integer; AControl: TControl);
begin
  Toast.ShowAction(FTasks[AIndex].Owner, FTasks[AIndex].Task, 'Open', tskInfo);
end;

procedure TForm1.CardClick(Sender: TObject; APart: TTMSFNCCardPanelPart);
begin
  Toast.ShowInfo(TTMSFNCCardPanel(Sender).Header.Text, TTMSFNCCardPanel(Sender).Footer.Text);
end;

procedure TForm1.ProjectSelected(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to Projects.Items.Count - 1 do
    if Projects.Items[I].Selected then
    begin
      Breadcrumb.BeginUpdate;
      while Breadcrumb.Items.Count > 2 do
        Breadcrumb.Items.Delete(Breadcrumb.Items.Count - 1);
      Breadcrumb.Items.AddItem(Projects.Items[I].Text);
      Breadcrumb.EndUpdate;
      Exit;
    end;
end;

procedure TForm1.ProjectSorted(Sender: TObject; ASection: TTMSFNCHeaderControlSection;
  ASortIndicator: TTMSFNCHeaderControlSortIndicator);
begin
  if Assigned(ASection) then
    Toast.ShowInfo('Sort', 'Sorted on ' + ASection.Text + '; an application sorts its list here.');
end;

procedure TForm1.HeaderResized(Sender: TObject; ASection: TTMSFNCHeaderControlSection);
begin
  Projects.Columns[ASection.Index].Width := ASection.Width;
end;

procedure TForm1.GroupToggled(Sender: TObject);
var
  I: Integer;
begin
  { an accordion: the group that opened closes the others }
  for I := 0 to High(FAccordion) do
    if FAccordion[I] <> Sender then
      FAccordion[I].Collapsed := True;
  ShowLastAction('Opened ' + TTMSFNCGroupBox(Sender).Text);
end;

procedure TForm1.StepChanged(Sender: TObject);
begin
  ShowStep;
end;

procedure TForm1.BackClick(Sender: TObject);
begin
  if Stepper.ActiveStep > 0 then
    Stepper.ActiveStep := Stepper.ActiveStep - 1;
end;

procedure TForm1.NextClick(Sender: TObject);
begin
  if Stepper.ActiveStep < High(StepTexts) then
    Stepper.ActiveStep := Stepper.ActiveStep + 1
  else
  begin
    Toast.ShowSuccess('Welcome aboard', 'The onboarding is complete.');
    ShowPage(0);
  end;
end;

procedure TForm1.RailOptionChanged(Sender: TObject);
begin
  Split.BeginUpdate;
  if CompactCheck.Checked then
    Split.CloseStyle := svcsCompact
  else
    Split.CloseStyle := svcsCollapse;
  if OverlayCheck.Checked then
    Split.DisplayMode := svdmOverlay
  else
    Split.DisplayMode := svdmDocked;
  Split.EndUpdate;
  ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + BoolToStr(TTMSFNCCheckBox(Sender).Checked, True));
end;

end.
