unit UDemo;

{ TMS FNC UI Pack - Brand Studio

  A theme generated from brand material: TTMSFNCThemeGenerator turns the colours, fonts, corners and logo of a company
  (a recipe) into an ordinary Light and Dark theme for every FNC control, readable in both modes. Pick one of the
  sample recipes (UThemeSamples: name, primary and secondary colour, neutral greys, corners, body font and an SVG
  logo as a data URI), import design tokens from CSS custom properties into the recipe (ImportTokens), save the
  themes as a theme file (SaveThemesToText) or open one (TTMSFNCTheme.LoadFromText). Light, Dark or Auto in the
  header picks the mode; the title bar can take the theme's accent (TitleBar tbAccent). The board shows the theme in
  effect: its logo (TTMSFNCThemeLogo, the Dark theme holds the logo for dark backgrounds), its colours and font, next
  to a small app in the theme. WEB: no files are opened or saved, the browser draws its own title bar. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCLooks, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCEdit,
  VCL.TMSFNCProgressBar, VCL.TMSFNCListBox, VCL.TMSFNCCustomTreeView, VCL.TMSFNCThemeLogo,
  VCL.TMSFNCThemeGenerator, VCL.TMSFNCTheme,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCLooks, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCEdit,
  FMX.TMSFNCProgressBar, FMX.TMSFNCListBox, FMX.TMSFNCCustomTreeView, FMX.TMSFNCThemeLogo,
  FMX.TMSFNCThemeGenerator, FMX.TMSFNCTheme,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCLooks, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCEdit, WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCListBox,
  WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCThemeLogo, WEBLib.TMSFNCThemeGenerator, WEBLib.TMSFNCTheme,
  {$ENDIF}
  UDemoFrame, UThemeSamples;

type
  TForm1 = class(TDemoFrameForm)
    BrandCaption: TTMSFNCHTMLText;
    SampleList: TTMSFNCListBox;
    TitleCheck: TTMSFNCCheckBox;
    MakeCaption: TTMSFNCHTMLText;
    TokensButton: TTMSFNCButton;
    OpenButton: TTMSFNCButton;
    SaveButton: TTMSFNCButton;
    BoardColumn: TTMSFNCPanel;
    LogoCaption: TTMSFNCHTMLText;
    BrandLogo: TTMSFNCThemeLogo;
    ColoursCaption: TTMSFNCHTMLText;
    AccentSwatch: TTMSFNCHTMLText;
    InfoSwatch: TTMSFNCHTMLText;
    SuccessSwatch: TTMSFNCHTMLText;
    WarningSwatch: TTMSFNCHTMLText;
    ErrorSwatch: TTMSFNCHTMLText;
    ThemeInfo: TTMSFNCHTMLText;
    AppCard: TTMSFNCPanel;
    AppBar: TTMSFNCPanel;
    AppLogo: TTMSFNCThemeLogo;
    AppTitle: TTMSFNCHTMLText;
    BookCaption: TTMSFNCHTMLText;
    DateEdit: TTMSFNCEdit;
    GuestEdit: TTMSFNCEdit;
    WindowCheck: TTMSFNCCheckBox;
    RemindCheck: TTMSFNCCheckBox;
    TablesText: TTMSFNCHTMLText;
    TablesProgress: TTMSFNCProgressBar;
    BookRow: TTMSFNCPanel;
    BookButton: TTMSFNCButton;
    LaterButton: TTMSFNCButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SampleSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
    procedure SettingChange(Sender: TObject);
    procedure TokensClick(Sender: TObject);
    procedure OpenClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
  private
    FGenerator: TTMSFNCThemeGenerator;
    FBaseTheme: string;
    {$IFNDEF WEBLIB}
    { the themes in effect as a theme file, for Save }
    FThemeText: string;
    {$ENDIF}
    FUpdating: Boolean;
    procedure ThemeApplied(Sender: TObject; const AThemeName: string);
    procedure UseThemes(const AText: string);
    procedure ApplyTheme(const AName: string);
    procedure GenerateThemes;
    procedure ShowTheme;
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
var
  I: Integer;
begin
  FGenerator := TTMSFNCThemeGenerator.Create;
  FBaseTheme := ThemeManager.Theme;
  ThemeModeSelector.OnAfterApplyTheme := {$IFDEF WEBLIB}@{$ENDIF}ThemeApplied;
  { the recipes of UThemeSamples, after the theme without a brand }
  SampleList.Items.Add.Text := 'Modern (no brand)';
  for I := 0 to ThemeSampleCount - 1 do
    SampleList.Items.Add.Text := ThemeSampleName(I);
  SampleList.ItemIndex := 0;
  {$IFDEF WEBLIB}
  { a browser draws its own title bar, and a page opens or saves no files }
  TitleCheck.Visible := False;
  OpenButton.Visible := False;
  SaveButton.Visible := False;
  {$ENDIF}
  SettingChange(nil);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FGenerator.Free;
end;

{ registers the themes of a theme file (a Light theme with its Dark theme) and applies them }
procedure TForm1.UseThemes(const AText: string);
begin
  ApplyTheme(TTMSFNCTheme.LoadFromText(AText));
  {$IFNDEF WEBLIB}
  FThemeText := AText;
  {$ENDIF}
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
  swatches: array[0..4] of TTMSFNCHTMLText;
  I: Integer;
begin
  n := ThemeManager.ActiveTheme;
  swatches[0] := AccentSwatch;
  swatches[1] := InfoSwatch;
  swatches[2] := SuccessSwatch;
  swatches[3] := WarningSwatch;
  swatches[4] := ErrorSwatch;
  for I := 0 to High(swatches) do
  begin
    c := TTMSFNCTheme.EvaluateColor('@' + SwatchTokens[I], n);
    swatches[I].Fill.Color := c;
    swatches[I].Stroke.Color := c;
    { demo-colors: the text on a swatch is black or white, whichever reads on the colour }
    if TTMSFNCTheme.ContrastRatio(gcWhite, c) >= 4.5 then
      swatches[I].Font.Color := gcWhite
    else
      swatches[I].Font.Color := gcBlack;
    swatches[I].Text := '&nbsp;&nbsp;<b>' + SwatchTokens[I] + '</b>&nbsp;&nbsp;' +
      UpperCase(TTMSFNCGraphics.ColorToHTML(c));
  end;

  d := TTMSFNCTheme.FindTheme(n);
  hasLogo := Assigned(d) and (d.Logo <> '');
  AppLogo.Visible := hasLogo;
  AppTitle.Visible := not hasLogo;

  font := '';
  t := TTMSFNCTheme.Resolve(n);
  if Assigned(t) then
    font := t.FontFamily;
  if font = '' then
    font := 'the default font';
  ThemeInfo.Text := '<b>' + n + '</b><br>Font: ' + font + '<br>A theme from brand has its primary colour as the ' +
    'Accent, its secondary colour as Info.';
  if not hasLogo then
    ThemeInfo.Text := ThemeInfo.Text + '<br>No logo: pick a theme from brand.';
  ThemeInfo.Text := ThemeInfo.Text + '<br>Light, Dark or Auto in the header picks the mode of ' +
    TTMSFNCTheme.ThemeFamily(n) + '.';
  ShowLastAction('Theme ' + n);
end;

procedure TForm1.SampleSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
begin
  if FUpdating or not Assigned(AItem) then
    Exit;
  if SampleList.ItemIndex <= 0 then
  begin
    {$IFNDEF WEBLIB}
    FThemeText := '';
    {$ENDIF}
    ApplyTheme(FBaseTheme);
    Exit;
  end;
  LoadThemeSample(FGenerator, SampleList.ItemIndex - 1);
  GenerateThemes;
end;

procedure TForm1.ThemeApplied(Sender: TObject; const AThemeName: string);
begin
  ShowTheme;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  if TitleCheck.Checked then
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
  if SampleList.ItemIndex <= 0 then
  begin
    FGenerator.Clear;
    FGenerator.Name := 'Tokens';
  end;
  n := FGenerator.ImportTokens(SampleTokens);
  GenerateThemes;
  ShowLastAction(IntToStr(n) + ' CSS tokens into ' + FGenerator.Name);
end;

procedure TForm1.OpenClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
  s: TStringList;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  f := '';
  if not TTMSFNCUtils.SelectFile(f, '', ThemeFileFilter) or (f = '') then
    Exit;
  s := TStringList.Create;
  try
    s.LoadFromFile(f, TEncoding.UTF8);
    try
      UseThemes(s.Text);
    except
      on Exception do
      begin
        ShowLastAction('Not a theme file: ' + ExtractFileName(f));
        Exit;
      end;
    end;
    FUpdating := True;
    SampleList.ItemIndex := -1;
    FUpdating := False;
  finally
    s.Free;
  end;
  {$ENDIF}
end;

procedure TForm1.SaveClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
  s: TStringList;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  if FThemeText = '' then
  begin
    ShowLastAction('Pick a theme from brand first');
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
  ShowLastAction('Saved as ' + ExtractFileName(f));
  {$ENDIF}
end;

end.
