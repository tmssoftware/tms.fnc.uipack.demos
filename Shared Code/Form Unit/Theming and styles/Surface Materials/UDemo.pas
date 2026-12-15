unit UDemo;

{ TMS FNC UI Pack - Surface Materials

  The surface materials of the built-in themes, live over real content. A travel journal scrolls under a glass bar
  and a frosted card, beside a glass pane whose selected day is a lens of clear glass; the three glass presets (Clear,
  Tinted, Frosted) lie over a swell chart that a native paint box draws: the paint box tells the glass that it changed
  (TTMSFNCSurfaceScene.Changed). Around them the window shows its backdrop. Pick a theme in the header (Glass Light
  and Dark: glass on the window, bars, panes, pop-ups and dialogs, frosted cards and clear controls; Fluent Light and
  Dark: a Mica window and solid surfaces), a window backdrop and the system preferences on the left: 'What shows'
  names the backdrop asked for and the one shown, and for every surface the material it draws, the canvas it draws it
  on and why it falls back. Above the journal are the parts of the theme: the ready-made sets of
  TTMSFNCTheme.AspectsPresets (TTMSFNCThemeManager.Aspects: the full theme, only its colors, its colors and glass, only
  its glass) and Corners, Shadows and Edges; the surfaces, buttons, lists and the edit follow at once, and so do the
  journal and the chart, which draw themselves. On the web the page is the window and the browser blurs what is
  behind the glass live. }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.Variants, System.Classes, System.Math,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCComboBox, VCL.TMSFNCEdit,
  VCL.TMSFNCTheme, VCL.TMSFNCThemeSelector, VCL.TMSFNCPopup, VCL.TMSFNCLooks, VCL.TMSFNCSurfaceRendering,
  {$ENDIF}
  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, System.Math,
  FMX.Types, FMX.Forms, FMX.Controls, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCComboBox, FMX.TMSFNCEdit,
  FMX.TMSFNCTheme, FMX.TMSFNCThemeSelector, FMX.TMSFNCPopup, FMX.TMSFNCLooks, FMX.TMSFNCSurfaceRendering,
  {$ENDIF}
  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, Math, JS, Web, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.Dialogs,
  WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCTheme, WEBLib.TMSFNCThemeSelector,
  WEBLib.TMSFNCPopup, WEBLib.TMSFNCLooks, WEBLib.TMSFNCSurfaceRendering,
  {$ENDIF}
  UDemoLayout;

type
  { the surfaces of the demo, each with its role: the theme gives every role its material }
  TDemoBar = class(TTMSFNCPanel)
  public
    { where its body starts: below the room its shadow takes at the top (in pixels at its paint scale) }
    function BodyTop: Single;
  end;
  TDemoCard = class(TTMSFNCPanel);
  TDemoLens = class(TTMSFNCPanel);
  TDemoPopupContent = class(TTMSFNCPanel);
  TDemoDialogContent = class(TTMSFNCPanel);

  { a glass preset: the material it is given, whatever the theme gives its role }
  TDemoPreset = class(TTMSFNCPanel)
  public
    property SurfaceMaterial;
  end;

  { a host that places its floating children (a bar over the journal, a card, the presets) when its size changes }
  TDemoStage = class(TTMSFNCPanel)
  private
    FOnLayout: TNotifyEvent;
  public
    procedure Resize; override;
    property OnLayout: TNotifyEvent read FOnLayout write FOnLayout;
  end;

  { the navigation pane: a stage, so its rows and the lens of the selected row follow its size }
  TDemoPane = class(TDemoStage);

  { the colors the journal and the swell chart draw with }
  TDemoInk = record
    Surface, Text, TextSecondary: TTMSFNCGraphicsColor;
    SurfaceOpacity: Single;
    Swell: array[0..2] of TTMSFNCGraphicsColor;
  end;

  { the content of the journal: the photos of five days on the coast, drawn in two columns that scroll under the
    bar and the card; the content repeats, so it scrolls on without an end }
  TDemoJournal = class(TTMSFNCCustomControl)
  private
    FOffset: Single;
    FPeriod: Single;
    FFontName: string;
    FBar: TDemoBar;
    FOnScroll: TNotifyEvent;
    FOnUserScroll: TNotifyEvent;
    procedure SetOffset(const Value: Single);
    procedure SetBar(const Value: TDemoBar);
    function LogicalWidth: Single;
    function PhotoHeight: Single;
    function RowHeight: Single;
    procedure DrawDay(AGraphics: TTMSFNCGraphics; ATheme: TTMSFNCResolvedTheme; const AInk: TDemoInk; ADay: Integer;
      AX, AY, AScale: Single);
  protected
    procedure Draw(AGraphics: TTMSFNCGraphics; ARect: TRectF); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure HandleMouseWheel(Shift: TShiftState; WheelDelta: Integer; var Handled: Boolean); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Resize; override;
    function DayHeight: Single;
    function Period: Single;
    function CurrentDay: Integer;
    function CurrentPhoto: Integer;
    function DayOffset(ADay: Integer): Single;
    function PhotoOffset(APhoto: Integer): Single;
    function NextStop: Single;
    property Offset: Single read FOffset write SetOffset;
    property FontName: string read FFontName write FFontName;
    { the bar pinned to its top edge: the viewport starts at the bar's body }
    property Bar: TDemoBar read FBar write SetBar;
    property OnScroll: TNotifyEvent read FOnScroll write FOnScroll;
    { the user scrolls with the wheel }
    property OnUserScroll: TNotifyEvent read FOnUserScroll write FOnUserScroll;
  end;

  TForm1 = class(TDemoForm)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TTMSFNCPanel;
    DemoTitle: TTMSFNCHTMLText;
    DemoDescription: TTMSFNCHTMLText;
    DemoThemeSelector: TTMSFNCThemeSelector;
    DemoContent: TTMSFNCPanel;
    DemoParts: TTMSFNCPanel;
    ApplyCaption: TTMSFNCHTMLText;
    ApplyCombo: TTMSFNCComboBox;
    CornersCaption: TTMSFNCHTMLText;
    CornersCombo: TTMSFNCComboBox;
    ShadowsCaption: TTMSFNCHTMLText;
    ShadowsCombo: TTMSFNCComboBox;
    EdgesCaption: TTMSFNCHTMLText;
    EdgesCombo: TTMSFNCComboBox;
    PhotoSearch: TTMSFNCEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ApplyComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure CornersComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure ShadowsComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure EdgesComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure PhotoSearchChange(Sender: TObject);
  private
    FLayout: TDemoLayout;
    FSettings: TTMSFNCPanel;
    FBackdrops: array[TTMSFNCWindowBackdrop] of TTMSFNCRadioButton;
    FPreferences: array[TTMSFNCSystemPreference] of TTMSFNCCheckBox;
    FWindowStatus: TTMSFNCHTMLText;
    FSurfaceStatus: TTMSFNCHTMLText;
    FJournalStage: TDemoStage;
    FJournal: TDemoJournal;
    FBar: TDemoBar;
    FPlayButton: TTMSFNCButton;
    FPopupButton: TTMSFNCButton;
    FDialogButton: TTMSFNCButton;
    FCard: TDemoCard;
    FCardTitle: TTMSFNCHTMLText;
    FCardText: TTMSFNCHTMLText;
    FPane: TDemoPane;
    FPaneTitle: TTMSFNCHTMLText;
    FLens: TDemoLens;
    FLensY: Single;
    FDays: array of TTMSFNCHTMLText;
    FDay: Integer;
    FPresetStage: TDemoStage;
    FWaves: TPaintBox;
    FPhase: Single;
    FGlideFrom, FGlideTo, FPhaseFrom: Single;
    FPresets: array of TDemoPreset;
    FPresetUses: array of TTMSFNCHTMLText;
    FWindowChip: TDemoCard;
    FWindowText: TTMSFNCHTMLText;
    FPopup: TTMSFNCPopup;
    FPopupContent: TDemoPopupContent;
    FTicker: TTimer;
    FTicks: Integer;
    FPaused: Boolean;
    FPhoto: Integer;
    FFound: Integer;
    {$IFDEF WEBLIB}
    FDialog: TDemoDialogContent;
    procedure CloseDialog(Sender: TObject);
    {$ENDIF}
    procedure ShowParts;
    procedure CreateSettings;
    procedure CreateContent;
    procedure CreateJournal(AParent: TDemoParent);
    procedure CreatePane(AParent: TDemoParent);
    procedure CreatePresets(AParent: TDemoParent);
    procedure CreateWindowSample(AParent: TDemoParent);
    procedure CreatePopup;
    procedure FillDialog(AContent: TDemoDialogContent);
    function Logical(AValue: Single): Single;
    procedure PlaceAt(AControl: TControl; X, Y, W, H: Single);
    function NewText(AParent: TDemoParent; const AText: string; ARole: TTMSFNCGraphicsTextRole): TTMSFNCHTMLText;
    function ThemeNow: TTMSFNCResolvedTheme;
    procedure JournalLayout(Sender: TObject);
    procedure PaneLayout(Sender: TObject);
    procedure PresetLayout(Sender: TObject);
    procedure JournalScrolled(Sender: TObject);
    procedure UserScrolled(Sender: TObject);
    procedure JournalStep(Sender: TObject; AID: Integer; AValue: Single);
    procedure GlideStep(Sender: TObject; AID: Integer; AValue: Single);
    procedure Glide(ATarget: Single; AStep: TTMSFNCMotionStepEvent);
    procedure GlideTo(AOffset: Single);
    procedure LensStep(Sender: TObject; AID: Integer; AValue: Single);
    procedure MoveLens(ADay: Integer);
    procedure DayClick(Sender: TObject);
    procedure MenuClick(Sender: TObject);
    procedure PlayClick(Sender: TObject);
    {$IFDEF FMX}
    procedure WavesPaint(Sender: TObject; Canvas: TCanvas);
    {$ELSE}
    procedure WavesPaint(Sender: TObject);
    {$ENDIF}
    procedure RepaintWaves;
    procedure Tick(Sender: TObject);
    procedure BackdropClick(Sender: TObject);
    procedure GlassClick(Sender: TObject);
    procedure PreferenceClick(Sender: TObject);
    procedure ThemeChanged(Sender: TObject);
    procedure UpdatePlayButton;
    procedure UpdateCard;
    function LimitReason(ALimit: TTMSFNCWindowBackdropLimit; ATheme: TTMSFNCResolvedTheme): string;
    procedure UpdateStatus;
    procedure UpdateSurfaceStatus;
    function SurfaceText(AControl: TControl; ATheme: TTMSFNCResolvedTheme): string;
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
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

type
  { a landscape the journal draws for a photo: its sky, sun, two ridges and the ground or the sea, as $RRGGBB }
  TDemoScene = record
    SkyTop, SkyBottom, Sun, Far, Near, Ground: Cardinal;
  end;

  TDemoPhoto = record
    Title, Time: string;
    Scene: Integer;
    Water: Boolean;
    SunX, Seed: Single;
  end;

  TDemoDay = record
    Name, Distance: string;
  end;

const
  BackdropCaptions: array[TTMSFNCWindowBackdrop] of string = ('None', 'Auto: the backdrop of the theme', 'Mica',
    'Mica Alt', 'Acrylic', 'Glass');
  BackdropNames: array[TTMSFNCWindowBackdrop] of string = ('None', 'Auto', 'Mica', 'Mica Alt', 'Acrylic', 'Glass');
  { the window glass: its caption, the width of its radio button in pixels at 96 DPI and its status text }
  GlassCaptions: array[TTMSFNCWindowGlass] of string = ('Subtle', 'Standard', 'Clear');
  GlassWidths: array[TTMSFNCWindowGlass] of Integer = (84, 100, 84);
  GlassTexts: array[TTMSFNCWindowGlass] of string = ('Subtle, the most tint', 'Standard', 'Clear, the least tint');
  PreferenceCaptions: array[TTMSFNCSystemPreference] of string = ('Reduce motion', 'Reduce transparency',
    'Increase contrast', 'Power saving', 'Remote session');
  MaterialNames: array[TTMSFNCSurfaceMaterial] of string = ('Theme', 'Solid', 'Layer', 'Acrylic', 'Tinted glass',
    'Clear glass', 'Frosted glass');
  FallbackTexts: array[TTMSFNCSurfaceFallbackReason] of string = ('', 'high contrast', 'Reduce transparency',
    'remote session', 'power saving', 'Increase contrast');
  {$IFNDEF WEBLIB}
  BackendNames: array[TTMSFNCSurfaceBackendKind] of string = ('', 'Direct2D', 'GPU', 'GDI+', 'GDI', 'platform canvas');
  {$ENDIF}

  { the presets: the material, its name and what it is for }
  PresetMaterials: array[0..2] of TTMSFNCSurfaceMaterial = (sfmGlassClear, sfmGlass, sfmGlassFrosted);
  PresetUses: array[0..2] of string = ('Buttons, selections and slider thumbs.',
    'Bars, panes, menus and dialogs.', 'Cards and chips that hold text.');

  Scenes: array[0..7] of TDemoScene = (
    { dawn } (SkyTop: $5B7DB1; SkyBottom: $F6C6A7; Sun: $FFE7B3; Far: $7A86A8; Near: $4E5B80; Ground: $3E5A8A),
    { noon } (SkyTop: $3E8EDE; SkyBottom: $BFE3F7; Sun: $FFF6D5; Far: $6FA7A0; Near: $3E7F6B; Ground: $1F78B4),
    { golden hour } (SkyTop: $E89A4C; SkyBottom: $F8D98B; Sun: $FFF1C2; Far: $C9805A; Near: $9A5A3C; Ground: $C7864E),
    { sunset } (SkyTop: $3B2A5C; SkyBottom: $F0795A; Sun: $FFC36B; Far: $7A3E5E; Near: $4B2846; Ground: $7C4466),
    { dusk } (SkyTop: $1F2B4D; SkyBottom: $8A6FA8; Sun: $F5E3C8; Far: $43456E; Near: $2C2D4F; Ground: $3A4472),
    { night } (SkyTop: $0B1630; SkyBottom: $27406E; Sun: $E8EEF8; Far: $1E2C4A; Near: $142036; Ground: $1C3358),
    { fog } (SkyTop: $AEB8C2; SkyBottom: $E3E7EB; Sun: $F4F6F8; Far: $9AA6B1; Near: $7D8A96; Ground: $8C9AA6),
    { storm } (SkyTop: $2E3440; SkyBottom: $6B7686; Sun: $C9D1DB; Far: $4A5361; Near: $343B47; Ground: $B89F72));

  Days: array[0..4] of TDemoDay = (
    (Name: 'Harbour town'; Distance: '5.2 km'),
    (Name: 'Cliff path'; Distance: '11.8 km'),
    (Name: 'Lighthouse'; Distance: '6.4 km'),
    (Name: 'Dune coast'; Distance: '9.1 km'),
    (Name: 'Island ferry'; Distance: '4.7 km'));

  PhotosPerDay = 4;
  Photos: array[0..19] of TDemoPhoto = (
    (Title: 'Harbour at dawn'; Time: '06:48'; Scene: 0; Water: True; SunX: 0.7; Seed: 0.4),
    (Title: 'Breakwater walk'; Time: '09:15'; Scene: 1; Water: True; SunX: 0.25; Seed: 1.9),
    (Title: 'Low tide in the bay'; Time: '13:40'; Scene: 1; Water: False; SunX: 0.6; Seed: 3.1),
    (Title: 'Lights across the harbour'; Time: '21:05'; Scene: 5; Water: True; SunX: 0.8; Seed: 4.6),
    (Title: 'Cliff path, first light'; Time: '07:02'; Scene: 0; Water: False; SunX: 0.3; Seed: 5.2),
    (Title: 'Sea stacks'; Time: '10:30'; Scene: 1; Water: True; SunX: 0.75; Seed: 6.8),
    (Title: 'Gorse on the headland'; Time: '14:20'; Scene: 2; Water: False; SunX: 0.4; Seed: 2.2),
    (Title: 'Sunset over the cove'; Time: '20:45'; Scene: 3; Water: True; SunX: 0.5; Seed: 7.7),
    (Title: 'Lighthouse at first light'; Time: '07:10'; Scene: 0; Water: True; SunX: 0.2; Seed: 8.3),
    (Title: 'Rock pools at low tide'; Time: '11:05'; Scene: 1; Water: True; SunX: 0.65; Seed: 0.9),
    (Title: 'Fog on the point'; Time: '15:30'; Scene: 6; Water: False; SunX: 0.55; Seed: 3.7),
    (Title: 'The keeper''s cottage at dusk'; Time: '19:50'; Scene: 4; Water: False; SunX: 0.35; Seed: 9.4),
    (Title: 'Dunes in the morning wind'; Time: '08:20'; Scene: 2; Water: False; SunX: 0.7; Seed: 1.3),
    (Title: 'Marram grass'; Time: '10:45'; Scene: 1; Water: False; SunX: 0.2; Seed: 4.1),
    (Title: 'The long beach'; Time: '13:10'; Scene: 1; Water: True; SunX: 0.45; Seed: 6.1),
    (Title: 'Storm over the dunes'; Time: '17:35'; Scene: 7; Water: False; SunX: 0.6; Seed: 7.2),
    (Title: 'Ferry crossing'; Time: '09:00'; Scene: 1; Water: True; SunX: 0.3; Seed: 2.8),
    (Title: 'Island harbour'; Time: '11:30'; Scene: 6; Water: True; SunX: 0.7; Seed: 5.6),
    (Title: 'Seal colony'; Time: '14:15'; Scene: 2; Water: True; SunX: 0.5; Seed: 8.9),
    (Title: 'Last light on the west cliffs'; Time: '20:30'; Scene: 3; Water: False; SunX: 0.25; Seed: 9.9));

  { the menu of a photo in the pop-up }
  MenuItems: array[0..3] of string = ('Add to saved places', 'Show on the map', 'Copy the location',
    'Hide from the journal');

  { the journal, in pixels at 96 DPI: the room the bar takes at its top, the padding and gap of the two columns, the
    header of a day, the caption under a photo and the photo's height for its width }
  JournalTop = 64;
  JournalPad = 16;
  JournalGap = 16;
  DayHeaderHeight = 40;
  CaptionHeight = 46;
  PhotoAspect = 0.56;
  WheelStep = 48;

  { the floating surfaces, in pixels at 96 DPI }
  Gutter = 12;
  BarHeight = 52;
  CardWidth = 272;
  CardHeight = 116;
  PaneWidth = 196;
  PaneRowTop = 52;
  PaneRowHeight = 40;
  PaneRowStep = 44;
  BottomHeight = 200;
  WindowWidth = 300;
  { the swell chart: its title, the hours under it and the row under that with what each preset is for }
  ChartHeader = 40;
  ChartAxis = 24;
  PresetUseHeight = 40;
  PresetInset = 8;

  { the motion: a tick every 500 ms updates the status; every 6th tick the journal glides on to its next row and the
    swell chart moves with it, then both rest, as content does when someone reads it }
  TickInterval = 500;
  GlideTicks = 6;
  GlidePhase = 1.2;
  AnimJournal = 1;
  AnimLens = 2;

  { the swells of the chart where the colors of the theme are not applied, as $RRGGBB }
  OwnSwell: array[0..2] of Cardinal = ($2E86DE, $C0504D, $3E7F6B);

  { the classic timing of the lens and of a jump to a day, for themes that animate each control its own way }
  ClassicMove: TTMSFNCMotionSpec = (Duration: 250; Curve: mocDecelerate; Damping: 0; Stiffness: 0);

function RGBColor(AValue: Cardinal): TTMSFNCGraphicsColor;
begin
  Result := MakeGraphicsColor((AValue shr 16) and $FF, (AValue shr 8) and $FF, AValue and $FF);
end;

{ the colors of the theme where they are applied (TTMSFNCThemeManager.Aspects), else the journal's own: what a
  control draws itself follows the parts of the theme, as the controls around it do. The theme's surface has the
  fill opacity of a surface without material (TDemoJournal is registered sfrNone), a veil on a glass window with
  Standard or Clear window glass; their own surface is opaque, its colors are not chosen for what shows behind it }
function DemoInk(ATheme: TTMSFNCResolvedTheme): TDemoInk;
var
  K: Integer;
begin
  if taColors in ATheme.Aspects then
  begin
    Result.Surface := ATheme[ttSurface];
    Result.SurfaceOpacity := TTMSFNCSurfaceMaterials.Resolve(TDemoJournal, ATheme, sfmAuto).FillOpacity;
    Result.Text := ATheme[ttText];
    Result.TextSecondary := ATheme[ttTextSecondary];
    for K := 0 to High(Result.Swell) do
      Result.Swell[K] := ATheme.DataColor(K);
    Exit;
  end;

  Result.Surface := gcWhite;
  Result.SurfaceOpacity := 1;
  Result.Text := gcBlack;
  Result.TextSecondary := gcDimgray;
  for K := 0 to High(Result.Swell) do
    Result.Swell[K] := RGBColor(OwnSwell[K]);
end;

{ the first photo with the text in its title; -1 without text or without such a photo }
function FindPhoto(const AText: string): Integer;
var
  I: Integer;
  s: string;
begin
  Result := -1;
  s := LowerCase(Trim(AText));
  if s = '' then
    Exit;

  for I := 0 to High(Photos) do
    if Pos(s, LowerCase(Photos[I].Title)) > 0 then
    begin
      Result := I;
      Exit;
    end;
end;

{ a font of APixels pixels at 96 DPI in the paint units of a graphics that draws at AScale }
procedure UseFont(AGraphics: TTMSFNCGraphics; const AName: string; APixels: Integer; ABold: Boolean;
  AColor: TTMSFNCGraphicsColor; AScale: Single);
begin
  if AName <> '' then
    AGraphics.Font.Name := AName;
  {$IFDEF FMX}
  AGraphics.Font.Size := APixels * AScale;
  if ABold then
    AGraphics.Font.Style := [TFontStyle.fsBold]
  else
    AGraphics.Font.Style := [];
  {$ELSE}
  AGraphics.Font.Height := -Round(APixels * AScale);
  if ABold then
    AGraphics.Font.Style := [fsBold]
  else
    AGraphics.Font.Style := [];
  {$ENDIF}
  AGraphics.Font.Color := AColor;
end;

{ the plain background of the journal and the swell chart, with the card radius of the theme; what is drawn on it
  stays opaque }
procedure FillPlainSurface(AGraphics: TTMSFNCGraphics; ATheme: TTMSFNCResolvedTheme; const AInk: TDemoInk;
  const ARect: TRectF; AScale: Single);
begin
  AGraphics.Stroke.Kind := gskNone;
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := AInk.Surface;
  AGraphics.Fill.Opacity := AInk.SurfaceOpacity;
  AGraphics.DrawRoundRectangle(ARect, ATheme.Metrics[tmxRadiusCard] * AScale);
  AGraphics.Fill.Opacity := 1;
end;

{ a ridge of hills across ARect from ABase (its mean height) down to ABottom, its shape from ASeed }
procedure DrawRidge(AGraphics: TTMSFNCGraphics; const ARect: TRectF; ABase, AAmplitude, ABottom, ASeed: Single;
  AColor: TTMSFNCGraphicsColor);
const
  Steps = 32;
var
  p: TTMSFNCGraphicsPathPolygon;
  I: Integer;
  t, w: Single;
begin
  w := ARect.Right - ARect.Left;
  SetLength(p, Steps + 3);
  for I := 0 to Steps do
  begin
    t := I / Steps;
    p[I] := PointF(ARect.Left + t * w,
      ABase - AAmplitude * (0.65 * Sin(t * 5.1 + ASeed) + 0.35 * Sin(t * 11.3 + ASeed * 1.7)));
  end;
  p[Steps + 1] := PointF(ARect.Right, ABottom);
  p[Steps + 2] := PointF(ARect.Left, ABottom);
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := AColor;
  AGraphics.DrawPolygon(p);
end;

{ a photo: the sky, the sun, a far and a near ridge, then the sea or the ground along the bottom }
procedure DrawPhoto(AGraphics: TTMSFNCGraphics; const ARect: TRectF; const APhoto: TDemoPhoto; ARadius: Single);
var
  s: TDemoScene;
  ground, sun, r, w, h: Single;
  c: TPointF;
  I: Integer;
begin
  s := Scenes[APhoto.Scene];
  w := ARect.Right - ARect.Left;
  h := ARect.Bottom - ARect.Top;
  AGraphics.Stroke.Kind := gskNone;
  AGraphics.Fill.Kind := gfkGradient;
  AGraphics.Fill.Orientation := gfoVertical;
  AGraphics.Fill.Color := RGBColor(s.SkyTop);
  AGraphics.Fill.ColorTo := RGBColor(s.SkyBottom);
  AGraphics.DrawRoundRectangle(ARect, ARadius);

  r := h * 0.1;
  c := PointF(ARect.Left + APhoto.SunX * w, ARect.Top + h * 0.3);
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := RGBColor(s.Sun);
  AGraphics.DrawEllipse(RectF(c.X - r, c.Y - r, c.X + r, c.Y + r));

  { the ground starts above the rounded corners, so the ridges end on it and never cross a corner }
  ground := ARect.Bottom - Max(h * 0.24, ARadius * 1.5);
  DrawRidge(AGraphics, ARect, ARect.Top + h * 0.5, h * 0.09, ground + 1, APhoto.Seed, RGBColor(s.Far));
  DrawRidge(AGraphics, ARect, ARect.Top + h * 0.63, h * 0.06, ground + 1, APhoto.Seed * 2.3, RGBColor(s.Near));

  if APhoto.Water then
  begin
    AGraphics.Fill.Kind := gfkGradient;
    AGraphics.Fill.Color := RGBColor(s.Ground);
    AGraphics.Fill.ColorTo := RGBColor(s.Near);
  end
  else
    AGraphics.Fill.Color := RGBColor(s.Near);
  AGraphics.DrawRoundRectangle(RectF(ARect.Left, ground, ARect.Right, ARect.Bottom), ARadius, [gcBottomLeft, gcBottomRight]);

  if not APhoto.Water then
    Exit;

  { the sun mirrored on the water: short strokes that get narrower towards the shore }
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := RGBColor(s.Sun);
  AGraphics.Fill.Opacity := 0.55;
  sun := (ARect.Bottom - ground) / 5;
  for I := 0 to 3 do
    AGraphics.DrawRectangle(RectF(c.X - r * (1.2 - I * 0.25), ground + sun * (I + 0.6),
      c.X + r * (1.2 - I * 0.25), ground + sun * (I + 0.6) + Max(1, sun * 0.25)));
  AGraphics.Fill.Opacity := 1;
end;

{ TDemoBar }

function TDemoBar.BodyTop: Single;
begin
  Result := ThemeShadowMargins.Top;
end;

{ TDemoStage }

procedure TDemoStage.Resize;
begin
  inherited;
  if Assigned(FOnLayout) then
    FOnLayout(Self);
end;

{ TDemoJournal }

constructor TDemoJournal.Create(AOwner: TComponent);
begin
  inherited;
  { the journal draws in the colors of its form's theme itself }
  ThemingEnabled := False;
  Fill.Kind := gfkNone;
  Stroke.Kind := gskNone;
end;

function TDemoJournal.LogicalWidth: Single;
begin
  Result := Width / PaintScaleFactor;
end;

function TDemoJournal.PhotoHeight: Single;
begin
  Result := Max(0, Round((LogicalWidth - 2 * JournalPad - JournalGap) / 2 * PhotoAspect));
end;

function TDemoJournal.RowHeight: Single;
begin
  Result := PhotoHeight + CaptionHeight + JournalGap;
end;

function TDemoJournal.DayHeight: Single;
begin
  Result := DayHeaderHeight + (PhotosPerDay div 2) * RowHeight;
end;

function TDemoJournal.Period: Single;
begin
  Result := Length(Days) * DayHeight;
end;

function TDemoJournal.DayOffset(ADay: Integer): Single;
begin
  Result := ADay * DayHeight;
end;

function TDemoJournal.PhotoOffset(APhoto: Integer): Single;
var
  row: Integer;
begin
  { where the row of a photo starts at the top: the first row of a day with the header of the day }
  Result := DayOffset(APhoto div PhotosPerDay);
  row := (APhoto mod PhotosPerDay) div 2;
  if row > 0 then
    Result := Result + DayHeaderHeight + row * RowHeight;
end;

function TDemoJournal.NextStop: Single;
var
  d: Single;
begin
  { the next place a day or its second row of photos starts at the top }
  d := Floor(FOffset / DayHeight) * DayHeight;
  if FOffset < d + DayHeaderHeight + RowHeight - 1 then
    Result := d + DayHeaderHeight + RowHeight
  else
    Result := d + DayHeight;
end;

procedure TDemoJournal.SetOffset(const Value: Single);
var
  p: Single;
begin
  p := Period;
  if p <= 0 then
    Exit;

  { the content repeats: keep the offset within one round }
  FOffset := Value - Floor(Value / p) * p;
  FPeriod := p;
  Invalidate;
  if Assigned(FOnScroll) then
    FOnScroll(Self);
end;

procedure TDemoJournal.Resize;
begin
  inherited;
  { the days get taller or shorter with the width: keep the same place in the round }
  if FPeriod > 0 then
    Offset := FOffset * Period / FPeriod;
end;

function TDemoJournal.CurrentDay: Integer;
begin
  Result := CurrentPhoto div PhotosPerDay;
end;

function TDemoJournal.CurrentPhoto: Integer;
var
  d, row: Integer;
  within: Single;
begin
  { the photo of the left column that is at the top, right under the bar }
  d := Floor(FOffset / DayHeight);
  within := FOffset - d * DayHeight - DayHeaderHeight;
  row := EnsureRange(Floor((within + CaptionHeight) / RowHeight), 0, PhotosPerDay div 2 - 1);
  Result := (d mod Length(Days)) * PhotosPerDay + row * 2;
end;

procedure TDemoJournal.SetBar(const Value: TDemoBar);
begin
  if FBar = Value then
    Exit;
  if Assigned(FBar) then
    FBar.RemoveFreeNotification(Self);
  FBar := Value;
  if Assigned(FBar) then
    FBar.FreeNotification(Self);
  Invalidate;
end;

procedure TDemoJournal.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent = FBar) then
    FBar := nil;
end;

procedure TDemoJournal.HandleMouseWheel(Shift: TShiftState; WheelDelta: Integer; var Handled: Boolean);
begin
  inherited;
  if Assigned(FOnUserScroll) then
    FOnUserScroll(Self);
  Offset := FOffset - Sign(WheelDelta) * WheelStep;
  Handled := True;
end;

procedure TDemoJournal.DrawDay(AGraphics: TTMSFNCGraphics; ATheme: TTMSFNCResolvedTheme; const AInk: TDemoInk;
  ADay: Integer; AX, AY, AScale: Single);
var
  I: Integer;
  colW, photoH, x, y, radius: Single;
  p: TDemoPhoto;
  r: TRectF;
begin
  colW := (LogicalWidth - 2 * JournalPad - JournalGap) / 2;
  photoH := PhotoHeight;
  radius := ATheme.Metrics[tmxRadiusControl] * AScale;

  { the header of the day: its number and place, the distance walked at the right }
  r := RectF(AX * AScale, AY * AScale, (AX + 2 * colW + JournalGap) * AScale, (AY + DayHeaderHeight) * AScale);
  UseFont(AGraphics, FFontName, 16, True, AInk.Text, AScale);
  AGraphics.DrawText(r, Format('Day %d  %s', [ADay + 1, Days[ADay].Name]), False, gtaLeading, gtaCenter);
  UseFont(AGraphics, FFontName, 13, False, AInk.TextSecondary, AScale);
  AGraphics.DrawText(r, Days[ADay].Distance + ' walked', False, gtaTrailing, gtaCenter);

  for I := 0 to PhotosPerDay - 1 do
  begin
    p := Photos[ADay * PhotosPerDay + I];
    x := AX + (I mod 2) * (colW + JournalGap);
    y := AY + DayHeaderHeight + (I div 2) * RowHeight;
    DrawPhoto(AGraphics, RectF(x * AScale, y * AScale, (x + colW) * AScale, (y + photoH) * AScale), p, radius);
    r := RectF(x * AScale, (y + photoH + 6) * AScale, (x + colW) * AScale, (y + photoH + 26) * AScale);
    UseFont(AGraphics, FFontName, 14, True, AInk.Text, AScale);
    AGraphics.DrawText(r, p.Title, False, gtaLeading, gtaCenter, gttCharacter);
    r := RectF(x * AScale, (y + photoH + 25) * AScale, (x + colW) * AScale, (y + photoH + 44) * AScale);
    UseFont(AGraphics, FFontName, 12, False, AInk.TextSecondary, AScale);
    AGraphics.DrawText(r, p.Time + '  ' + Days[ADay].Name, False, gtaLeading, gtaCenter, gttCharacter);
  end;
end;

procedure TDemoJournal.Draw(AGraphics: TTMSFNCGraphics; ARect: TRectF);
var
  t: TTMSFNCResolvedTheme;
  s, y, h, dayH: Single;
  d: Integer;
  st: TTMSFNCGraphicsSaveState;
  v: TRectF;
  ink: TDemoInk;
begin
  inherited;
  { the theme of the stage it lies on: the journal itself takes no theme }
  if not Assigned(Parent) then
    Exit;
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.EffectiveThemeName(Parent));
  if not Assigned(t) then
    Exit;

  s := PaintScaleFactor;
  st := AGraphics.SaveState;
  try
    { the viewport, with the card radius; it starts at the bar's body, so nothing shows in the room of the bar's
      shadow above it, and the content is clipped to it }
    v := ARect;
    if Assigned(FBar) and FBar.Visible then
      v.Top := v.Top + FBar.BodyTop;
    ink := DemoInk(t);
    FillPlainSurface(AGraphics, t, ink, v, s);
    AGraphics.ClipRect(v);

    { the days that show: from the one that ends under the bar down to the first below the viewport }
    h := (ARect.Bottom - ARect.Top) / s;
    dayH := DayHeight;
    d := Floor(FOffset / dayH) - 1;
    y := JournalTop - (FOffset - (d + 1) * dayH) - dayH;
    while y < h do
    begin
      if y + dayH > 0 then
        DrawDay(AGraphics, t, ink, ((d mod Length(Days)) + Length(Days)) mod Length(Days), JournalPad, y, s);
      y := y + dayH;
      Inc(d);
    end;
  finally
    AGraphics.RestoreState(st);
  end;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  FLayout := TDemoLayout.Create(Self);
  FDay := 0;
  FLensY := PaneRowTop;
  FPhoto := -1;
  FFound := -1;
  ShowParts;
  CreateSettings;
  CreateContent;
  CreatePopup;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeManager.WindowBackdrop := wbdAuto;
  FTicker := TTimer.Create(Self);
  FTicker.Interval := TickInterval;
  FTicker.OnTimer := {$IFDEF WEBLIB}@{$ENDIF}Tick;
  FTicker.Enabled := True;
  ThemeChanged(Self);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FTicker.Enabled := False;
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  FLayout.Free;
end;

function TForm1.Logical(AValue: Single): Single;
begin
  { pixels of the control to pixels at 96 DPI (FMX and WEB lay out at 96 DPI already) }
  Result := AValue * 96 / FLayout.Size(96);
end;

procedure TForm1.PlaceAt(AControl: TControl; X, Y, W, H: Single);
begin
  {$IFDEF FMX}
  AControl.SetBounds(X, Y, W, H);
  {$ELSE}
  AControl.SetBounds(FLayout.Size(Round(X)), FLayout.Size(Round(Y)), FLayout.Size(Round(W)), FLayout.Size(Round(H)));
  {$ENDIF}
end;

function TForm1.NewText(AParent: TDemoParent; const AText: string; ARole: TTMSFNCGraphicsTextRole): TTMSFNCHTMLText;
begin
  Result := TTMSFNCHTMLText.Create(Self);
  Result.Parent := AParent;
  Result.TextRole := ARole;
  Result.HorizontalTextAlign := gtaLeading;
  Result.VerticalTextAlign := gtaCenter;
  Result.Fill.Kind := gfkNone;
  Result.Stroke.Kind := gskNone;
  Result.Text := AText;
end;

function TForm1.ThemeNow: TTMSFNCResolvedTheme;
begin
  { the theme in effect on the form, also when another theme manager set it }
  Result := TTMSFNCTheme.Resolve(TTMSFNCTheme.EffectiveThemeName(Self));
end;

procedure TForm1.ShowParts;
var
  presets: TStringList;
begin
  { the ready-made sets of theme parts, in the words of the theme manager's Quick setup }
  presets := TTMSFNCTheme.AspectsPresets;
  try
    ApplyCombo.Items.Assign(presets);
  finally
    presets.Free;
  end;
  { the lists show what the theme manager has; those of Corners, Shadows and Edges hold the values of the type, in
    its order }
  ApplyCombo.ItemIndex := TTMSFNCTheme.AspectsPresetIndex(ThemeManager.Aspects);
  CornersCombo.ItemIndex := Ord(ThemeManager.Corners);
  ShadowsCombo.ItemIndex := Ord(ThemeManager.Shadows);
  EdgesCombo.ItemIndex := Ord(ThemeManager.Edges);
end;

procedure TForm1.CreateSettings;
var
  b: TTMSFNCWindowBackdrop;
  g: TTMSFNCWindowGlass;
  row: TTMSFNCPanel;
  glass: TTMSFNCRadioButton;
begin
  FSettings := FLayout.AddSettingsPanel(Self, 300);
  FLayout.AddCaption(FSettings, 'Window backdrop');
  for b := Low(TTMSFNCWindowBackdrop) to High(TTMSFNCWindowBackdrop) do
  begin
    FBackdrops[b] := FLayout.AddRadio(FSettings, BackdropCaptions[b], 'Backdrop', b = wbdAuto, {$IFDEF WEBLIB}@{$ENDIF}BackdropClick);
    FBackdrops[b].Tag := Ord(b);
  end;
  { how much of what is behind the glass shows, in one row }
  FLayout.AddCaption(FSettings, 'Window glass');
  row := FLayout.AddPanel(FSettings, daTop, 32, 16, 0, 0, 0);
  row.Fill.Kind := gfkNone;
  row.Stroke.Kind := gskNone;
  for g := Low(TTMSFNCWindowGlass) to High(TTMSFNCWindowGlass) do
  begin
    glass := FLayout.AddRadio(row, GlassCaptions[g], 'Glass', g = ThemeManager.WindowGlass, {$IFDEF WEBLIB}@{$ENDIF}GlassClick);
    FLayout.Place(glass, daLeft, GlassWidths[g], 0, 0, 0, 0);
    glass.Tag := Ord(g);
  end;
  FLayout.AddCaption(FSettings, 'System preferences');
  FLayout.AddText(FSettings, 'As if the system had them on.', 20);
  FPreferences[sprReduceTransparency] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprReduceTransparency], False, {$IFDEF WEBLIB}@{$ENDIF}PreferenceClick);
  FPreferences[sprIncreaseContrast] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprIncreaseContrast], False, {$IFDEF WEBLIB}@{$ENDIF}PreferenceClick);
  FPreferences[sprReduceMotion] := FLayout.AddCheck(FSettings, PreferenceCaptions[sprReduceMotion], False, {$IFDEF WEBLIB}@{$ENDIF}PreferenceClick);
  FPreferences[sprReduceTransparency].Tag := Ord(sprReduceTransparency);
  FPreferences[sprIncreaseContrast].Tag := Ord(sprIncreaseContrast);
  FPreferences[sprReduceMotion].Tag := Ord(sprReduceMotion);
  FLayout.AddCaption(FSettings, 'What shows');
  FWindowStatus := FLayout.AddText(FSettings, '', 40);
  FSurfaceStatus := FLayout.AddText(FSettings, '', 120);
end;

procedure TForm1.CreateContent;
var
  bottom: TTMSFNCPanel;
begin
  { under the parts of the theme: at the bottom the presets over the swell chart and the window, above them the
    pane beside the journal }
  bottom := FLayout.AddPanel(DemoContent, daBottom, BottomHeight, 0, Gutter, 0, 0);
  bottom.Fill.Kind := gfkNone;
  bottom.Stroke.Kind := gskNone;
  CreateWindowSample(bottom);
  CreatePresets(bottom);
  CreatePane(DemoContent);
  CreateJournal(DemoContent);
  { the stages place their floating parts when their size changes; here for the size they have now }
  JournalLayout(Self);
  PaneLayout(Self);
  PresetLayout(Self);
end;

procedure TForm1.CreateJournal(AParent: TDemoParent);
begin
  { the journal fills the stage; the bar and the card float over it, so it scrolls under them }
  FJournalStage := TDemoStage.Create(Self);
  FJournalStage.Parent := AParent;
  FLayout.Place(FJournalStage, daClient, 0, 0, 0, 0, 0);
  FJournalStage.Header.Visible := False;
  FJournalStage.Fill.Kind := gfkNone;
  FJournalStage.Stroke.Kind := gskNone;

  FJournal := TDemoJournal.Create(Self);
  FJournal.Parent := FJournalStage;
  FLayout.Place(FJournal, daClient, 0, 0, 0, 0, 0);
  FJournal.OnScroll := {$IFDEF WEBLIB}@{$ENDIF}JournalScrolled;
  FJournal.OnUserScroll := {$IFDEF WEBLIB}@{$ENDIF}UserScrolled;

  { a bar: tool bars, menu bars, tab strips and status bars have this role; its buttons are controls }
  FBar := TDemoBar.Create(Self);
  FBar.Parent := FJournalStage;
  FBar.Header.Visible := False;
  FJournal.Bar := FBar;
  FLayout.Place(NewText(FBar, '<b>Coastline journal</b>', gtrPrimary), daLeft, 180, 16, 0, 0, 0);
  FDialogButton := FLayout.AddButton(FBar, 'Share the day', {$IFDEF WEBLIB}@{$ENDIF}ShowDialog);
  FLayout.Place(FDialogButton, daRight, 124, 0, 10, Gutter, 10);
  FPopupButton := FLayout.AddButton(FBar, 'Photo', {$IFDEF WEBLIB}@{$ENDIF}ShowPopup);
  FLayout.Place(FPopupButton, daRight, 88, 0, 10, 8, 10);
  FPlayButton := FLayout.AddButton(FBar, '', {$IFDEF WEBLIB}@{$ENDIF}PlayClick);
  FLayout.Place(FPlayButton, daRight, 88, 0, 10, 8, 10);
  UpdatePlayButton;

  { a card: frosted under the Glass themes; it names the photo at the top of the journal }
  FCard := TDemoCard.Create(Self);
  FCard.Parent := FJournalStage;
  FCard.Header.Visible := False;
  FCardTitle := FLayout.AddCaption(FCard, '', 14);
  FCardText := FLayout.AddText(FCard, '', 44);

  FJournalStage.OnLayout := {$IFDEF WEBLIB}@{$ENDIF}JournalLayout;
end;

procedure TForm1.CreatePane(AParent: TDemoParent);
var
  I: Integer;
begin
  { a pane: side navigation and split view panes; the selected day is a lens with the control role }
  FPane := TDemoPane.Create(Self);
  FPane.Parent := AParent;
  FLayout.Place(FPane, daLeft, PaneWidth, 0, 0, Gutter, 0);
  FPane.Header.Visible := False;
  FPaneTitle := NewText(FPane, '<b>Five days on the coast</b>', gtrPrimary);
  FLens := TDemoLens.Create(Self);
  FLens.Parent := FPane;
  FLens.Header.Visible := False;
  FLens.HitTest := False;
  SetLength(FDays, Length(Days));
  for I := 0 to High(Days) do
  begin
    FDays[I] := NewText(FPane, Format('Day %d  %s', [I + 1, Days[I].Name]), gtrPrimary);
    FDays[I].Tag := I;
    FDays[I].Cursor := crHandPoint;
    FDays[I].OnClick := {$IFDEF WEBLIB}@{$ENDIF}DayClick;
  end;
  FPane.OnLayout := {$IFDEF WEBLIB}@{$ENDIF}PaneLayout;
end;

procedure TForm1.CreatePresets(AParent: TDemoParent);
var
  I: Integer;
  chip: TDemoPreset;
begin
  { a native paint box draws the swell chart; the three presets of glass lie over it }
  FPresetStage := TDemoStage.Create(Self);
  FPresetStage.Parent := AParent;
  FLayout.Place(FPresetStage, daClient, 0, 0, 0, 0, 0);
  FPresetStage.Header.Visible := False;
  FPresetStage.Fill.Kind := gfkNone;
  FPresetStage.Stroke.Kind := gskNone;

  FWaves := TPaintBox.Create(Self);
  FWaves.Parent := FPresetStage;
  FLayout.Place(FWaves, daClient, 0, 0, 0, 0, 0);
  FWaves.OnPaint := {$IFDEF WEBLIB}@{$ENDIF}WavesPaint;

  { the presets name their material; what each is for stands under it, on the chart's surface: clear glass has no
    tint to back body text }
  SetLength(FPresets, Length(PresetMaterials));
  SetLength(FPresetUses, Length(PresetMaterials));
  for I := 0 to High(PresetMaterials) do
  begin
    chip := TDemoPreset.Create(Self);
    chip.Parent := FPresetStage;
    chip.Header.Visible := False;
    chip.SurfaceMaterial := PresetMaterials[I];
    FLayout.AddCaption(chip, MaterialNames[PresetMaterials[I]], 12);
    FPresets[I] := chip;
    FPresetUses[I] := NewText(FPresetStage, PresetUses[I], gtrSecondary);
    FPresetUses[I].VerticalTextAlign := gtaLeading;
    FPresetUses[I].WordWrapping := True;
  end;
  FPresetStage.OnLayout := {$IFDEF WEBLIB}@{$ENDIF}PresetLayout;
end;

procedure TForm1.CreateWindowSample(AParent: TDemoParent);
var
  area: TTMSFNCPanel;
begin
  { the window: nothing covers it here, so the form itself shows, with a chip that says what it shows }
  area := FLayout.AddPanel(AParent, daRight, WindowWidth, Gutter, 0, 0, 0);
  area.Fill.Kind := gfkNone;
  area.Stroke.Kind := gskNone;
  FWindowChip := TDemoCard.Create(Self);
  FWindowChip.Parent := area;
  FWindowChip.Header.Visible := False;
  FLayout.Place(FWindowChip, daTop, 112, Gutter, Gutter, Gutter, 0);
  FLayout.AddCaption(FWindowChip, 'Window', 12);
  FWindowText := FLayout.AddText(FWindowChip, '', 40);
end;

procedure TForm1.CreatePopup;
const
  { the last item keeps the padding of the menu below it }
  BottomPad: array[Boolean] of Integer = (0, 8);
var
  I: Integer;
  item: TTMSFNCHTMLText;
begin
  { a pop-up: what can be done with the photo at the top of the journal }
  FPopupContent := TDemoPopupContent.Create(Self);
  FPopupContent.Parent := Self;
  FPopupContent.Visible := False;
  FPopupContent.Header.Visible := False;
  FPopupContent.Width := FLayout.Size(240);
  FPopupContent.Height := FLayout.Size(8 + 36 * Length(MenuItems) + 8);
  for I := High(MenuItems) downto 0 do
  begin
    item := NewText(FPopupContent, MenuItems[I], gtrPrimary);
    FLayout.Place(item, daBottom, 36, 16, 0, 16, BottomPad[I = High(MenuItems)]);
    item.Cursor := crHandPoint;
    item.OnClick := {$IFDEF WEBLIB}@{$ENDIF}MenuClick;
  end;

  FPopup := TTMSFNCPopup.Create(Self);
  FPopup.ContentControl := FPopupContent;
  FPopup.PlacementControl := FPopupButton;
end;

procedure TForm1.JournalLayout(Sender: TObject);
var
  w, h: Single;
begin
  w := Logical(FJournalStage.Width);
  h := Logical(FJournalStage.Height);
  { the bar is pinned to the top edge: the journal scrolls only under it }
  PlaceAt(FBar, 0, 0, w, BarHeight);
  PlaceAt(FCard, w - Gutter - CardWidth, h - Gutter - CardHeight, CardWidth, CardHeight);
end;

procedure TForm1.PaneLayout(Sender: TObject);
var
  I: Integer;
  w: Single;
begin
  w := Logical(FPane.Width);
  PlaceAt(FPaneTitle, 16, 12, w - 32, 28);
  for I := 0 to High(FDays) do
    PlaceAt(FDays[I], 20, PaneRowTop + I * PaneRowStep, w - 28, PaneRowHeight);
  PlaceAt(FLens, 8, FLensY, w - 16, PaneRowHeight);
end;

procedure TForm1.PresetLayout(Sender: TObject);
var
  I: Integer;
  w, h, cw, x, band: Single;
begin
  w := Logical(FPresetStage.Width);
  h := Logical(FPresetStage.Height);
  cw := (w - 2 * Gutter - (Length(FPresets) - 1) * 8) / Length(FPresets);
  band := h - ChartHeader - ChartAxis - PresetUseHeight;
  for I := 0 to High(FPresets) do
  begin
    x := Gutter + I * (cw + 8);
    PlaceAt(FPresets[I], x, ChartHeader + PresetInset, cw, band - 2 * PresetInset);
    PlaceAt(FPresetUses[I], x + 4, h - PresetUseHeight, cw - 8, PresetUseHeight);
  end;
end;

procedure TForm1.JournalScrolled(Sender: TObject);
begin
  UpdateCard;
  if FJournal.CurrentDay <> FDay then
    MoveLens(FJournal.CurrentDay);
end;

procedure TForm1.UserScrolled(Sender: TObject);
begin
  { the user takes over: the glide stops and the next timed glide waits a full round of ticks }
  TTMSFNCMotion.Cancel(Self, AnimJournal);
  FTicks := 0;
end;

procedure TForm1.MoveLens(ADay: Integer);
var
  th: TTMSFNCResolvedTheme;
  spec: TTMSFNCMotionSpec;
begin
  FDay := ADay;
  th := ThemeNow;
  spec := TTMSFNCMotion.Timing(TTMSFNCMotion.Scheme(th), morMove, mokSpatial, ClassicMove, TTMSFNCMotion.Speed(th));
  TTMSFNCMotion.Animate(Self, AnimLens, spec, FLensY, PaneRowTop + ADay * PaneRowStep, {$IFDEF WEBLIB}@{$ENDIF}LensStep);
end;

procedure TForm1.LensStep(Sender: TObject; AID: Integer; AValue: Single);
begin
  FLensY := AValue;
  PlaceAt(FLens, 8, FLensY, Logical(FPane.Width) - 16, PaneRowHeight);
end;

procedure TForm1.DayClick(Sender: TObject);
begin
  GlideTo(FJournal.DayOffset((Sender as TComponent).Tag));
end;

procedure TForm1.PhotoSearchChange(Sender: TObject);
var
  found: Integer;
begin
  found := FindPhoto(PhotoSearch.Text);
  if found = FFound then
    Exit;

  { the journal glides to the photo found and waits there; without one it glides on by itself }
  FFound := found;
  if FFound >= 0 then
    GlideTo(FJournal.PhotoOffset(FFound));
  UpdateCard;
end;

procedure TForm1.JournalStep(Sender: TObject; AID: Integer; AValue: Single);
begin
  FJournal.Offset := FGlideFrom + (FGlideTo - FGlideFrom) * AValue;
end;

procedure TForm1.MenuClick(Sender: TObject);
begin
  FPopup.IsOpen := False;
end;

procedure TForm1.PlayClick(Sender: TObject);
begin
  FPaused := not FPaused;
  UpdatePlayButton;
end;

procedure TForm1.UpdatePlayButton;
const
  Captions: array[Boolean] of string = ('Pause', 'Play');
begin
  FPlayButton.Text := Captions[FPaused];
end;

{$IFDEF FMX}
procedure TForm1.WavesPaint(Sender: TObject; Canvas: TCanvas);
{$ELSE}
procedure TForm1.WavesPaint(Sender: TObject);
{$ENDIF}
const
  Hours: array[0..6] of string = ('06:00', '09:00', '12:00', '15:00', '18:00', '21:00', '00:00');
  Steps = 48;
var
  g: TTMSFNCGraphics;
  t: TTMSFNCResolvedTheme;
  r, band: TRectF;
  s, base, x, f: Single;
  font: string;
  I, K: Integer;
  p: TTMSFNCGraphicsPathPolygon;
  ink: TDemoInk;
begin
  t := ThemeNow;
  if not Assigned(t) then
    Exit;

  ink := DemoInk(t);
  s := FLayout.Size(96) / 96;
  font := FJournal.FontName;
  g := TTMSFNCGraphics.Create({$IFDEF FMX}Canvas{$ELSE}FWaves.Canvas{$ENDIF});
  try
    r := RectF(0, 0, FWaves.Width, FWaves.Height);
    FillPlainSurface(g, t, ink, r, s);

    UseFont(g, font, 14, True, ink.Text, s);
    g.DrawText(RectF(16 * s, 0, r.Right - 16 * s, ChartHeader * s), 'Swell, next 24 hours', False, gtaLeading, gtaCenter);
    UseFont(g, font, 12, False, ink.TextSecondary, s);
    g.DrawText(RectF(16 * s, 0, r.Right - 16 * s, ChartHeader * s), 'Native paint box', False, gtaTrailing, gtaCenter);

    { three swells, in the data colors of the theme where its colors are applied, each moving at its own pace }
    band := RectF(r.Left, ChartHeader * s, r.Right, r.Bottom - (ChartAxis + PresetUseHeight) * s);
    SetLength(p, Steps + 3);
    for K := 0 to 2 do
    begin
      base := band.Top + (band.Bottom - band.Top) * (0.35 + K * 0.2);
      for I := 0 to Steps do
      begin
        x := I / Steps;
        f := Sin(x * (7 + K * 2.5) + FPhase * (1 + K * 0.6) + K) * 0.6 + Sin(x * 17 - FPhase * 1.3 + K * 2) * 0.25;
        p[I] := PointF(band.Left + x * (band.Right - band.Left), base - f * (band.Bottom - band.Top) * 0.18);
      end;
      p[Steps + 1] := PointF(band.Right, band.Bottom);
      p[Steps + 2] := PointF(band.Left, band.Bottom);
      g.Fill.Color := ink.Swell[K];
      g.Fill.Opacity := 0.85 - K * 0.15;
      g.DrawPolygon(p);
    end;
    g.Fill.Opacity := 1;

    { the hours under the chart }
    UseFont(g, font, 11, False, ink.TextSecondary, s);
    for I := 0 to High(Hours) do
    begin
      x := 16 * s + I * ((r.Right - r.Left) - 32 * s) / High(Hours);
      g.DrawText(RectF(x - 24 * s, band.Bottom, x + 24 * s, band.Bottom + ChartAxis * s), Hours[I], False, gtaCenter, gtaCenter);
    end;
  finally
    g.Free;
  end;
end;

procedure TForm1.Tick(Sender: TObject);
begin
  Inc(FTicks);
  UpdateSurfaceStatus;
  { a photo that was searched for stays until the search is cleared }
  if FPaused or (FFound >= 0) or (FTicks mod GlideTicks <> 0) then
    Exit;

  { the journal glides on to its next row; the swell chart moves along }
  FPhaseFrom := FPhase;
  Glide(FJournal.NextStop, {$IFDEF WEBLIB}@{$ENDIF}GlideStep);
end;

procedure TForm1.Glide(ATarget: Single; AStep: TTMSFNCMotionStepEvent);
var
  th: TTMSFNCResolvedTheme;
  spec: TTMSFNCMotionSpec;
begin
  { with the theme's motion; instant when the system asks for less motion }
  th := ThemeNow;
  spec := TTMSFNCMotion.Timing(TTMSFNCMotion.Scheme(th), morMove, mokSpatial, ClassicMove, TTMSFNCMotion.Speed(th));
  FGlideFrom := FJournal.Offset;
  FGlideTo := ATarget;
  TTMSFNCMotion.Animate(Self, AnimJournal, spec, 0, 1, AStep);
end;

procedure TForm1.GlideTo(AOffset: Single);
var
  target, p: Single;
begin
  { the journal glides to a place in its round: back to it when it shows, else forward to the next time it comes
    round }
  p := FJournal.Period;
  target := Floor(FJournal.Offset / p) * p + AOffset;
  if target <= FJournal.Offset - FJournal.DayHeight then
    target := target + p;
  FTicks := 0;
  Glide(target, {$IFDEF WEBLIB}@{$ENDIF}JournalStep);
end;

procedure TForm1.GlideStep(Sender: TObject; AID: Integer; AValue: Single);
begin
  JournalStep(Sender, AID, AValue);
  FPhase := FPhaseFrom + GlidePhase * AValue;
  RepaintWaves;
end;

procedure TForm1.RepaintWaves;
begin
  {$IFDEF FMX}
  FWaves.Repaint;
  {$ELSE}
  FWaves.Invalidate;
  {$ENDIF}
  { the scenes cannot see what a native control draws: tell them, so the glass over it captures it again }
  TTMSFNCSurfaceScene.Changed(FWaves);
end;

procedure TForm1.UpdateCard;
var
  n: Integer;
begin
  n := FJournal.CurrentPhoto;
  { the photo that was searched for while its row is at the top: it can be the right one of the row }
  if (FFound >= 0) and (FFound div 2 = n div 2) then
    n := FFound;
  if n = FPhoto then
    Exit;

  FPhoto := n;
  FCardTitle.Text := Photos[n].Title;
  FCardText.Text := Format('Day %d, %s, at %s<br>%s walked that day', [n div PhotosPerDay + 1,
    Days[n div PhotosPerDay].Name, Photos[n].Time, Days[n div PhotosPerDay].Distance]);
end;

procedure TForm1.FillDialog(AContent: TDemoDialogContent);
var
  d: Integer;
begin
  d := FJournal.CurrentDay;
  AContent.Header.Visible := False;
  FLayout.AddCaption(AContent, Format('Share day %d: %s', [d + 1, Days[d].Name]));
  FLayout.AddText(AContent, Format('Four photos and the route of %s. People with the link can see them; they cannot '
    + 'change them.', [Days[d].Distance]), 60);
end;

procedure TForm1.ShowPopup(Sender: TObject);
begin
  FPopup.IsOpen := True;
end;

{$IFDEF WEBLIB}
procedure TForm1.ShowDialog(Sender: TObject);
begin
  { the page is the window: the dialog opens on it, over the content it blurs }
  if Assigned(FDialog) then
    FDialog.Free;
  FDialog := TDemoDialogContent.Create(Self);
  FDialog.Parent := DemoContent;
  FDialog.Width := FLayout.Size(420);
  FDialog.Height := FLayout.Size(220);
  FillDialog(FDialog);
  FLayout.Place(FLayout.AddButton(FDialog, 'Close', @CloseDialog), daBottom, 32, 16, 0, 16, 16);
  FDialog.Left := (DemoContent.Width - FDialog.Width) div 2;
  FDialog.Top := (DemoContent.Height - FDialog.Height) div 2;
  FDialog.BringToFront;
end;

procedure TForm1.CloseDialog(Sender: TObject);
begin
  FDialog.Visible := False;
end;
{$ELSE}
procedure TForm1.ShowDialog(Sender: TObject);
var
  d: TForm;
  content: TDemoDialogContent;
  close: TTMSFNCButton;
begin
  d := TForm.CreateNew(Self);
  try
    d.Caption := 'Share';
    {$IFDEF FMX}
    d.Position := TFormPosition.OwnerFormCenter;
    {$ELSE}
    d.Position := poOwnerFormCenter;
    {$ENDIF}
    d.Width := FLayout.Size(440);
    d.Height := FLayout.Size(240);
    content := TDemoDialogContent.Create(d);
    content.Parent := d;
    FLayout.Place(content, daClient, 0, 0, 0, 0, 0);
    FillDialog(content);
    close := FLayout.AddButton(content, 'Close', nil);
    FLayout.Place(close, daBottom, 32, 16, 0, 16, 16);
    close.ModalResult := mrCancel;
    TTMSFNCSurfacePainter.SetWindowBehind(d, Self);
    d.ShowModal;
  finally
    TTMSFNCSurfacePainter.SetWindowBehind(d, nil);
    d.Free;
  end;
end;
{$ENDIF}

procedure TForm1.BackdropClick(Sender: TObject);
begin
  if not (Sender as TTMSFNCRadioButton).Checked then
    Exit;

  ThemeManager.WindowBackdrop := TTMSFNCWindowBackdrop((Sender as TTMSFNCRadioButton).Tag);
  { the backdrop decides the fill of the plain surfaces and the bar's shadow: the content draws again }
  ThemeChanged(Self);
end;

procedure TForm1.GlassClick(Sender: TObject);
begin
  if not (Sender as TTMSFNCRadioButton).Checked then
    Exit;

  ThemeManager.WindowGlass := TTMSFNCWindowGlass((Sender as TTMSFNCRadioButton).Tag);
  UpdateStatus;
end;

procedure TForm1.ApplyComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
begin
  ThemeManager.Aspects := TTMSFNCTheme.AspectsPreset(AItemIndex);
end;

procedure TForm1.CornersComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
begin
  ThemeManager.Corners := TTMSFNCThemeCorners(AItemIndex);
end;

procedure TForm1.ShadowsComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
begin
  ThemeManager.Shadows := TTMSFNCThemeShadows(AItemIndex);
end;

procedure TForm1.EdgesComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
begin
  ThemeManager.Edges := TTMSFNCThemeEdges(AItemIndex);
end;

procedure TForm1.PreferenceClick(Sender: TObject);
const
  Overrides: array[Boolean] of TTMSFNCSystemPreferenceOverride = (spoSystem, spoOn);
begin
  TTMSFNCSystemPreferences.SetOverride(TTMSFNCSystemPreference((Sender as TTMSFNCCheckBox).Tag),
    Overrides[(Sender as TTMSFNCCheckBox).Checked]);
  { the preferences decide the fill of the plain surfaces and the bar's shadow: the content draws again }
  ThemeChanged(Self);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  if not Assigned(FJournal) then
    Exit;

  { the journal and the chart draw in the body font of the theme, as the texts of the demo do }
  FJournal.FontName := DemoDescription.Font.Name;
  FJournal.Invalidate;
  RepaintWaves;
  UpdateCard;
  UpdateStatus;
end;

function TForm1.LimitReason(ALimit: TTMSFNCWindowBackdropLimit; ATheme: TTMSFNCResolvedTheme): string;
begin
  { a theme whose materials are not applied gives Auto no backdrop: the theme may well have one }
  if (ALimit = wblNoMaterial) and not (taMaterials in ATheme.Aspects) then
    Result := 'Apply leaves out the materials of the theme: Auto has no backdrop to show.'
  else
    Result := TTMSFNCWindowBackdropProvider.LimitText(ALimit);
end;

procedure TForm1.UpdateStatus;
var
  t: TTMSFNCResolvedTheme;
  asked, requested, shown: TTMSFNCWindowBackdrop;
  l: TTMSFNCWindowBackdropLimit;
  limits: TTMSFNCWindowBackdropLimits;
  s, why: string;
begin
  { the theme and the backdrop in effect on the form, also when another theme manager set them }
  t := ThemeNow;
  asked := TTMSFNCTheme.WindowBackdropOf(Self);
  requested := TTMSFNCWindowBackdropProvider.Requested(asked, t);
  limits := TTMSFNCWindowBackdropProvider.Limits(Self, asked, t);
  shown := TTMSFNCWindowBackdropProvider.Effective(asked, t);
  if wblGlassAcrylic in limits then
    shown := wbdAcrylic;
  why := '';
  for l := Low(TTMSFNCWindowBackdropLimit) to High(TTMSFNCWindowBackdropLimit) do
    if (l in limits) and (l <> wblCovered) then
      why := why + ' ' + LimitReason(l, t);

  if requested = wbdNone then
    s := '<b>Window</b>: no backdrop asked for; the window color of the theme shows.'
  else if shown = wbdNone then
    s := Format('<b>Window</b>: %s asked for; the window color of the theme shows.', [BackdropNames[requested]])
  else
    s := Format('<b>Window</b>: %s asked for, %s shows.', [BackdropNames[requested], BackdropNames[shown]]);
  FWindowStatus.Text := s + why + '<br><b>Window glass</b>: ' + GlassTexts[TTMSFNCTheme.WindowGlass] + '.';

  if shown = wbdNone then
    FWindowText.Text := 'The window color of the theme, around every surface.'
  else
    FWindowText.Text := BackdropNames[shown] + ' around every surface: the form itself shows here.';
  UpdateSurfaceStatus;
end;

function TForm1.SurfaceText(AControl: TControl; ATheme: TTMSFNCResolvedTheme): string;
var
  r: TTMSFNCSurfaceRecipe;
  m: TTMSFNCSurfaceMaterial;
  p: TTMSFNCSurfacePainter;
begin
  m := sfmAuto;
  if AControl is TDemoPreset then
    m := TDemoPreset(AControl).SurfaceMaterial;
  r := TTMSFNCSurfaceMaterials.Resolve(AControl.ClassType, ATheme, m);
  if r.Requested = sfmSolid then
    Exit('solid, its own fill');
  if r.FallbackReason <> sfbNone then
    Exit('solid: ' + FallbackTexts[r.FallbackReason]);

  p := TTMSFNCSurfacePainter.Find(AControl);
  if not Assigned(p) then
    Exit(LowerCase(MaterialNames[r.Material]) + ' when shown');

  { what the last paint drew: slow paints step the material down, a failed capture draws the solid color }
  Result := LowerCase(MaterialNames[p.Material]);
  if p.Level > 0 then
    Result := Result + ', slow paints'
  else if p.Material = sfmSolid then
    Result := Result + ', nothing captured yet';
  {$IFDEF WEBLIB}
  if p.Material <> sfmSolid then
    Result := Result + ', live';
  {$ELSE}
  if p.Backend <> sbkNone then
    Result := Result + ', ' + BackendNames[p.Backend];
  {$ENDIF}
end;

procedure TForm1.UpdateSurfaceStatus;
var
  t: TTMSFNCResolvedTheme;
  s: string;
begin
  t := ThemeNow;
  s := '<b>Bar</b>: ' + SurfaceText(FBar, t)
    + '<br><b>Pane</b>: ' + SurfaceText(FPane, t)
    + '<br><b>Card</b>: ' + SurfaceText(FCard, t)
    + '<br><b>Selected day</b>: ' + SurfaceText(FLens, t)
    + '<br><b>Pop-up</b>: ' + SurfaceText(FPopupContent, t);
  if TTMSFNCMotion.ReducedMotion then
    s := s + '<br>Reduce motion: the journal jumps.';
  if FSurfaceStatus.Text <> s then
    FSurfaceStatus.Text := s;
end;

initialization
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoBar, sfrBar);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoPane, sfrPane);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoCard, sfrCard);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoLens, sfrControl);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoPopupContent, sfrPopup);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoDialogContent, sfrDialog);
  TTMSFNCSurfaceMaterials.RegisterRole(TDemoJournal, sfrNone);

end.
