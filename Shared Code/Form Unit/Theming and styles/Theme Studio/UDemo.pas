unit UDemo;

{ TMS FNC UI Pack - Theme Studio

  Everything the theme manager decides for an application, on one page. Pick any built-in theme, the accent (with
  the accent of Windows), the density, light or dark from the system, the title bar and the focus ring; the sample
  form follows at once. The middle column shows what a single control can do under a theme: keep the classic look
  (TTMSFNCTheme.KeepValues), use another theme than the application (ThemeName) or stay out of theming
  (ThemingEnabled False). The right column holds standard FireMonkey / VCL controls: the theme manager recolors their
  platform style with every theme. Edit the theme opens the theme editor at run time; the result is the CustomTheme
  of the manager and can be saved as JSON. WEB: the themes, light or dark as the browser asks, accent, density, focus
  ring and the per control column; the title bar, the standard controls and the theme editor are desktop features. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.IOUtils, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCEdit,
  VCL.TMSFNCComboBox, VCL.TMSFNCSwitch, VCL.TMSFNCProgressBar, VCL.TMSFNCTrackBar, VCL.TMSFNCAccentSelector,
  VCL.TMSFNCSegmentedControl, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCThemeEditor, VCL.TMSFNCLooks,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.IOUtils, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Edit,
  FMX.ListBox,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCEdit,
  FMX.TMSFNCComboBox, FMX.TMSFNCSwitch, FMX.TMSFNCProgressBar, FMX.TMSFNCTrackBar, FMX.TMSFNCAccentSelector,
  FMX.TMSFNCSegmentedControl, FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector, FMX.TMSFNCThemeEditor, FMX.TMSFNCLooks,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton,
  WEBLib.TMSFNCEdit, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCSwitch, WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCTrackBar,
  WEBLib.TMSFNCAccentSelector, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCTheme, WEBLib.TMSFNCThemeSelector,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ThemeCaption: TTMSFNCHTMLText;
    ThemeList: TTMSFNCThemeSelector;
    FollowCheck: TTMSFNCCheckBox;
    AccentCaption: TTMSFNCHTMLText;
    AccentPicker: TTMSFNCAccentSelector;
    DensityCaption: TTMSFNCHTMLText;
    DensitySegmented: TTMSFNCSegmentedControl;
    TitleBarSegmented: TTMSFNCSegmentedControl;
    FocusCheck: TTMSFNCCheckBox;
    EditRow: TTMSFNCPanel;
    EditButton: TTMSFNCButton;
    SaveButton: TTMSFNCButton;
    AppColumn: TTMSFNCPanel;
    AppCaption: TTMSFNCHTMLText;
    CustomerCard: TTMSFNCPanel;
    CustomerCaption: TTMSFNCHTMLText;
    NameEdit: TTMSFNCEdit;
    MailEdit: TTMSFNCEdit;
    KindCombo: TTMSFNCComboBox;
    NewsletterCheck: TTMSFNCCheckBox;
    InvoiceRadio: TTMSFNCRadioButton;
    CardRadio: TTMSFNCRadioButton;
    ActiveRow: TTMSFNCPanel;
    ActiveSwitch: TTMSFNCSwitch;
    ActiveText: TTMSFNCHTMLText;
    ScoreProgress: TTMSFNCProgressBar;
    LimitTrackBar: TTMSFNCTrackBar;
    SaveRow: TTMSFNCPanel;
    SaveCustomerButton: TTMSFNCButton;
    CancelCustomerButton: TTMSFNCButton;
    OwnColumn: TTMSFNCPanel;
    OwnCaption: TTMSFNCHTMLText;
    ThemedCard: TTMSFNCPanel;
    ThemedCaption: TTMSFNCHTMLText;
    ThemedButton: TTMSFNCButton;
    ClassicCard: TTMSFNCPanel;
    ClassicCaption: TTMSFNCHTMLText;
    ClassicButton: TTMSFNCButton;
    DarkCard: TTMSFNCPanel;
    DarkCaption: TTMSFNCHTMLText;
    DarkEdit: TTMSFNCEdit;
    DarkButton: TTMSFNCButton;
    OwnColoursCard: TTMSFNCPanel;
    OwnColoursCaption: TTMSFNCHTMLText;
    OwnColoursText: TTMSFNCHTMLText;
    PlatformColumn: TTMSFNCPanel;
    PlatformCaption: TTMSFNCHTMLText;
    PlatformCard: TTMSFNCPanel;
    PlatformNote: TTMSFNCHTMLText;
    procedure FormCreate(Sender: TObject);
    procedure ThemeApplied(Sender: TObject; const AThemeName: string);
    procedure AccentApplied(Sender: TObject; AItemIndex: Integer; AColor: TTMSFNCGraphicsColor);
    procedure SettingChange(Sender: TObject);
    procedure EditClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
  private
    {$IFNDEF WEBLIB}
    FEditor: TTMSFNCThemeEditor;
    procedure AddPlatformControls;
    {$ENDIF}
    function ThemeState: string;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  { WEB: no title bar, theme editor or framework controls, the button is the browser's own (no Look); the browser
    decides light or dark }
  FollowCheck.Text := 'Light or dark as the browser asks';
  DensityCaption.Text := '<b>Density</b>';
  TitleBarSegmented.Visible := False;
  EditRow.Visible := False;
  ClassicCard.Visible := False;
  PlatformColumn.Visible := False;
  {$ELSE}
  { the classic button keeps its look: the developer owns this value, a theme leaves it alone }
  TTMSFNCTheme.KeepValues(ClassicButton, ['Look']);
  ClassicButton.Look := lkClassic;
  FEditor := TTMSFNCThemeEditor.Create(Self);
  FEditor.ThemeManager := ThemeManager;
  AddPlatformControls;
  {$ENDIF}
  ShowLastAction(ThemeState);
end;

{$IFNDEF WEBLIB}
{ TEdit, TButton, TCheckBox and TListBox of the framework; made here because the form file is shared with WEB,
  which has none of them }
procedure TForm1.AddPlatformControls;

  procedure Place(AControl: TControl; AHeight: Integer);
  begin
    AControl.Parent := PlatformCard;
    AControl.Align := {$IFDEF FMX}TAlignLayout.Top{$ELSE}alTop{$ENDIF};
    {$IFDEF VCL}
    AControl.AlignWithMargins := True;
    {$ENDIF}
    AControl.Margins.Left := 16;
    AControl.Margins.Top := 4;
    AControl.Margins.Right := 16;
    AControl.Margins.Bottom := 4;
    AControl.Height := AHeight;
    { below the controls placed before it }
    AControl.{$IFDEF FMX}Position.Y{$ELSE}Top{$ENDIF} := 10000;
  end;

var
  e: TEdit;
  b: TButton;
  c: TCheckBox;
  l: TListBox;
begin
  e := TEdit.Create(Self);
  Place(e, 30);
  e.Text := 'An edit';
  b := TButton.Create(Self);
  Place(b, 32);
  c := TCheckBox.Create(Self);
  Place(c, 28);
  {$IFDEF FMX}
  b.Text := 'A button';
  c.Text := 'A check box';
  c.IsChecked := True;
  {$ELSE}
  b.Caption := 'A button';
  c.Caption := 'A check box';
  c.Checked := True;
  {$ENDIF}
  l := TListBox.Create(Self);
  Place(l, 120);
  l.Items.Add('Brussels');
  l.Items.Add('Ghent');
  l.Items.Add('Lyon');
  l.Items.Add('Porto');
  l.ItemIndex := 1;
end;
{$ENDIF}

function TForm1.ThemeState: string;
begin
  Result := ThemeManager.Theme;
  if ThemeManager.FollowSystem then
    Result := Result + ' (system)';
  if ThemeManager.CustomTheme.Count > 0 then
    Result := Result + ', custom theme';
end;

procedure TForm1.ThemeApplied(Sender: TObject; const AThemeName: string);
begin
  FollowCheck.Checked := ThemeManager.FollowSystem;
  ShowLastAction(ThemeState);
end;

procedure TForm1.AccentApplied(Sender: TObject; AItemIndex: Integer; AColor: TTMSFNCGraphicsColor);
begin
  ShowLastAction('Accent ' + TTMSFNCGraphics.ColorToHTML(AColor));
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ThemeManager.FollowSystem := FollowCheck.Checked;
  case DensitySegmented.ItemIndex of
    0: ThemeManager.Density := tdCompact;
    2: ThemeManager.Density := tdComfortable;
  else
    ThemeManager.Density := tdStandard;
  end;
  ThemeManager.FocusRing := FocusCheck.Checked;
  {$IFNDEF WEBLIB}
  if TitleBarSegmented.ItemIndex = 1 then
    ThemeManager.TitleBar := tbTheme
  else
    ThemeManager.TitleBar := tbSystem;
  {$ENDIF}
  ShowLastAction(ThemeState);
end;

procedure TForm1.EditClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  FEditor.Execute;
  {$ENDIF}
  ShowLastAction(ThemeState);
end;

procedure TForm1.SaveClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  if ThemeManager.CustomTheme.Count = 0 then
  begin
    ShowLastAction('No custom theme: edit the theme first');
    Exit;
  end;
  f := TPath.Combine(TPath.GetDocumentsPath, 'MyTheme.json');
  ThemeManager.CustomTheme.SaveToFile(f, TEncoding.UTF8);
  ShowLastAction('Saved as ' + ExtractFileName(f) + ' in Documents');
  {$ENDIF}
end;

end.
