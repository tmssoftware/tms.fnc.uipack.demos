unit UDemo;

{ TMS FNC UI Pack - Brand Studio

  A theme generated from brand material: TTMSFNCThemeGenerator turns the colours, fonts, corners and logo of a company
  (a recipe) into an ordinary Light and Dark theme for every FNC control, readable in both modes. Pick one of the
  sample recipes (UThemeSamples: name, primary and secondary colour, neutral greys, corners, body font and an SVG
  logo as a data URI), import design tokens from CSS custom properties into the recipe (ImportTokens), save the
  themes as a theme file (SaveThemesToText) or open one (TTMSFNCTheme.LoadFromText). The selector in the header picks
  light, dark or the mode of Windows (Kind tskModes); the title bar can take the theme's accent (TitleBar tbAccent).
  The board shows the theme in effect: its logo (TTMSFNCThemeLogo, the Dark theme holds the logo for dark
  backgrounds), its colours and font, next to a small app in the theme. WEB: no files are opened or saved. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCLooks,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCEdit, VCL.TMSFNCProgressBar,
  VCL.TMSFNCListBox, VCL.TMSFNCCustomTreeView, VCL.TMSFNCThemeLogo, VCL.TMSFNCThemeGenerator, VCL.TMSFNCTheme,
  VCL.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCLooks,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCEdit, FMX.TMSFNCProgressBar,
  FMX.TMSFNCListBox, FMX.TMSFNCCustomTreeView, FMX.TMSFNCThemeLogo, FMX.TMSFNCThemeGenerator, FMX.TMSFNCTheme,
  FMX.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.Dialogs,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCLooks, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCEdit, WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCListBox,
  WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCThemeLogo, WEBLib.TMSFNCThemeGenerator, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCThemeSelector,
  {$ENDIF}
  UDemoLayout, UThemeSamples;

type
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
    FGenerator: TTMSFNCThemeGenerator;
    FBaseTheme: string;
    FThemeText: string;
    FSettings: TTMSFNCPanel;
    FContent: TTMSFNCPanel;
    FSamples: TTMSFNCListBox;
    FTitleCheck: TTMSFNCCheckBox;
    FLogo: TTMSFNCThemeLogo;
    FAppLogo: TTMSFNCThemeLogo;
    FSwatches: array[0..4] of TTMSFNCHTMLText;
    FAppTitle: TTMSFNCHTMLText;
    FInfo: TTMSFNCHTMLText;
    FStatus: TTMSFNCHTMLText;
    FUpdating: Boolean;
    procedure CreateSettings;
    procedure CreateContent;
    procedure CreateApp(AParent: TTMSFNCPanel);
    procedure UseThemes(const AText: string);
    procedure ApplyTheme(const AName: string);
    procedure GenerateThemes;
    procedure ShowTheme;
    procedure SampleSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
    procedure ThemeApplied(Sender: TObject; const AThemeName: string);
    procedure SettingChanged(Sender: TObject);
    procedure TokensClick(Sender: TObject);
    {$IFNDEF WEBLIB}
    procedure OpenClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
    {$ENDIF}
  public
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
  { design tokens as a web designer hands them over: CSS custom properties }
  SampleTokens =
    ':root {'#13#10 +
    '  --color-primary: #0F766E;'#13#10 +
    '  --color-secondary: #F59E0B;'#13#10 +
    '  --color-success: #15803D;'#13#10 +
    '  --color-warning: #B45309;'#13#10 +
    '  --color-error: #B91C1C;'#13#10 +
    '  --font-body: "Segoe UI", sans-serif;'#13#10 +
    '  --radius-control: 8px;'#13#10 +
    '}'#13#10;
  { the colours of the theme the board shows: the primary colour of a recipe is the Accent, the secondary the Info }
  SwatchTokens: array[0..4] of string = ('Accent', 'Info', 'Success', 'Warning', 'Error');
  {$IFNDEF WEBLIB}
  ThemeFileFilter = 'Theme files (*.fnctheme)|*.fnctheme';
  {$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  FLayout := TDemoLayout.Create(Self);
  FGenerator := TTMSFNCThemeGenerator.Create;
  FBaseTheme := ThemeManager.Theme;
  DemoThemeSelector.OnAfterApplyTheme := {$IFDEF WEBLIB}@{$ENDIF}ThemeApplied;
  CreateSettings;
  CreateContent;
  SettingChanged(nil);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FGenerator.Free;
end;

procedure TForm1.CreateSettings;
var
  I: Integer;
begin
  FSettings := FLayout.AddSettingsPanel(Self, 280);

  FLayout.AddCaption(FSettings, 'Theme from brand', 8);
  FSamples := TTMSFNCListBox.Create(Self);
  FSamples.Parent := FSettings;
  FLayout.Place(FSamples, daTop, 200, 16, 0, 16, 0);
  FSamples.Header.Visible := False;
  FSamples.Look := lkModern;
  FSamples.ItemsAppearance.HeightMode := lihmFixed;
  FSamples.ItemsAppearance.FixedHeight := FLayout.Size(28);
  FSamples.Items.Add.Text := 'Modern (no brand)';
  for I := 0 to ThemeSampleCount - 1 do
    FSamples.Items.Add.Text := ThemeSampleName(I);
  FSamples.ItemIndex := 0;
  FSamples.OnItemSelected := {$IFDEF WEBLIB}@{$ENDIF}SampleSelected;
  { a browser draws its own title bar }
  {$IFNDEF WEBLIB}
  FTitleCheck := FLayout.AddCheck(FSettings, 'Title bar in the accent colour', True, SettingChanged);
  {$ENDIF}

  FLayout.AddCaption(FSettings, 'Make it yours', 8);
  {$IFDEF WEBLIB}
  FLayout.AddButton(FSettings, 'Import CSS design tokens', @TokensClick).Default := True;
  {$ELSE}
  FLayout.AddButton(FSettings, 'Import CSS design tokens', TokensClick).Default := True;
  FLayout.AddButton(FSettings, 'Open a theme file...', OpenClick);
  FLayout.AddButton(FSettings, 'Save the themes as...', SaveClick);
  {$ENDIF}
end;

procedure TForm1.CreateContent;
var
  board, card: TTMSFNCPanel;
  I: Integer;
begin
  FContent := FLayout.AddContentPanel(Self);

  { the board: the logo, the colours and the font of the theme in effect }
  board := FLayout.AddPanel(FContent, daLeft, 330, 0, 0, 16, 0);
  board.Fill.Kind := gfkNone;
  board.Stroke.Kind := gskNone;
  FLayout.AddCaption(board, 'Logo', 12);
  FLogo := TTMSFNCThemeLogo.Create(Self);
  FLogo.Parent := board;
  FLayout.Place(FLogo, daTop, 56, 16, 4, 16, 4);
  FLogo.HorizontalAlign := gtaLeading;

  FLayout.AddCaption(board, 'Colours', 12);
  for I := 0 to High(FSwatches) do
  begin
    FSwatches[I] := TTMSFNCHTMLText.Create(Self);
    FSwatches[I].Parent := board;
    FLayout.Place(FSwatches[I], daTop, 30, 16, 2, 16, 2);
    { a swatch shows the colour itself, not the colours a theme gives a text }
    FSwatches[I].ThemingEnabled := False;
    FSwatches[I].Fill.Kind := gfkSolid;
    FSwatches[I].Stroke.Kind := gskSolid;
    FSwatches[I].VerticalTextAlign := gtaCenter;
  end;
  FInfo := FLayout.AddText(board, '', 100);

  { the app in the theme }
  card := FLayout.AddPanel(FContent, daClient, 0, 0, 0, 0, 0);
  CreateApp(card);

  FStatus := FLayout.AddText(FContent, '', 36);
  FLayout.Place(FStatus, daBottom, 36, 0, 8, 0, 0);
end;

procedure TForm1.CreateApp(AParent: TTMSFNCPanel);
var
  bar, row: TTMSFNCPanel;
  e: TTMSFNCEdit;
  b: TTMSFNCButton;
  pb: TTMSFNCProgressBar;
begin
  bar := FLayout.AddPanel(AParent, daTop, 52, 0, 0, 0, 8);
  FAppLogo := TTMSFNCThemeLogo.Create(Self);
  FAppLogo.Parent := bar;
  FLayout.Place(FAppLogo, daClient, 0, 12, 8, 12, 8);
  FAppLogo.HorizontalAlign := gtaLeading;
  FAppTitle := FLayout.AddText(bar, '<b>Table booking</b>', 0);
  FLayout.Place(FAppTitle, daClient, 0, 16, 8, 0, 8);
  FAppTitle.VerticalTextAlign := gtaCenter;
  FLayout.AddCaption(AParent, 'Book a table', 8);
  e := TTMSFNCEdit.Create(Self);
  e.Parent := AParent;
  FLayout.Place(e, daTop, 32, 16, 4, 16, 4);
  e.Text := 'Friday, 8 pm';
  e := TTMSFNCEdit.Create(Self);
  e.Parent := AParent;
  FLayout.Place(e, daTop, 32, 16, 4, 16, 4);
  {$IFDEF FMX}
  e.TextPrompt := 'Your name';
  {$ELSE}
  e.TextHint := 'Your name';
  {$ENDIF}
  FLayout.AddCheck(AParent, 'Window seat', True, nil);
  FLayout.AddCheck(AParent, 'Remind me the day before', False, nil);
  FLayout.AddText(AParent, 'Tables left tonight', 0);
  pb := TTMSFNCProgressBar.Create(Self);
  pb.Parent := AParent;
  FLayout.Place(pb, daTop, 20, 16, 4, 16, 4);
  pb.Value := 30;
  row := FLayout.AddPanel(AParent, daBottom, 36, 16, 8, 16, 12);
  row.Fill.Kind := gfkNone;
  row.Stroke.Kind := gskNone;
  b := FLayout.AddButton(row, 'Book', nil);
  FLayout.Place(b, daRight, 100, 8, 0, 0, 0);
  b.Default := True;
  b := FLayout.AddButton(row, 'Later', nil);
  FLayout.Place(b, daRight, 100, 8, 0, 0, 0);
end;

{ registers the themes of a theme file (a Light theme with its Dark theme) and applies them }
procedure TForm1.UseThemes(const AText: string);
begin
  ApplyTheme(TTMSFNCTheme.LoadFromText(AText));
  FThemeText := AText;
end;

{ applies a theme in the mode in effect; the manager takes the other mode when it follows the system }
procedure TForm1.ApplyTheme(const AName: string);
var
  t: TTMSFNCResolvedTheme;
  n: string;
begin
  t := TTMSFNCTheme.Resolve(ThemeManager.ActiveTheme);
  n := TTMSFNCTheme.ThemeForMode(AName, Assigned(t) and (t.Mode = tmDark));
  { a theme registered again under the same name: applied again }
  if SameText(ThemeManager.Theme, n) then
    ThemeManager.Refresh
  else
    ThemeManager.Theme := n;
  ShowTheme;
end;

{ the recipe of the generator as a Light and a Dark theme }
procedure TForm1.GenerateThemes;
begin
  GiveThemeLogos(FGenerator);
  UseThemes(FGenerator.SaveThemesToText);
end;

procedure TForm1.ShowTheme;
var
  n, font: string;
  t: TTMSFNCResolvedTheme;
  d: TTMSFNCThemeDefinition;
  c: TTMSFNCGraphicsColor;
  hasLogo: Boolean;
  I: Integer;
begin
  n := ThemeManager.ActiveTheme;
  for I := 0 to High(FSwatches) do
  begin
    c := TTMSFNCTheme.EvaluateColor('@' + SwatchTokens[I], n);
    FSwatches[I].Fill.Color := c;
    FSwatches[I].Stroke.Color := c;
    { demo-colors: the text on a swatch is black or white, whichever reads on the colour }
    if TTMSFNCTheme.ContrastRatio(gcWhite, c) >= 4.5 then
      FSwatches[I].Font.Color := gcWhite
    else
      FSwatches[I].Font.Color := gcBlack;
    FSwatches[I].Text := '&nbsp;&nbsp;<b>' + SwatchTokens[I] + '</b>&nbsp;&nbsp;' +
      UpperCase(TTMSFNCGraphics.ColorToHTML(c));
  end;

  d := TTMSFNCTheme.FindTheme(n);
  hasLogo := Assigned(d) and (d.Logo <> '');
  FAppLogo.Visible := hasLogo;
  FAppTitle.Visible := not hasLogo;

  font := '';
  t := TTMSFNCTheme.Resolve(n);
  if Assigned(t) then
    font := t.FontFamily;
  if font = '' then
    font := 'the default font';
  FInfo.Text := '<b>' + n + '</b><br>Font: ' + font + '<br>A theme from brand has its primary colour as the ' +
    'Accent, its secondary colour as Info.';
  if not hasLogo then
    FInfo.Text := FInfo.Text + '<br>No logo: pick a theme from brand.';
  FStatus.Text := 'Theme <b>' + n + '</b>: Light, Dark or Auto in the header picks the mode of ' +
    TTMSFNCTheme.ThemeFamily(n) + '.';
end;

procedure TForm1.SampleSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
begin
  if FUpdating or not Assigned(AItem) then
    Exit;
  if FSamples.ItemIndex <= 0 then
  begin
    FThemeText := '';
    ApplyTheme(FBaseTheme);
    Exit;
  end;
  LoadThemeSample(FGenerator, FSamples.ItemIndex - 1);
  GenerateThemes;
end;

procedure TForm1.ThemeApplied(Sender: TObject; const AThemeName: string);
begin
  ShowTheme;
end;

procedure TForm1.SettingChanged(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  if FTitleCheck.Checked then
    ThemeManager.TitleBar := tbAccent
  else
    ThemeManager.TitleBar := tbSystem;
  {$ENDIF}
  ShowTheme;
end;

procedure TForm1.TokensClick(Sender: TObject);
var
  n: Integer;
begin
  { the tokens go into the recipe of the sample picked, else into a new one }
  if FSamples.ItemIndex <= 0 then
  begin
    FGenerator.Clear;
    FGenerator.Name := 'Tokens';
  end;
  n := FGenerator.ImportTokens(SampleTokens);
  GenerateThemes;
  FStatus.Text := IntToStr(n) + ' tokens taken from the CSS sample (--color-primary, --color-secondary, ...) into ' +
    'the recipe <b>' + FGenerator.Name + '</b>: its themes follow them.';
end;

{$IFNDEF WEBLIB}
procedure TForm1.OpenClick(Sender: TObject);
var
  f: string;
  s: TStringList;
begin
  f := '';
  if not TTMSFNCUtils.SelectFile(f, '', ThemeFileFilter) or (f = '') then
    Exit;
  s := TStringList.Create;
  try
    s.LoadFromFile(f, TEncoding.UTF8);
    try
      UseThemes(s.Text);
    except
      on E: Exception do
      begin
        FStatus.Text := 'Not a theme file: ' + E.Message;
        Exit;
      end;
    end;
    FUpdating := True;
    FSamples.ItemIndex := -1;
    FUpdating := False;
  finally
    s.Free;
  end;
end;

procedure TForm1.SaveClick(Sender: TObject);
var
  f: string;
  s: TStringList;
begin
  if FThemeText = '' then
  begin
    FStatus.Text := 'There are no themes to save: pick a theme from brand first.';
    Exit;
  end;
  f := TTMSFNCTheme.ThemeFamily(ThemeManager.ActiveTheme) + '.fnctheme';
  if not TTMSFNCUtils.SaveFile(f, ThemeFileFilter) or (f = '') then
    Exit;
  s := TStringList.Create;
  try
    s.Text := FThemeText;
    s.SaveToFile(f, TEncoding.UTF8);
  finally
    s.Free;
  end;
  FStatus.Text := 'Saved as <b>' + f + '</b>: TTMSFNCTheme.LoadFromFile, the theme editor or the CustomTheme of a ' +
    'theme manager take it.';
end;
{$ENDIF}

end.
