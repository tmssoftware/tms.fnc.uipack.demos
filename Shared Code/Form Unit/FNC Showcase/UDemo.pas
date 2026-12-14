unit UDemo;

{ TMS FNC UI Pack - FNC Showcase

  One application with the highlights of FNC together, the first demo to open:
  * Tour: six stops, each a real page of this form;
  * Themes and glass: a gallery of themed controls and the theme panel, which switches between
    the Glass, Fluent, Microsoft 365 and Material 3 themes, light or dark, the window backdrop, the window glass
    (Subtle, Standard or Clear), the blur, tint and rim of the glass material and the accent of the running app;
  * Master-detail: customers with their orders in one data grid, the customers with late orders first; the selected
    order shows as a card next to the grid;
  * Kanban: a sprint board with swimlanes and work-in-progress limits; a refused drop says why; a thousand archived
    cards added in one go show that the board stays fast;
  * Ask the grid: the AI companion turns a sentence into a filter, a sort or totals that you accept or undo, and
    answers a question from the rows; saved views are one click away;
  * Ask AI in the IDE: what a developer does in the form designer, with a plan as Ask AI shows it;
  * 100,000 rows: an unbound data grid filled in code, with the time it took.
  The data is bundled with the demo (UShowcaseData). Until a model is chosen in AI settings the AI companion asks
  the demo model (UShowcaseModel): it answers the examples of the page from a script and sends nothing. The key of a
  chosen model is read at run time from the environment variable or the credential store entry <PROVIDER>_API_KEY
  (the provider key of TTMSFNCAISettings in capitals). }

interface

uses
  {$IFDEF VCL}
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Types, System.UITypes, System.Variants, System.Classes,
  System.DateUtils, System.Math, System.StrUtils, System.Diagnostics, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCTheme, VCL.TMSFNCLooks, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCRadioButton, VCL.TMSFNCEdit, VCL.TMSFNCComboBox, VCL.TMSFNCTrackBar, VCL.TMSFNCSwitch,
  VCL.TMSFNCSegmentedControl, VCL.TMSFNCBadge, VCL.TMSFNCTabSet, VCL.TMSFNCProgressBar, VCL.TMSFNCCardPanel,
  VCL.TMSFNCSplitView, VCL.TMSFNCStatusBar, VCL.TMSFNCStepper, VCL.TMSFNCThemeSelector, VCL.TMSFNCAccentSelector,
  VCL.TMSFNCPopup, VCL.TMSFNCToast, VCL.TMSFNCNumberBox, VCL.TMSFNCDatePicker, VCL.TMSFNCKanbanBoard,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  VCL.TMSFNCAIProviders, VCL.TMSFNCAIService, VCL.TMSFNCAICompanion, VCL.TMSFNCAIPlanView, VCL.TMSFNCAIParts,
  {$ENDIF}
  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Variants, System.Classes, System.DateUtils, System.Math,
  System.StrUtils, System.Diagnostics, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCTheme, FMX.TMSFNCLooks, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCRadioButton, FMX.TMSFNCEdit, FMX.TMSFNCComboBox, FMX.TMSFNCTrackBar, FMX.TMSFNCSwitch,
  FMX.TMSFNCSegmentedControl, FMX.TMSFNCBadge, FMX.TMSFNCTabSet, FMX.TMSFNCProgressBar, FMX.TMSFNCCardPanel,
  FMX.TMSFNCSplitView, FMX.TMSFNCStatusBar, FMX.TMSFNCStepper, FMX.TMSFNCThemeSelector, FMX.TMSFNCAccentSelector,
  FMX.TMSFNCPopup, FMX.TMSFNCToast, FMX.TMSFNCNumberBox, FMX.TMSFNCDatePicker, FMX.TMSFNCKanbanBoard,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  FMX.TMSFNCAIProviders, FMX.TMSFNCAIService, FMX.TMSFNCAICompanion, FMX.TMSFNCAIPlanView, FMX.TMSFNCAIParts,
  {$ENDIF}
  TMS.TMSFNCAIBase, TMS.TMSFNCCapabilityTypes, TMS.TMSFNCDataSettings, Data.DB, UShowcaseData, UShowcaseModel;

type
  TShowcaseForm = class(TForm)
    TitleBar: TTMSFNCPanel;
    TitleActions: TTMSFNCPanel;
    ThemesButton: TTMSFNCButton;
    TitleModeSelector: TTMSFNCThemeSelector;
    AppTitle: TTMSFNCHTMLText;
    AskEdit: TTMSFNCEdit;
    StatusBar: TTMSFNCStatusBar;
    Navigation: TTMSFNCSplitView;
    Content: TTMSFNCPanel;
    TourPage: TTMSFNCPanel;
    TourHeader: TTMSFNCPanel;
    TourActions: TTMSFNCPanel;
    NextStopButton: TTMSFNCButton;
    TourTexts: TTMSFNCPanel;
    TourTitle: TTMSFNCHTMLText;
    TourSubtitle: TTMSFNCHTMLText;
    TourStepper: TTMSFNCStepper;
    TourRow1: TTMSFNCPanel;
    ThemesTile: TTMSFNCCardPanel;
    ThemesTileText: TTMSFNCHTMLText;
    MasterDetailTile: TTMSFNCCardPanel;
    MasterDetailTileText: TTMSFNCHTMLText;
    KanbanTile: TTMSFNCCardPanel;
    KanbanTileText: TTMSFNCHTMLText;
    TourRow2: TTMSFNCPanel;
    AskTile: TTMSFNCCardPanel;
    AskTileText: TTMSFNCHTMLText;
    IdeTile: TTMSFNCCardPanel;
    IdeTileText: TTMSFNCHTMLText;
    RowsTile: TTMSFNCCardPanel;
    RowsTileText: TTMSFNCHTMLText;
    ThemesPage: TTMSFNCPanel;
    ThemesHeader: TTMSFNCPanel;
    ThemesActions: TTMSFNCPanel;
    ThemePanelButton: TTMSFNCButton;
    ThemesTexts: TTMSFNCPanel;
    ThemesTitle: TTMSFNCHTMLText;
    ThemesSubtitle: TTMSFNCHTMLText;
    GalleryRow: TTMSFNCPanel;
    OrderCard: TTMSFNCCardPanel;
    OrderCardContent: TTMSFNCPanel;
    CustomerCaption: TTMSFNCHTMLText;
    CustomerEdit: TTMSFNCEdit;
    StatusCaption: TTMSFNCHTMLText;
    StatusCombo: TTMSFNCComboBox;
    FulfilmentCaption: TTMSFNCHTMLText;
    FulfilmentTrack: TTMSFNCTrackBar;
    FulfilmentValue: TTMSFNCHTMLText;
    ExpressCaption: TTMSFNCHTMLText;
    ExpressSwitch: TTMSFNCSwitch;
    ExpressText: TTMSFNCHTMLText;
    ConfirmCaption: TTMSFNCHTMLText;
    ConfirmCheck: TTMSFNCCheckBox;
    CarrierCaption: TTMSFNCHTMLText;
    RoadRadio: TTMSFNCRadioButton;
    AirRadio: TTMSFNCRadioButton;
    SeaRadio: TTMSFNCRadioButton;
    PeriodSegmented: TTMSFNCSegmentedControl;
    PeriodCaption: TTMSFNCHTMLText;
    SaveOrderButton: TTMSFNCButton;
    CancelOrderButton: TTMSFNCButton;
    DiscardOrderButton: TTMSFNCButton;
    GalleryCard: TTMSFNCCardPanel;
    GalleryCardContent: TTMSFNCPanel;
    BadgesCaption: TTMSFNCHTMLText;
    OpenBadge: TTMSFNCBadge;
    PackingBadge: TTMSFNCBadge;
    ShippedBadge: TTMSFNCBadge;
    LateBadge: TTMSFNCBadge;
    PlannedBadge: TTMSFNCBadge;
    AIBadge: TTMSFNCBadge;
    TabsCaption: TTMSFNCHTMLText;
    DetailTabs: TTMSFNCTabSet;
    InputsCaption: TTMSFNCHTMLText;
    GallerySearch: TTMSFNCEdit;
    DisabledEdit: TTMSFNCEdit;
    ProgressCaption: TTMSFNCHTMLText;
    GalleryProgress: TTMSFNCProgressBar;
    MasterDetailPage: TTMSFNCPanel;
    MasterDetailHeader: TTMSFNCPanel;
    MasterDetailActions: TTMSFNCPanel;
    CustomerFilter: TTMSFNCSegmentedControl;
    MasterDetailTexts: TTMSFNCPanel;
    MasterDetailTitle: TTMSFNCHTMLText;
    MasterDetailSubtitle: TTMSFNCHTMLText;
    MasterDetailBody: TTMSFNCPanel;
    RecordCard: TTMSFNCCardPanel;
    RecordEmpty: TTMSFNCHTMLText;
    RecordBody: TTMSFNCPanel;
    RecordStatus: TTMSFNCBadge;
    RecordCustomerCaption: TTMSFNCHTMLText;
    RecordCustomer: TTMSFNCHTMLText;
    RecordContactCaption: TTMSFNCHTMLText;
    RecordContact: TTMSFNCHTMLText;
    RecordDateCaption: TTMSFNCHTMLText;
    RecordDate: TTMSFNCHTMLText;
    RecordAmountCaption: TTMSFNCHTMLText;
    RecordAmount: TTMSFNCHTMLText;
    RecordFulfilmentCaption: TTMSFNCHTMLText;
    RecordFulfilment: TTMSFNCHTMLText;
    RecordProgress: TTMSFNCProgressBar;
    RecordExpress: TTMSFNCHTMLText;
    ShipButton: TTMSFNCButton;
    CustomersGrid: TTMSFNCDataGrid;
    KanbanPage: TTMSFNCPanel;
    KanbanHeader: TTMSFNCPanel;
    KanbanActions: TTMSFNCPanel;
    KanbanInfo: TTMSFNCHTMLText;
    KanbanTexts: TTMSFNCPanel;
    KanbanTitle: TTMSFNCHTMLText;
    KanbanSubtitle: TTMSFNCHTMLText;
    KanbanBar: TTMSFNCPanel;
    CardFilter: TTMSFNCEdit;
    LanesCheck: TTMSFNCCheckBox;
    LimitCheck: TTMSFNCCheckBox;
    ArchiveCheck: TTMSFNCCheckBox;
    NewCardButton: TTMSFNCButton;
    KanbanBody: TTMSFNCPanel;
    CardDetails: TTMSFNCCardPanel;
    CardEmpty: TTMSFNCHTMLText;
    CardFields: TTMSFNCPanel;
    CardTitleCaption: TTMSFNCHTMLText;
    CardTitleEdit: TTMSFNCEdit;
    CardOwnerCaption: TTMSFNCHTMLText;
    CardOwnerCombo: TTMSFNCComboBox;
    CardPriorityCaption: TTMSFNCHTMLText;
    CardPriority: TTMSFNCSegmentedControl;
    CardPointsCaption: TTMSFNCHTMLText;
    CardPoints: TTMSFNCNumberBox;
    CardDue: TTMSFNCDatePicker;
    CardNotesCaption: TTMSFNCHTMLText;
    CardNotes: TTMSFNCHTMLText;
    MoveCardButton: TTMSFNCButton;
    Board: TTMSFNCKanbanBoard;
    AskPage: TTMSFNCPanel;
    AskHeader: TTMSFNCPanel;
    AskActions: TTMSFNCPanel;
    ViewChips: TTMSFNCSegmentedControl;
    AskTexts: TTMSFNCPanel;
    AskTitle: TTMSFNCHTMLText;
    AskSubtitle: TTMSFNCHTMLText;
    SuggestionBar: TTMSFNCPanel;
    SuggestionCaption: TTMSFNCHTMLText;
    SuggestFilterButton: TTMSFNCButton;
    SuggestQuestionButton: TTMSFNCButton;
    SuggestGroupButton: TTMSFNCButton;
    AskBody: TTMSFNCPanel;
    AnswerCard: TTMSFNCCardPanel;
    AnswerButtons: TTMSFNCPanel;
    UndoRequestButton: TTMSFNCButton;
    SaveViewButton: TTMSFNCButton;
    AnswerText: TTMSFNCHTMLText;
    ProposalButtons: TTMSFNCPanel;
    AcceptButton: TTMSFNCButton;
    SkipButton: TTMSFNCButton;
    ModelBar: TTMSFNCPanel;
    ModelText: TTMSFNCHTMLText;
    ModelButtons: TTMSFNCPanel;
    AISettingsButton: TTMSFNCButton;
    OrdersGrid: TTMSFNCDataGrid;
    IdePage: TTMSFNCPanel;
    IdeHeader: TTMSFNCPanel;
    IdeTexts: TTMSFNCPanel;
    IdeTitle: TTMSFNCHTMLText;
    IdeSubtitle: TTMSFNCHTMLText;
    IdeBody: TTMSFNCPanel;
    IdeStepsCard: TTMSFNCCardPanel;
    IdeStep1: TTMSFNCHTMLText;
    IdeStep2: TTMSFNCHTMLText;
    IdeStep3: TTMSFNCHTMLText;
    IdeStep4: TTMSFNCHTMLText;
    IdeNote: TTMSFNCHTMLText;
    IdePlanCard: TTMSFNCCardPanel;
    IdePrompt: TTMSFNCHTMLText;
    IdePlanFooter: TTMSFNCHTMLText;
    IdePlan: TTMSFNCAIPlanView;
    RowsPage: TTMSFNCPanel;
    RowsHeader: TTMSFNCPanel;
    RowsActions: TTMSFNCPanel;
    RefillButton: TTMSFNCButton;
    RowsInfo: TTMSFNCHTMLText;
    RowsTexts: TTMSFNCPanel;
    RowsTitle: TTMSFNCHTMLText;
    RowsSubtitle: TTMSFNCHTMLText;
    BigGrid: TTMSFNCDataGrid;
    SettingsPage: TTMSFNCPanel;
    SettingsHeader: TTMSFNCPanel;
    SettingsTexts: TTMSFNCPanel;
    SettingsTitle: TTMSFNCHTMLText;
    SettingsSubtitle: TTMSFNCHTMLText;
    SettingsBody: TTMSFNCPanel;
    AppearanceCard: TTMSFNCCardPanel;
    AppearanceCardContent: TTMSFNCPanel;
    OpenThemePanelButton: TTMSFNCButton;
    DensityCaption: TTMSFNCHTMLText;
    DensitySegmented: TTMSFNCSegmentedControl;
    MotionCard: TTMSFNCCardPanel;
    MotionCardContent: TTMSFNCPanel;
    ReduceTransparencySwitch: TTMSFNCSwitch;
    ReduceTransparencyText: TTMSFNCHTMLText;
    ReduceMotionSwitch: TTMSFNCSwitch;
    ReduceMotionText: TTMSFNCHTMLText;
    MotionNote: TTMSFNCHTMLText;
    CompanionCard: TTMSFNCCardPanel;
    CompanionCardContent: TTMSFNCPanel;
    CompanionOnSwitch: TTMSFNCSwitch;
    CompanionOnText: TTMSFNCHTMLText;
    ProposalSwitch: TTMSFNCSwitch;
    ProposalText: TTMSFNCHTMLText;
    PrivacyNote: TTMSFNCHTMLText;
    SettingsModelText: TTMSFNCHTMLText;
    SettingsAIButton: TTMSFNCButton;
    ThemePanel: TTMSFNCCardPanel;
    ThemePanelContent: TTMSFNCPanel;
    ThemeCaption: TTMSFNCHTMLText;
    FamilySegmented: TTMSFNCSegmentedControl;
    ModeSelector: TTMSFNCThemeSelector;
    BackdropCaption: TTMSFNCHTMLText;
    BackdropSegmented: TTMSFNCSegmentedControl;
    WindowGlassCaption: TTMSFNCHTMLText;
    GlassSegmented: TTMSFNCSegmentedControl;
    GlassCaption: TTMSFNCHTMLText;
    BlurCaption: TTMSFNCHTMLText;
    BlurTrack: TTMSFNCTrackBar;
    BlurValue: TTMSFNCHTMLText;
    TintCaption: TTMSFNCHTMLText;
    TintTrack: TTMSFNCTrackBar;
    TintValue: TTMSFNCHTMLText;
    RimCaption: TTMSFNCHTMLText;
    RimTrack: TTMSFNCTrackBar;
    RimValue: TTMSFNCHTMLText;
    AccentCaption: TTMSFNCHTMLText;
    AccentSelector: TTMSFNCAccentSelector;
    ThemeManager: TTMSFNCThemeManager;
    ThemePopup: TTMSFNCPopup;
    AIService: TTMSFNCAIService;
    AICompanion: TTMSFNCAICompanion;
    BoardToast: TTMSFNCToast;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    {$IFDEF FMX}
    procedure FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
    procedure AskEditKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
    {$ELSE}
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    {$ENDIF}
    procedure NavigationItemIndexChanged(Sender: TObject);
    procedure TileClick(Sender: TObject);
    procedure NextStopButtonClick(Sender: TObject);
    procedure TourStepperStepClick(Sender: TObject; AIndex: Integer; var AAllow: Boolean);
    procedure ThemesButtonClick(Sender: TObject);
    procedure ThemePopupPopup(Sender: TObject);
    procedure FamilySegmentedChange(Sender: TObject);
    procedure BackdropSegmentedChange(Sender: TObject);
    procedure GlassSegmentedChange(Sender: TObject);
    procedure GlassTrackValueChanged(Sender: TObject; AValue: Single);
    procedure FulfilmentTrackValueChange(Sender: TObject; AValue: Single);
    procedure CustomerFilterChange(Sender: TObject);
    procedure CustomersGridDetailCreated(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow: Integer;
      ADetail: TTMSFNCDataGridRenderer);
    procedure ShipButtonClick(Sender: TObject);
    procedure BoardSelectItem(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn; AItem: TTMSFNCKanbanBoardItem);
    procedure BoardBeforeDropItem(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
      AFromItem, AToItem: TTMSFNCKanbanBoardItem; var ACanDrop: Boolean);
    procedure BoardAfterDropItem(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
      AFromItem, AToItem: TTMSFNCKanbanBoardItem);
    procedure CardFilterChange(Sender: TObject);
    procedure LanesCheckChange(Sender: TObject);
    procedure LimitCheckChange(Sender: TObject);
    procedure ArchiveCheckChange(Sender: TObject);
    procedure NewCardButtonClick(Sender: TObject);
    procedure CardFieldChange(Sender: TObject);
    procedure CardOwnerComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure CardDueDateSelected(Sender: TObject; ADate: TDate);
    procedure MoveCardButtonClick(Sender: TObject);
    procedure ViewChipsChange(Sender: TObject);
    procedure SuggestionClick(Sender: TObject);
    procedure AICompanionStatusChanged(Sender: TObject);
    procedure AcceptButtonClick(Sender: TObject);
    procedure SkipButtonClick(Sender: TObject);
    procedure UndoRequestButtonClick(Sender: TObject);
    procedure SaveViewButtonClick(Sender: TObject);
    procedure AISettingsButtonClick(Sender: TObject);
    procedure AIServiceGetAPIKey(Sender: TObject; AProfile: TTMSFNCAIProfile; var AKey: string);
    procedure RefillButtonClick(Sender: TObject);
    procedure DensitySegmentedChange(Sender: TObject);
    procedure PreferenceSwitchChange(Sender: TObject);
    procedure CompanionSwitchChange(Sender: TObject);
  private
    FPages: TArray<TTMSFNCPanel>;
    FPage: Integer;
    FSyncing: Boolean;
    FCards: TArray<TShowcaseCard>;
    FBaseCards: Integer;
    FArchiveStart: Integer;
    FLastStop: Integer;
    FOrderId: Integer;
    FPlan: TTMSFNCAIPlan;
    FRowsFilled: Boolean;
    FAsked: string;
    FBoardInfo: string;
    FDemoModel: ITMSFNCAITransport;
    procedure ShowPage(AIndex: Integer);
    procedure RunAsk(const AText: string);
    procedure Ask(const AText: string);
    procedure SyncThemePanel;
    procedure SetGlassToken(AToken: TTMSFNCSurfaceToken; const AValue: string);
    procedure UpdateGlassValues;
    procedure DetailSelectCell(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
    procedure ShowOrder(AOrderId: Integer);
    procedure FillBoard;
    function AddCardItem(AIndex: Integer): TTMSFNCKanbanBoardItem;
    function CardOf(AItem: TTMSFNCKanbanBoardItem): Integer;
    function CardText(AIndex: Integer): string;
    procedure UpdateCardItem(AItem: TTMSFNCKanbanBoardItem);
    procedure UpdateTotals;
    procedure ApplyCardFilter;
    procedure ShowCard(AItem: TTMSFNCKanbanBoardItem);
    procedure AddArchive;
    procedure SaveViews;
    function NewDemoModel: ITMSFNCAITransport;
    procedure UseDemoModel;
    function AsksDemoModel: Boolean;
    procedure UpdateModelText;
    procedure BuildPlan;
    procedure FillRows;
    {$IFDEF VCL}
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    {$ENDIF}
  public
  end;

var
  ShowcaseForm: TShowcaseForm;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

const
  PageTour = 0;
  PageAsk = 4;
  PageRows = 6;
  PageSettings = 7;
  ThemeFamilies: array[0..3] of string = ('Glass', 'Fluent', 'Microsoft 365', 'Material 3');
  Backdrops: array[0..4] of TTMSFNCWindowBackdrop = (wbdAuto, wbdMica, wbdAcrylic, wbdGlass, wbdNone);
  ColumnNames: array[0..4] of string = ('Backlog', 'To do', 'In progress', 'Review', 'Done');
  ColumnLimits: array[0..4] of Integer = (0, 6, 3, 2, 0);
  LaneNames: array[0..1] of string = ('Expedite', 'Planned');
  ColumnDone = 4;
  ArchiveSize = 1000;
  StatusShipped = 'Shipped';
  ViewAll = 'All orders';
  ViewLate = 'Late';
  ViewLateByCustomer = 'Late by customer';
  ViewMine = 'My view';
  BigRowCount = 100000;
  KeySuffix = '_API_KEY';
  DemoModelURL = 'http://localhost';
  DemoModelName = 'demo';
  AnswerFilter = 'filter';
  AnswerQuestion = 'question';
  AnswerGroup = 'group';
  AnswerOther = 'other';
  Dot = ' '#$00B7' ';

function Plain(const AText: string): string;
begin
  Result := StringReplace(AText, '&', '&amp;', [rfReplaceAll]);
  Result := StringReplace(Result, '<', '&lt;', [rfReplaceAll]);
  Result := StringReplace(Result, '>', '&gt;', [rfReplaceAll]);
end;

// HTML text that stays on one line
function OnOneLine(const AText: string): string;
begin
  Result := StringReplace(AText, ' ', '&nbsp;', [rfReplaceAll]);
end;

function IsOn(ASwitch: TTMSFNCSwitch): Boolean;
begin
  Result := ASwitch.State = ssOn;
end;

// the key of a cloud provider by name: the session value, the credential store or the environment variable
function ProviderKey(AProvider: TTMSFNCAIProvider): string;
begin
  Result := '';
  if AProvider in [aipOpenAI..aipMistral] then
    Result := TTMSFNCDataSettings.Shared.Secret(UpperCase(TTMSFNCAISettings.ProviderKey(AProvider)) + KeySuffix, False);
end;

// TShowcaseForm

procedure TShowcaseForm.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  FPages := [TourPage, ThemesPage, MasterDetailPage, KanbanPage, AskPage, IdePage, RowsPage, SettingsPage];
  // the pop-up takes the size of its content as it is now, scaled for the screen
  ThemePopup.ContentControl := ThemePanel;
  FCards := Copy(ShowcaseData.Cards);
  FBaseCards := Length(FCards);
  FArchiveStart := -1;
  for I := 0 to High(ShowcaseData.Owners) do
    CardOwnerCombo.Items.Add(ShowcaseData.Owners[I]);
  FillBoard;
  ShowCard(nil);
  AICompanion.Today := ShowcaseData.AsOf;
  SaveViews;
  FDemoModel := NewDemoModel;
  UseDemoModel;
  UpdateModelText;
  BuildPlan;
  ShowPage(PageTour);
end;

procedure TShowcaseForm.FormDestroy(Sender: TObject);
begin
  IdePlan.Plan := nil;
  FPlan.Free;
end;

procedure TShowcaseForm.FormShow(Sender: TObject);
begin
  SyncThemePanel;
  {$IFDEF VCL}
  // the ask box shows its hint while it does not have the focus
  if Navigation.CanFocus then
    ActiveControl := Navigation;
  {$ENDIF}
end;

{$IFDEF FMX}
procedure TShowcaseForm.FormKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
{$ELSE}
procedure TShowcaseForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
{$ENDIF}
begin
  // Ctrl+K focuses the ask box; on the Ask page the companion handles it
  if (Key = Ord('K')) and (ssCtrl in Shift) and (FPage <> PageAsk) then
  begin
    AskEdit.SetFocus;
    Key := 0;
  end;
end;

{$IFDEF FMX}
procedure TShowcaseForm.AskEditKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
begin
  if Key = vkReturn then
  begin
    RunAsk(AskEdit.Text);
    Key := 0;
  end;
end;
{$ENDIF}

{$IFDEF VCL}
// Enter in the ask box runs the request; Windows would give it to the default button of the page first
procedure TShowcaseForm.CMDialogKey(var Message: TCMDialogKey);
begin
  if (Message.CharCode = VK_RETURN) and (ActiveControl = AskEdit) then
  begin
    RunAsk(AskEdit.Text);
    Message.Result := 1;
  end
  else
    inherited;
end;
{$ENDIF}

// a stop's name jumps to it; anything else is a request for the AI companion
procedure TShowcaseForm.RunAsk(const AText: string);
var
  s: string;
  I: Integer;
begin
  s := Trim(AText);
  if s = '' then
    Exit;
  AskEdit.Text := '';
  for I := 0 to Navigation.Items.Count - 1 do
    if (Navigation.Items[I].Kind = svikItem) and StartsText(s, Navigation.Items[I].Text) then
    begin
      ShowPage(Navigation.Items[I].DataInteger);
      Exit;
    end;
  ShowPage(PageAsk);
  Ask(s);
end;

procedure TShowcaseForm.Ask(const AText: string);
begin
  FAsked := AText;
  AICompanion.Execute(AText);
end;

procedure TShowcaseForm.ShowPage(AIndex: Integer);
var
  I: Integer;
begin
  FPage := AIndex;
  for I := 0 to High(FPages) do
    FPages[I].Visible := I = AIndex;
  for I := 0 to Navigation.Items.Count - 1 do
    if (Navigation.Items[I].Kind = svikItem) and (Navigation.Items[I].DataInteger = AIndex) and
      (Navigation.ItemIndex <> I) then
      Navigation.ItemIndex := I;
  if (AIndex > PageTour) and (AIndex < PageSettings) then
  begin
    FLastStop := AIndex;
    TourStepper.ActiveStep := AIndex - 1;
  end;
  if (AIndex = PageRows) and not FRowsFilled then
    FillRows;
end;

procedure TShowcaseForm.NavigationItemIndexChanged(Sender: TObject);
begin
  if Navigation.ItemIndex >= 0 then
    ShowPage(Navigation.Items[Navigation.ItemIndex].DataInteger);
end;

procedure TShowcaseForm.TileClick(Sender: TObject);
begin
  ShowPage((Sender as TComponent).Tag);
end;

procedure TShowcaseForm.NextStopButtonClick(Sender: TObject);
begin
  // the stop after the last one visited; after the last stop the tour starts again
  ShowPage(FLastStop mod PageRows + 1);
end;

procedure TShowcaseForm.TourStepperStepClick(Sender: TObject; AIndex: Integer; var AAllow: Boolean);
begin
  ShowPage(AIndex + 1);
end;

// themes and glass

// the panel opens under the button, aligned to its right edge when it would not fit on the right of the form
procedure TShowcaseForm.ThemesButtonClick(Sender: TObject);
var
  c: TControl;
  x: Single;
begin
  c := Sender as TControl;
  {$IFDEF FMX}
  x := c.LocalToAbsolute(PointF(0, 0)).X;
  {$ELSE}
  x := c.ClientOrigin.X - ClientOrigin.X;
  {$ENDIF}
  if x + ThemePanel.Width > ClientWidth then
    ThemePopup.HorizontalOffset := c.Width - ThemePanel.Width
  else
    ThemePopup.HorizontalOffset := 0;
  ThemePopup.PlacementControl := c;
  ThemePopup.Popup;
end;

procedure TShowcaseForm.ThemePopupPopup(Sender: TObject);
begin
  SyncThemePanel;
end;

procedure TShowcaseForm.SyncThemePanel;
var
  I: Integer;
  family: string;
  glass: Boolean;
begin
  FSyncing := True;
  try
    family := TTMSFNCTheme.ThemeFamily(TTMSFNCTheme.Current);
    for I := 0 to High(ThemeFamilies) do
      FamilySegmented.Items[I].Selected := SameText(family, ThemeFamilies[I]);
    for I := 0 to High(Backdrops) do
      BackdropSegmented.Items[I].Selected := ThemeManager.WindowBackdrop = Backdrops[I];
    for I := 0 to GlassSegmented.Items.Count - 1 do
      GlassSegmented.Items[I].Selected := Ord(ThemeManager.WindowGlass) = I;
    glass := SameText(family, ThemeFamilies[0]);
    BlurTrack.Enabled := glass;
    TintTrack.Enabled := glass;
    RimTrack.Enabled := glass;
    UpdateGlassValues;
  finally
    FSyncing := False;
  end;
end;

procedure TShowcaseForm.UpdateGlassValues;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  BlurTrack.Value := TTMSFNCSurfaceMaterials.TokenValue(t, sftGlassBlur);
  TintTrack.Value := TTMSFNCSurfaceMaterials.TokenValue(t, sftGlassTintOpacity) * 100;
  RimTrack.Value := TTMSFNCSurfaceMaterials.TokenValue(t, sftGlassRim);
  BlurValue.Text := Format('%.0f px', [BlurTrack.Value]);
  TintValue.Text := Format('%.0f %%', [TintTrack.Value]);
  RimValue.Text := Format('%.0f px', [RimTrack.Value]);
end;

procedure TShowcaseForm.FamilySegmentedChange(Sender: TObject);
var
  dark: Boolean;
  d: TTMSFNCThemeDefinition;
begin
  if FSyncing or (FamilySegmented.ItemIndex < 0) then
    Exit;
  d := TTMSFNCTheme.FindTheme(TTMSFNCTheme.Current);
  dark := Assigned(d) and (d.Mode = tmDark);
  ThemeManager.Theme := TTMSFNCTheme.ThemeForMode(ThemeFamilies[FamilySegmented.ItemIndex] + ' Light', dark);
  SyncThemePanel;
end;

procedure TShowcaseForm.BackdropSegmentedChange(Sender: TObject);
begin
  if not FSyncing and (BackdropSegmented.ItemIndex >= 0) then
    ThemeManager.WindowBackdrop := Backdrops[BackdropSegmented.ItemIndex];
end;

// the segments are in the order of the window glass levels
procedure TShowcaseForm.GlassSegmentedChange(Sender: TObject);
begin
  if not FSyncing and (GlassSegmented.ItemIndex >= 0) then
    ThemeManager.WindowGlass := TTMSFNCWindowGlass(GlassSegmented.ItemIndex);
end;

// a glass token of both glass themes, so that light and dark stay alike
procedure TShowcaseForm.SetGlassToken(AToken: TTMSFNCSurfaceToken; const AValue: string);
var
  m: Boolean;
  d: TTMSFNCThemeDefinition;
begin
  for m in [False, True] do
  begin
    d := TTMSFNCTheme.FindTheme(TTMSFNCTheme.ThemeForMode(ThemeFamilies[0] + ' Light', m));
    if not Assigned(d) then
      Continue;
    TTMSFNCSurfaceMaterials.SetToken(d, AToken, AValue);
    TTMSFNCTheme.RegisterTheme(d);
  end;
end;

procedure TShowcaseForm.GlassTrackValueChanged(Sender: TObject; AValue: Single);
var
  fs: TFormatSettings;
begin
  if FSyncing then
    Exit;
  fs := TFormatSettings.Invariant;
  if Sender = BlurTrack then
    SetGlassToken(sftGlassBlur, IntToStr(Round(AValue)))
  else if Sender = TintTrack then
    SetGlassToken(sftGlassTintOpacity, FloatToStr(Round(AValue) / 100, fs))
  else
    SetGlassToken(sftGlassRim, IntToStr(Round(AValue)));
  FSyncing := True;
  try
    UpdateGlassValues;
  finally
    FSyncing := False;
  end;
end;

procedure TShowcaseForm.FulfilmentTrackValueChange(Sender: TObject; AValue: Single);
begin
  FulfilmentValue.Text := Format('%.0f %%', [AValue]);
  GalleryProgress.Value := AValue;
end;

// master-detail

procedure TShowcaseForm.CustomerFilterChange(Sender: TObject);
begin
  ShowcaseData.Customers.Filter := ShowcaseData.CustomersLate.FieldName + ' > 0';
  ShowcaseData.Customers.Filtered := CustomerFilter.ItemIndex = 1;
end;

procedure TShowcaseForm.CustomersGridDetailCreated(Sender: TObject; AMaster: TTMSFNCDataGridRenderer;
  AMasterRow: Integer; ADetail: TTMSFNCDataGridRenderer);
begin
  ADetail.OnSelectCell := DetailSelectCell;
end;

// the first column of a detail is the order number
procedure TShowcaseForm.DetailSelectCell(Sender: TObject; AStartCell, AEndCell, AFocusedCell: TTMSFNCDataGridCellCoord);
begin
  ShowOrder(StrToIntDef((Sender as TTMSFNCDataGridRenderer).Strings[0, AFocusedCell.Row], 0));
end;

procedure TShowcaseForm.ShowOrder(AOrderId: Integer);
const
  Kinds: array[0..3] of TTMSFNCStatusKind = (tskInfo, tskWarning, tskSuccess, tskError);
  Statuses: array[0..3] of string = ('Open', 'Packing', 'Shipped', 'Late');
var
  o: TShowcaseOrder;
begin
  if not ShowcaseData.FindOrder(AOrderId, o) then
    Exit;
  FOrderId := AOrderId;
  RecordCard.Header.Text := 'Order ' + IntToStr(o.Id);
  RecordCard.Header.Description := Plain(o.Customer);
  RecordStatus.Text := o.Status;
  RecordStatus.BadgeKind := Kinds[Max(0, IndexText(o.Status, Statuses))];
  RecordCustomer.Text := Plain(o.Customer);
  RecordContact.Text := Plain(o.Contact);
  RecordDate.Text := o.DateText;
  RecordAmount.Text := o.AmountText;
  RecordFulfilment.Text := o.FulfilmentText;
  RecordProgress.Value := o.Fulfilment;
  if o.Express then
    RecordExpress.Text := 'Express delivery'
  else
    RecordExpress.Text := 'Standard delivery';
  ShipButton.Enabled := not SameText(o.Status, StatusShipped);
  RecordEmpty.Visible := False;
  RecordBody.Visible := True;
end;

procedure TShowcaseForm.ShipButtonClick(Sender: TObject);
begin
  ShowcaseData.MarkShipped(FOrderId);
  ShowOrder(FOrderId);
end;

// kanban: a card's index in FCards is kept in Tag, which a drop carries over to the new item

procedure TShowcaseForm.FillBoard;
var
  I: Integer;
begin
  Board.BeginUpdate;
  try
    for I := 0 to Board.Columns.Count - 1 do
      Board.Columns[I].Items.Clear;
    for I := 0 to High(FCards) do
      if FCards[I].Column >= 0 then
        AddCardItem(I);
  finally
    Board.EndUpdate;
  end;
  ApplyCardFilter;
  UpdateTotals;
end;

function TShowcaseForm.AddCardItem(AIndex: Integer): TTMSFNCKanbanBoardItem;
begin
  Result := Board.Columns[FCards[AIndex].Column].Items.Add;
  Result.Tag := AIndex + 1;
  UpdateCardItem(Result);
end;

function TShowcaseForm.CardOf(AItem: TTMSFNCKanbanBoardItem): Integer;
begin
  if Assigned(AItem) then
    Result := AItem.Tag - 1
  else
    Result := -1;
end;

// the owner, the points and the date each stay in one piece; the line breaks between them
function TShowcaseForm.CardText(AIndex: Integer): string;
var
  c: TShowcaseCard;
  s: string;
begin
  c := FCards[AIndex];
  Result := '<font color="var(--accent)">#' + c.Tag + '</font> <font color="var(--text-secondary)">' +
    OnOneLine(Plain(ShowcaseData.Owners[c.Owner]) + ' &middot;') + ' ' + OnOneLine(IntToStr(c.Points) + ' pts') +
    '</font>';
  if not c.HasDue then
    Exit;
  s := OnOneLine(FormatDateTime('mmm d', IncDay(Date, c.Due)));
  if (c.Due < 0) and (c.Column <> ColumnDone) then
    Result := Result + ' <font color="var(--error)">overdue ' + s + '</font>'
  else
    Result := Result + ' <font color="var(--text-secondary)">due ' + s + '</font>';
end;

procedure TShowcaseForm.UpdateCardItem(AItem: TTMSFNCKanbanBoardItem);
const
  Kinds: array[0..3] of TTMSFNCStatusKind = (tskNeutral, tskNone, tskWarning, tskError);
var
  I: Integer;
begin
  I := CardOf(AItem);
  if I < 0 then
    Exit;
  AItem.Title := FCards[I].Title;
  AItem.Text := CardText(I);
  AItem.StatusKind := Kinds[FCards[I].Priority];
  if LanesCheck.Checked then
    AItem.Lane := FCards[I].Lane
  else
    AItem.Lane := -1;
end;

procedure TShowcaseForm.UpdateTotals;
var
  I, J, k, pts, done, total, cards: Integer;
  col: TTMSFNCKanbanBoardColumn;
begin
  done := 0;
  total := 0;
  cards := 0;
  for I := 0 to Board.Columns.Count - 1 do
  begin
    col := Board.Columns[I];
    pts := 0;
    for J := 0 to col.Items.Count - 1 do
    begin
      k := CardOf(col.Items[J]);
      if k >= 0 then
      begin
        FCards[k].Column := I;
        Inc(pts, FCards[k].Points);
      end;
    end;
    col.FooterText := IntToStr(pts) + ' points';
    // a column with a limit shows count/limit by itself
    if col.WIPLimit > 0 then
      col.HeaderText := ColumnNames[I]
    else
      col.HeaderText := ColumnNames[I] + '  ' + IntToStr(col.Items.Count);
    Inc(total, pts);
    Inc(cards, col.Items.Count);
    if I = ColumnDone then
      done := pts;
  end;
  FBoardInfo := Format('%s cards' + Dot + '%d of %d points done', [FormatFloat('#,##0', cards), done, total]);
  KanbanInfo.Text := FBoardInfo;
end;

procedure TShowcaseForm.ApplyCardFilter;
var
  I, J, k: Integer;
  f: string;
  it: TTMSFNCKanbanBoardItem;
begin
  f := Trim(CardFilter.Text);
  Board.BeginUpdate;
  try
    for I := 0 to Board.Columns.Count - 1 do
      for J := 0 to Board.Columns[I].Items.Count - 1 do
      begin
        it := Board.Columns[I].Items[J];
        k := CardOf(it);
        it.Visible := (f = '') or ((k >= 0) and (ContainsText(FCards[k].Title, f) or ContainsText(FCards[k].Tag, f) or
          ContainsText(ShowcaseData.Owners[FCards[k].Owner], f)));
      end;
  finally
    Board.EndUpdate;
  end;
end;

procedure TShowcaseForm.ShowCard(AItem: TTMSFNCKanbanBoardItem);
var
  k: Integer;
begin
  k := CardOf(AItem);
  CardEmpty.Visible := k < 0;
  CardFields.Visible := k >= 0;
  if k < 0 then
    Exit;
  FSyncing := True;
  try
    CardDetails.Header.Description := Plain(ColumnNames[FCards[k].Column] + ', ' + LaneNames[FCards[k].Lane]);
    CardTitleEdit.Text := FCards[k].Title;
    CardOwnerCombo.ItemIndex := FCards[k].Owner;
    CardPriority.ItemIndex := FCards[k].Priority;
    CardPoints.Value := FCards[k].Points;
    CardDue.SelectedDate := IncDay(Date, FCards[k].Due);
    CardNotes.Text := Plain(FCards[k].Notes);
    MoveCardButton.Enabled := FCards[k].Column < ColumnDone;
  finally
    FSyncing := False;
  end;
end;

procedure TShowcaseForm.BoardSelectItem(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn;
  AItem: TTMSFNCKanbanBoardItem);
begin
  ShowCard(AItem);
end;

// the board refuses a card for a full column by itself; the toast says why
procedure TShowcaseForm.BoardBeforeDropItem(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
  AFromItem, AToItem: TTMSFNCKanbanBoardItem; var ACanDrop: Boolean);
begin
  if not ACanDrop and Assigned(AToColumn) and (AToColumn <> AFromColumn) and (AToColumn.WIPLimit > 0) then
    BoardToast.ShowWarning('Column is full', Format('%s holds at most %d cards. Finish one first.',
      [ColumnNames[AToColumn.Index], AToColumn.WIPLimit]));
end;

procedure TShowcaseForm.BoardAfterDropItem(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
  AFromItem, AToItem: TTMSFNCKanbanBoardItem);
var
  k: Integer;
begin
  UpdateTotals;
  k := CardOf(AToItem);
  if k >= 0 then
  begin
    if LanesCheck.Checked then
      FCards[k].Lane := Max(0, AToItem.Lane);
    // a done card is never overdue
    AToItem.Text := CardText(k);
  end;
  ShowCard(AToItem);
end;

procedure TShowcaseForm.CardFilterChange(Sender: TObject);
begin
  ApplyCardFilter;
end;

procedure TShowcaseForm.LanesCheckChange(Sender: TObject);
var
  I, J: Integer;
begin
  Board.BeginUpdate;
  try
    for I := 0 to Board.Columns.Count - 1 do
      for J := 0 to Board.Columns[I].Items.Count - 1 do
        UpdateCardItem(Board.Columns[I].Items[J]);
    Board.Lanes.Clear;
    if LanesCheck.Checked then
      for I := 0 to High(LaneNames) do
        Board.Lanes.Add.Text := LaneNames[I];
  finally
    Board.EndUpdate;
  end;
end;

procedure TShowcaseForm.LimitCheckChange(Sender: TObject);
var
  I: Integer;
begin
  Board.Interaction.EnforceWIPLimit := LimitCheck.Checked;
  for I := 0 to Board.Columns.Count - 1 do
    if LimitCheck.Checked then
      Board.Columns[I].WIPLimit := ColumnLimits[I]
    else
      Board.Columns[I].WIPLimit := 0;
  UpdateTotals;
end;

// the cards of earlier sprints, closed: the work of the sprint cards, again and again
procedure TShowcaseForm.AddArchive;
var
  I: Integer;
  c: TShowcaseCard;
begin
  if FArchiveStart >= 0 then
    Exit;
  FArchiveStart := Length(FCards);
  SetLength(FCards, FArchiveStart + ArchiveSize);
  for I := 0 to ArchiveSize - 1 do
  begin
    c := FCards[I mod FBaseCards];
    c.Notes := Format('Closed in sprint %d. %s', [13 - (I div FBaseCards) mod 13, c.Notes]);
    c.HasDue := True;
    c.Due := -14 - I div 8;
    c.Column := ColumnDone;
    c.Lane := 1;
    FCards[FArchiveStart + I] := c;
  end;
end;

procedure TShowcaseForm.ArchiveCheckChange(Sender: TObject);
var
  sw: TStopwatch;
begin
  sw := TStopwatch.StartNew;
  ShowCard(nil);
  if ArchiveCheck.Checked then
    AddArchive
  else if FArchiveStart >= 0 then
  begin
    // the cards added after the archive stay
    Delete(FCards, FArchiveStart, ArchiveSize);
    FArchiveStart := -1;
  end;
  Board.Columns[ColumnDone].Expanded := ArchiveCheck.Checked;
  FillBoard;
  sw.Stop;
  KanbanInfo.Text := FBoardInfo + Format(Dot + 'filled in %d ms', [sw.ElapsedMilliseconds]);
end;

procedure TShowcaseForm.NewCardButtonClick(Sender: TObject);
var
  c: TShowcaseCard;
  it: TTMSFNCKanbanBoardItem;
begin
  c.Title := 'New card';
  c.Notes := 'Describe the work, then drag the card to To do.';
  c.Tag := 'triage';
  c.Owner := 0;
  c.Points := 1;
  c.HasDue := True;
  c.Due := 7;
  c.Priority := 1;
  c.Column := 0;
  c.Lane := 1;
  FCards := FCards + [c];
  it := AddCardItem(High(FCards));
  CardFilter.Text := '';
  ApplyCardFilter;
  UpdateTotals;
  Board.SelectedItem := it;
  ShowCard(it);
  CardTitleEdit.SetFocus;
end;

procedure TShowcaseForm.CardFieldChange(Sender: TObject);
var
  k: Integer;
begin
  k := CardOf(Board.SelectedItem);
  if FSyncing or (k < 0) then
    Exit;
  if Trim(CardTitleEdit.Text) <> '' then
    FCards[k].Title := CardTitleEdit.Text;
  if CardPriority.ItemIndex >= 0 then
    FCards[k].Priority := CardPriority.ItemIndex;
  FCards[k].Points := Round(CardPoints.Value);
  UpdateCardItem(Board.SelectedItem);
  UpdateTotals;
end;

procedure TShowcaseForm.CardOwnerComboItemSelected(Sender: TObject; AText: string; AItemIndex: Integer);
var
  k: Integer;
begin
  k := CardOf(Board.SelectedItem);
  if FSyncing or (k < 0) or (AItemIndex < 0) then
    Exit;
  FCards[k].Owner := AItemIndex;
  UpdateCardItem(Board.SelectedItem);
end;

procedure TShowcaseForm.CardDueDateSelected(Sender: TObject; ADate: TDate);
var
  k: Integer;
begin
  k := CardOf(Board.SelectedItem);
  if FSyncing or (k < 0) then
    Exit;
  FCards[k].HasDue := True;
  FCards[k].Due := Trunc(ADate) - Trunc(Date);
  UpdateCardItem(Board.SelectedItem);
end;

procedure TShowcaseForm.MoveCardButtonClick(Sender: TObject);
var
  it, nw: TTMSFNCKanbanBoardItem;
  col: TTMSFNCKanbanBoardColumn;
begin
  it := Board.SelectedItem;
  if not Assigned(it) or (it.Column.Index >= ColumnDone) then
    Exit;
  col := Board.Columns[it.Column.Index + 1];
  if col.IsAtLimit then
  begin
    BoardToast.ShowWarning('Column is full', Format('%s holds at most %d cards. Finish one first.',
      [ColumnNames[col.Index], col.WIPLimit]));
    Exit;
  end;
  nw := col.Items.Add;
  nw.Assign(it);
  it.Column.Items.Delete(it.Index);
  UpdateTotals;
  nw.Text := CardText(CardOf(nw));
  Board.SelectedItem := nw;
  ShowCard(nw);
end;

// ask the grid

procedure TShowcaseForm.SaveViews;
var
  s: TTMSFNCDataState;
  late: TTMSFNCDataCondition;
  sort, byCustomer: TTMSFNCDataSort;
begin
  AIService.Memory.SaveView(ViewAll, s.ToJSON);
  late.Field := ShowcaseData.OrderListStatus.FieldName;
  late.Comparison := dcoEqual;
  late.Value := ViewLate;
  sort.Field := ShowcaseData.OrderListAmount.FieldName;
  sort.Descending := True;
  s.Conditions := [late];
  s.Sorts := [sort];
  AIService.Memory.SaveView(ViewLate, s.ToJSON);
  byCustomer.Field := ShowcaseData.OrderListCustomer.FieldName;
  byCustomer.Descending := False;
  s.Sorts := [byCustomer, sort];
  AIService.Memory.SaveView(ViewLateByCustomer, s.ToJSON);
end;

procedure TShowcaseForm.ViewChipsChange(Sender: TObject);
begin
  if ViewChips.ItemIndex < 0 then
    Exit;
  FAsked := '';
  AICompanion.ShowView(ViewChips.Items[ViewChips.ItemIndex].Text);
end;

procedure TShowcaseForm.SuggestionClick(Sender: TObject);
begin
  Ask((Sender as TTMSFNCButton).Text);
end;

procedure TShowcaseForm.AICompanionStatusChanged(Sender: TObject);
var
  s: string;
begin
  s := Plain(AICompanion.StatusText);
  if FAsked <> '' then
    s := '<b>' + Plain(FAsked) + '</b><br><br>' + s;
  AnswerText.Text := s;
  ProposalButtons.Visible := AICompanion.Status = acsProposed;
  UndoRequestButton.Enabled := AICompanion.CanUndo;
  UpdateModelText;
end;

procedure TShowcaseForm.AcceptButtonClick(Sender: TObject);
begin
  AICompanion.AcceptProposal;
end;

procedure TShowcaseForm.SkipButtonClick(Sender: TObject);
begin
  AICompanion.SkipProposal;
end;

procedure TShowcaseForm.UndoRequestButtonClick(Sender: TObject);
begin
  AICompanion.Undo;
end;

procedure TShowcaseForm.SaveViewButtonClick(Sender: TObject);
var
  I: Integer;
begin
  if not AICompanion.SaveView(ViewMine) then
    Exit;
  for I := 0 to ViewChips.Items.Count - 1 do
    if SameText(ViewChips.Items[I].Text, ViewMine) then
      Exit;
  ViewChips.Items.AddItem(ViewMine);
end;

// the demo model answers the examples of the page
function TShowcaseForm.NewDemoModel: ITMSFNCAITransport;
var
  m: TShowcaseModel;
  d: TShowcaseData;
begin
  d := ShowcaseData;
  m := TShowcaseModel.Create(d.ModelAnswer(AnswerOther),
    function: string
    begin
      Result := AICompanion.LastRequest;
    end);
  Result := m;
  m.Add(SuggestFilterButton.Text, d.ModelAnswer(AnswerFilter));
  m.Add(SuggestQuestionButton.Text, d.ModelAnswer(AnswerQuestion));
  m.Add(SuggestGroupButton.Text, d.ModelAnswer(AnswerGroup));
end;

// the service takes the demo model for a model on this computer, which needs no key; its requests end in the demo
procedure TShowcaseForm.UseDemoModel;
var
  s: TTMSFNCAISettings;
begin
  s := AIService.Profiles[0].Settings;
  s.Provider := aipCustom;
  s.BaseURL := DemoModelURL;
  s.Model := DemoModelName;
  AIService.Transport := FDemoModel;
end;

function TShowcaseForm.AsksDemoModel: Boolean;
begin
  Result := AIService.Transport = FDemoModel;
end;

procedure TShowcaseForm.UpdateModelText;
var
  t: string;
begin
  if AsksDemoModel then
    t := 'Demo model: scripted answers to the three examples, nothing leaves this computer. AI settings chooses ' +
      'your own model.'
  else
    t := 'Model: ' + Plain(AIService.Profiles[0].Settings.DisplayName);
  ModelText.Text := t;
  SettingsModelText.Text := t;
end;

// the dialog starts without a model while the demo model answers, and the demo model stays until one is chosen
procedure TShowcaseForm.AISettingsButtonClick(Sender: TObject);
var
  s: TTMSFNCAISettings;
begin
  s := AIService.Profiles[0].Settings;
  if AsksDemoModel then
  begin
    s.Provider := aipNone;
    s.BaseURL := '';
    s.Model := '';
  end;

  try
    TTMSFNCAISettingsDialog.Edit(s);
  finally
    if s.Provider = aipNone then
      UseDemoModel
    else
      AIService.Transport := nil;
    UpdateModelText;
  end;
end;

procedure TShowcaseForm.AIServiceGetAPIKey(Sender: TObject; AProfile: TTMSFNCAIProfile; var AKey: string);
begin
  if AKey = '' then
    AKey := ProviderKey(AProfile.Provider);
end;

// ask AI in the IDE: the plan as Ask AI showed it for the sentence on the page
procedure TShowcaseForm.BuildPlan;
begin
  FPlan := TTMSFNCAIPlan.Create;
  FPlan.Title := 'Customers with their orders';
  FPlan.Goal := 'Show the customers with their orders below, a total per customer, and let users ask the grid in '
    + 'words.';
  FPlan.AddStep('Bind DataGrid1 to the customers', 'The grid shows one row per customer from CustomersSource.',
    'DataGrid1.DataSource = CustomersSource', nil);
  FPlan.AddStep('Add a detail view with the orders', 'Orders has Customers as its MasterSource: every customer opens '
    + 'into its orders in place.', 'MasterDetail enabled, inline grid', nil);
  FPlan.AddStep('Captions and formats for 7 columns', 'Amounts with two decimals, dates as 31 Oct 2026, the order '
    + 'count and total per customer in the summary line.', '7 columns formatted', nil);
  FPlan.AddStep('Add an AI companion', 'Users type a request in the filter row or press Ctrl+K; changes wait as a '
    + 'proposal until they accept them.', 'TTMSFNCAICompanion on DataGrid1', nil);
  IdePlan.Plan := FPlan;
end;

// 100,000 rows

procedure TShowcaseForm.FillRows;
const
  Statuses: array[0..3] of string = ('Open', 'Packing', 'Shipped', 'Late');
var
  sw: TStopwatch;
  I, n: Integer;
  d: TShowcaseData;
  names, regions: TArray<string>;
begin
  d := ShowcaseData;
  d.GetCustomers(names, regions);
  RandSeed := 2026;
  n := Length(names);
  sw := TStopwatch.StartNew;
  BigGrid.BeginUpdate;
  try
    BigGrid.RowCount := BigRowCount + 1;
    for I := 1 to BigRowCount do
    begin
      BigGrid.Ints[0, I] := 100000 + I;
      BigGrid.Strings[1, I] := names[I mod n];
      BigGrid.Strings[2, I] := regions[I mod n];
      BigGrid.Floats[3, I] := IncDay(d.AsOf, -Random(730));
      BigGrid.Floats[4, I] := 120 + Random(980000) / 100;
      BigGrid.Strings[5, I] := Statuses[Random(Length(Statuses))];
      BigGrid.Ints[6, I] := 10 * Random(11);
    end;
  finally
    BigGrid.EndUpdate;
  end;
  sw.Stop;
  FRowsFilled := True;
  RowsInfo.Text := Format('%s rows filled in %d ms', [FormatFloat('#,##0', BigRowCount), sw.ElapsedMilliseconds]);
end;

procedure TShowcaseForm.RefillButtonClick(Sender: TObject);
begin
  FillRows;
end;

// settings

procedure TShowcaseForm.DensitySegmentedChange(Sender: TObject);
begin
  if DensitySegmented.ItemIndex >= 0 then
    ThemeManager.Density := TTMSFNCThemeDensity(DensitySegmented.ItemIndex);
end;

procedure TShowcaseForm.PreferenceSwitchChange(Sender: TObject);
const
  Overrides: array[Boolean] of TTMSFNCSystemPreferenceOverride = (spoSystem, spoOn);
begin
  TTMSFNCSystemPreferences.SetOverride(sprReduceTransparency, Overrides[IsOn(ReduceTransparencySwitch)]);
  TTMSFNCSystemPreferences.SetOverride(sprReduceMotion, Overrides[IsOn(ReduceMotionSwitch)]);
end;

procedure TShowcaseForm.CompanionSwitchChange(Sender: TObject);
const
  Modes: array[Boolean] of TTMSFNCAICompanionApplyMode = (acamApply, acamPropose);
begin
  AICompanion.Enabled := IsOn(CompanionOnSwitch);
  AICompanion.ApplyMode := Modes[IsOn(ProposalSwitch)];
end;

end.
