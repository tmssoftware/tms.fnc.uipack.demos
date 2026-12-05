unit UDemo;

{ TMS FNC UI Pack - Surface Materials

  Window backdrops (Mica, Mica Alt, Acrylic, glass) and surface materials of the built-in themes: bars, panes, cards,
  pop-ups and dialogs, with the system preferences that switch them off. Pick a theme in the header (Modern has a
  Mica window, Glass has glass on the window and its chrome, Tonal Expressive has expressive motion and no
  translucency), a window backdrop and the system preferences on the left; the text under them says what shows and
  why something does not. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCPopup, VCL.TMSFNCSurfaceMaterial,
  VCL.TMSFNCSurfaceMaterialPainter, VCL.TMSFNCWindowBackdrop, VCL.TMSFNCSystemPreferences,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector, FMX.TMSFNCPopup, FMX.TMSFNCSurfaceMaterial,
  FMX.TMSFNCSurfaceMaterialPainter, FMX.TMSFNCWindowBackdrop, FMX.TMSFNCSystemPreferences,
  {$ENDIF}
  UDemoLayout;

type
  { the surfaces of the demo, each with its role: the theme gives every role its material }
  TDemoBar = class(TTMSFNCPanel);
  TDemoPane = class(TTMSFNCPanel);
  TDemoPopupContent = class(TTMSFNCPanel);
  TDemoDialogContent = class(TTMSFNCPanel);

  TForm1 = class(TDemoForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FLayout: TDemoLayout;
    FSettings: TTMSFNCPanel;
    FContent: TTMSFNCPanel;
    FBackdrops: array[TTMSFNCWindowBackdrop] of TTMSFNCRadioButton;
    FPreferences: array[TTMSFNCSystemPreference] of TTMSFNCCheckBox;
    FStatus: TTMSFNCHTMLText;
    FPopup: TTMSFNCPopup;
    FPopupButton: TTMSFNCButton;
    procedure CreateSettings;
    procedure CreateContent;
    procedure CreatePopup;
    procedure BackdropClick(Sender: TObject);
    procedure PreferenceClick(Sender: TObject);
    procedure ThemeChanged(Sender: TObject);
    procedure UpdateStatus;
  public
    procedure ShowPopup(Sender: TObject);
    procedure ShowDialog(Sender: TObject);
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
  BackdropCaptions: array[TTMSFNCWindowBackdrop] of string = ('None', 'Auto: the backdrop of the theme', 'Mica',
    'Mica Alt', 'Acrylic', 'Glass');
  PreferenceCaptions: array[TTMSFNCSystemPreference] of string = ('Reduce motion', 'Reduce transparency',
    'Increase contrast', 'Power saving', 'Remote session');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FLayout := TDemoLayout.Create(Self);
  CreateSettings;
  CreateContent;
  CreatePopup;
  TTMSFNCTheme.AddChangeListener(ThemeChanged);
  ThemeManager.WindowBackdrop := wbdAuto;
  UpdateStatus;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener(ThemeChanged);
  FLayout.Free;
end;

procedure TForm1.CreateSettings;
var
  b: TTMSFNCWindowBackdrop;
begin
  FSettings := FLayout.AddSettingsPanel(Self, 300);
  FLayout.AddCaption(FSettings, 'Window backdrop');
  for b := Low(TTMSFNCWindowBackdrop) to High(TTMSFNCWindowBackdrop) do
  begin
    FBackdrops[b] := FLayout.AddRadio(FSettings, BackdropCaptions[b], 'Backdrop', b = wbdAuto, BackdropClick);
    FBackdrops[b].Tag := Ord(b);
  end;
  FLayout.AddCaption(FSettings, 'System preferences');
  FLayout.AddText(FSettings, 'As if the system had them on: materials become solid, motion instant.', 40);
  FPreferences[sprReduceTransparency] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprReduceTransparency], False, PreferenceClick);
  FPreferences[sprIncreaseContrast] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprIncreaseContrast], False, PreferenceClick);
  FPreferences[sprReduceMotion] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprReduceMotion], False, PreferenceClick);
  FPreferences[sprReduceTransparency].Tag := Ord(sprReduceTransparency);
  FPreferences[sprIncreaseContrast].Tag := Ord(sprIncreaseContrast);
  FPreferences[sprReduceMotion].Tag := Ord(sprReduceMotion);
  FLayout.AddCaption(FSettings, 'What shows');
  FStatus := FLayout.AddText(FSettings, '', 80);
end;

procedure TForm1.CreateContent;
var
  bar: TDemoBar;
  pane: TDemoPane;
  card: TTMSFNCPanel;
begin
  FContent := FLayout.AddContentPanel(Self);

  { a bar: tool bars, menu bars, tab strips and status bars have this role }
  bar := TDemoBar.Create(Self);
  bar.Parent := FContent;
  FLayout.Place(bar, daTop, 56, 0, 0, 0, 8);
  bar.Header.Visible := False;
  FPopupButton := FLayout.AddButton(bar, 'Show pop-up', ShowPopup);
  FLayout.Place(FPopupButton, daLeft, 140, 12, 12, 0, 12);
  FLayout.Place(FLayout.AddButton(bar, 'Show dialog', ShowDialog), daLeft, 140, 8, 12, 0, 12);

  { a pane: side navigation and split view panes }
  pane := TDemoPane.Create(Self);
  pane.Parent := FContent;
  FLayout.Place(pane, daLeft, 220, 0, 0, 8, 0);
  pane.Header.Visible := False;
  FLayout.AddCaption(pane, 'Pane');
  FLayout.AddText(pane, 'Navigation and split view panes. Glass themes draw them as glass over what is behind.', 80);

  { cards: content stays solid, so it always reads }
  card := FLayout.AddPanel(FContent, daTop, 150, 0, 0, 0, 8);
  FLayout.AddCaption(card, 'Card');
  FLayout.AddText(card, 'Panels, lists, grids and trees hold content: every theme draws them solid.', 60);
  card := FLayout.AddPanel(FContent, daClient, 0, 0, 0, 0, 0);
  FLayout.AddCaption(card, 'Window');
  FLayout.AddText(card, 'The form shows the window backdrop around the surfaces: Mica (Modern), glass (Glass) or '
    + 'the color of the theme. Move the window: Mica follows the wallpaper behind it.', 80);
end;

procedure TForm1.CreatePopup;
var
  content: TDemoPopupContent;
begin
  content := TDemoPopupContent.Create(Self);
  content.Parent := Self;
  content.Visible := False;
  content.Header.Visible := False;
  content.Width := FLayout.Size(260);
  content.Height := FLayout.Size(150);
  FLayout.AddCaption(content, 'Pop-up');
  FLayout.AddText(content, 'Menus, drop-downs, pickers and toasts: acrylic or glass over the form they open from.', 80);

  FPopup := TTMSFNCPopup.Create(Self);
  FPopup.ContentControl := content;
  FPopup.PlacementControl := FPopupButton;
end;

procedure TForm1.ShowPopup(Sender: TObject);
begin
  FPopup.IsOpen := True;
end;

procedure TForm1.ShowDialog(Sender: TObject);
var
  d: TForm;
  content: TDemoDialogContent;
begin
  d := TForm.CreateNew(Self);
  try
    d.Caption := 'Dialog';
    {$IFDEF FMX}
    d.Position := TFormPosition.OwnerFormCenter;
    {$ELSE}
    d.Position := poOwnerFormCenter;
    {$ENDIF}
    d.Width := FLayout.Size(420);
    d.Height := FLayout.Size(240);
    content := TDemoDialogContent.Create(d);
    content.Parent := d;
    FLayout.Place(content, daClient, 0, 0, 0, 0, 0);
    content.Header.Visible := False;
    FLayout.AddCaption(content, 'Dialog');
    FLayout.AddText(content, 'Dialogs, sheets and run-time editors: glass themes draw them as glass over the form.', 60);
    FLayout.AddButton(content, 'Close', nil).ModalResult := mrOk;
    TTMSFNCSurfacePainter.SetWindowBehind(d, Self);
    d.ShowModal;
  finally
    TTMSFNCSurfacePainter.SetWindowBehind(d, nil);
    d.Free;
  end;
end;

procedure TForm1.BackdropClick(Sender: TObject);
begin
  if not (Sender as TTMSFNCRadioButton).Checked then
    Exit;

  ThemeManager.WindowBackdrop := TTMSFNCWindowBackdrop((Sender as TTMSFNCRadioButton).Tag);
  UpdateStatus;
end;

procedure TForm1.PreferenceClick(Sender: TObject);
const
  Overrides: array[Boolean] of TTMSFNCSystemPreferenceOverride = (spoSystem, spoOn);
begin
  TTMSFNCSystemPreferences.SetOverride(TTMSFNCSystemPreference((Sender as TTMSFNCCheckBox).Tag),
    Overrides[(Sender as TTMSFNCCheckBox).Checked]);
  UpdateStatus;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  if Assigned(FStatus) then
    UpdateStatus;
end;

procedure TForm1.UpdateStatus;
var
  t: TTMSFNCResolvedTheme;
  b: TTMSFNCWindowBackdrop;
  l: TTMSFNCWindowBackdropLimit;
  limits: TTMSFNCWindowBackdropLimits;
  s: string;
begin
  t := TTMSFNCTheme.Resolve(ThemeManager.ActiveTheme);
  b := TTMSFNCWindowBackdropProvider.Requested(ThemeManager.WindowBackdrop, t);
  if b = wbdNone then
    s := 'No window backdrop: the form shows the window color of the theme.'
  else
    s := BackdropCaptions[b] + ' in the title bar and the window.';
  limits := TTMSFNCWindowBackdropProvider.Limits(Self, ThemeManager.WindowBackdrop, t);
  for l := Low(TTMSFNCWindowBackdropLimit) to High(TTMSFNCWindowBackdropLimit) do
    if (l in limits) and (l <> wblCovered) then
      s := s + ' ' + TTMSFNCWindowBackdropProvider.LimitText(l);
  FStatus.Text := s;
end;

initialization
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoBar, sfrBar);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoPane, sfrPane);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoPopupContent, sfrPopup);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoDialogContent, sfrDialog);

end.
