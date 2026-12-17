unit UDemo;

{ TMS FNC UI Pack - Theme Pickers

  The controls an application offers its users to pick a look, all linked to the theme manager of the form (the
  one the header's theme switch drives too): the theme selector with every registered theme and the "follow the
  system" option, the accent selector with the system and theme accents, a swatch selector that sets the accent from
  a palette of your own (TTMSFNCTheme.SetThemeAccent), a segmented control that switches the density and the theme
  logo that shows the logo of the theme in effect. The theme list includes a Light and Dark theme generated from
  brand material (UThemeSamples), which carry a logo. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel,
  VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCEdit, VCL.TMSFNCProgressBar,
  VCL.TMSFNCSwitch, VCL.TMSFNCStackPanel, VCL.TMSFNCCardPanel, VCL.TMSFNCSwatchSelector, VCL.TMSFNCAccentSelector,
  VCL.TMSFNCSegmentedControl, VCL.TMSFNCThemeLogo, VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel,
  FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCEdit, FMX.TMSFNCProgressBar,
  FMX.TMSFNCSwitch, FMX.TMSFNCStackPanel, FMX.TMSFNCCardPanel, FMX.TMSFNCSwatchSelector, FMX.TMSFNCAccentSelector,
  FMX.TMSFNCSegmentedControl, FMX.TMSFNCThemeLogo, FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCSwitch, WEBLib.TMSFNCStackPanel, WEBLib.TMSFNCCardPanel,
  WEBLib.TMSFNCSwatchSelector, WEBLib.TMSFNCAccentSelector, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCThemeLogo,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCThemeSelector,
  {$ENDIF}
  UDemoFrame, UThemeSamples;

type
  TForm1 = class(TDemoFrameForm)
    ThemeCaption: TTMSFNCHTMLText;
    AllThemesSelector: TTMSFNCThemeSelector;
    ThemeNote: TTMSFNCHTMLText;
    AccentCaption: TTMSFNCHTMLText;
    AccentSelector: TTMSFNCAccentSelector;
    PaletteCaption: TTMSFNCHTMLText;
    PaletteSelector: TTMSFNCSwatchSelector;
    DensityCaption: TTMSFNCHTMLText;
    DensitySegmented: TTMSFNCSegmentedControl;
    LogoCaption: TTMSFNCHTMLText;
    ThemeLogo: TTMSFNCThemeLogo;
    LogoNote: TTMSFNCHTMLText;
    PreviewCard: TTMSFNCCardPanel;
    PreviewStack: TTMSFNCStackPanel;
    SampleEdit: TTMSFNCEdit;
    PrimaryButton: TTMSFNCButton;
    StandardButton: TTMSFNCButton;
    SampleCheck: TTMSFNCCheckBox;
    SampleSwitch: TTMSFNCSwitch;
    SampleProgress: TTMSFNCProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure ThemeApplied(Sender: TObject; const AThemeName: string);
    procedure AccentApplied(Sender: TObject; AItemIndex: Integer; AColor: TTMSFNCGraphicsColor);
    procedure PaletteChange(Sender: TObject);
    procedure DensityChange(Sender: TObject);
  private
    procedure ShowState;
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
  { a Light and Dark theme generated from brand material, for the theme list: their logo shows in the content }
  RegisterThemeSample(0);
  DensitySegmented.ItemIndex := Ord(ThemeManager.Density);
  ShowState;
end;

procedure TForm1.ThemeApplied(Sender: TObject; const AThemeName: string);
begin
  ShowState;
end;

procedure TForm1.AccentApplied(Sender: TObject; AItemIndex: Integer; AColor: TTMSFNCGraphicsColor);
begin
  ShowState;
end;

procedure TForm1.PaletteChange(Sender: TObject);
begin
  if PaletteSelector.ItemIndex >= 0 then
    TTMSFNCTheme.SetThemeAccent(ThemeManager.ActiveTheme, PaletteSelector.SelectedColor);
  ShowState;
end;

procedure TForm1.DensityChange(Sender: TObject);
begin
  if DensitySegmented.ItemIndex >= 0 then
    ThemeManager.Density := TTMSFNCThemeDensity(DensitySegmented.ItemIndex);
  ShowState;
end;

{ the theme in effect and where its accent comes from }
procedure TForm1.ShowState;
var
  s: string;
  accent: TTMSFNCGraphicsColor;
  follows: Boolean;
begin
  s := ThemeManager.Theme;
  if ThemeManager.FollowSystem then
    s := s + ' (system)';
  accent := TTMSFNCTheme.ThemeAccent(ThemeManager.ActiveTheme, follows);
  if follows then
    s := s + ', system accent'
  else if accent <> gcNull then
    s := s + ', accent ' + TTMSFNCGraphics.ColorToHTML(accent)
  else
    s := s + ', theme accent';
  ShowLastAction(s);
end;

end.
