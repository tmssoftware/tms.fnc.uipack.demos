unit UDemo;

{ TMS FNC UI Pack - AI Companion

  One kind of component, TTMSFNCAICompanion, puts AI on three different controls: a Kanban board of a sprint
  (BoardCompanion), a planner of deliveries (PlannerCompanion) and a tree view of a product catalogue
  (TreeCompanion), all on one TTMSFNCAIService. Users ask in the control itself (Surfaces: the Ctrl+K command box,
  the control's own text, a prompt button). A request becomes steps on the control's data: cards change column and
  get marked, a planner item is added, a node is added under its parent. With ApplyMode acamPropose nothing changes
  until the user accepts; Preview shows the result while the button is down, Undo takes an applied request back.
  The settings decide where users ask and what the companions may change (AllowData, AllowTheme). The demo model
  (UShowcaseModel) answers the three examples and sends nothing. Cards and orders come from the FNC Showcase data (UShowcaseData). FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.DateUtils, Winapi.Windows, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCKanbanBoard, VCL.TMSFNCTreeView,
  VCL.TMSFNCTreeViewData, VCL.TMSFNCPlanner, VCL.TMSFNCPlannerData, VCL.TMSFNCAIService,
  VCL.TMSFNCAICompanion,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.DateUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCKanbanBoard, FMX.TMSFNCTreeView,
  FMX.TMSFNCTreeViewData, FMX.TMSFNCPlanner, FMX.TMSFNCPlannerData, FMX.TMSFNCAIService,
  FMX.TMSFNCAICompanion,
  {$ENDIF}
  TMS.TMSFNCCapabilityTypes, UShowcaseData, UShowcaseModel, UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TryCaption: TTMSFNCHTMLText;
    BoardExample: TTMSFNCButton;
    PlanExample: TTMSFNCButton;
    TreeExample: TTMSFNCButton;
    SurfacesCaption: TTMSFNCHTMLText;
    CommandCheck: TTMSFNCCheckBox;
    TextCheck: TTMSFNCCheckBox;
    PromptCheck: TTMSFNCCheckBox;
    AllowCaption: TTMSFNCHTMLText;
    DataCheck: TTMSFNCCheckBox;
    ThemeCheck: TTMSFNCCheckBox;
    ApplyCaption: TTMSFNCHTMLText;
    ProposeRadio: TTMSFNCRadioButton;
    ApplyRadio: TTMSFNCRadioButton;
    ProposalBar: TTMSFNCPanel;
    UndoButton: TTMSFNCButton;
    SkipButton: TTMSFNCButton;
    AcceptButton: TTMSFNCButton;
    PreviewButton: TTMSFNCButton;
    StatusLabel: TTMSFNCHTMLText;
    SprintBoard: TTMSFNCKanbanBoard;
    LowerPanel: TTMSFNCPanel;
    CatalogueTree: TTMSFNCTreeView;
    DeliveryPlanner: TTMSFNCPlanner;
    AIService: TTMSFNCAIService;
    BoardCompanion: TTMSFNCAICompanion;
    PlannerCompanion: TTMSFNCAICompanion;
    TreeCompanion: TTMSFNCAICompanion;
    procedure FormCreate(Sender: TObject);
    procedure ExampleClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PreviewClick(Sender: TObject);
    procedure AcceptClick(Sender: TObject);
    procedure SkipClick(Sender: TObject);
    procedure UndoClick(Sender: TObject);
    procedure CompanionStatusChanged(Sender: TObject);
  private
    FActive: TTMSFNCAICompanion;
    FPreviewing: Boolean;
    function Companions: TArray<TTMSFNCAICompanion>;
    procedure FillBoard;
    procedure FillPlanner;
    function Px(AValue: Integer): Integer;
    procedure FillTree;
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

const
  ColumnNames: array[0..4] of string = ('Backlog', 'To do', 'In progress', 'Review', 'Done');
  Catalogue: array[0..2] of string = ('Audio', 'Video', 'Lighting');
  Products: array[0..2] of string = ('Headphones,Speakers,Microphones', 'Cameras,Monitors,Tripods',
    'LED panels,Spotlights');
  PlannedOrders = 8;
  // the time line in half hours: 8:00 to 18:00
  PlannerFirstUnit = 16;
  PlannerLastUnit = 35;
  // the height of half an hour: room for the time line labels
  PlannerUnitSize = 32;
  AnswerBoard = 'board';
  AnswerPlan = 'plan';
  AnswerTree = 'tree';
  AnswerOther = 'other';

procedure TForm1.FormCreate(Sender: TObject);
var
  model: TShowcaseModel;
  d: TShowcaseData;
begin
  d := ShowcaseData;
  FillBoard;
  FillPlanner;
  FillTree;
  model := TShowcaseModel.Create(d.ModelAnswer(AnswerOther),
    function: string
    begin
      if Assigned(FActive) then
        Result := FActive.LastRequest
      else
        Result := '';
    end);
  model.Add(BoardExample.Text, d.ModelAnswer(AnswerBoard));
  model.Add(PlanExample.Text, d.ModelAnswer(AnswerPlan));
  model.Add(TreeExample.Text, d.ModelAnswer(AnswerTree));
  UseDemoModel(AIService, model);
  { the board's companion changes cards: the cards are in the collection Columns }
  BoardCompanion.AllowProperties.Text := 'Columns';
end;

function TForm1.Companions: TArray<TTMSFNCAICompanion>;
begin
  Result := [BoardCompanion, PlannerCompanion, TreeCompanion];
end;

procedure TForm1.FillBoard;
var
  I: Integer;
  card: TShowcaseCard;
  item: TTMSFNCKanbanBoardItem;
begin
  SprintBoard.BeginUpdate;
  try
    SprintBoard.Columns.Clear;
    for I := Low(ColumnNames) to High(ColumnNames) do
      SprintBoard.Columns.Add.HeaderText := ColumnNames[I];
    for card in ShowcaseData.Cards do
    begin
      item := SprintBoard.Columns[card.Column].AddItem;
      item.Title := card.Title;
      item.Text := card.Notes;
    end;
  finally
    SprintBoard.EndUpdate;
  end;
end;

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.Px(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.FillPlanner;
var
  I: Integer;
  monday, start: TDateTime;
  item: TTMSFNCPlannerItem;
  orders: TShowcaseData;
begin
  orders := ShowcaseData;
  monday := StartOfTheWeek(IncDay(orders.AsOf, 2));
  DeliveryPlanner.BeginUpdate;
  try
    DeliveryPlanner.Mode := pmMultiDay;
    DeliveryPlanner.ModeSettings.StartTime := monday;
    DeliveryPlanner.Positions.Count := 5;
    DeliveryPlanner.TimeLine.DisplayStart := PlannerFirstUnit;
    DeliveryPlanner.TimeLine.DisplayEnd := PlannerLastUnit;
    DeliveryPlanner.TimeLine.DisplayUnitSize := Px(PlannerUnitSize);
    DeliveryPlanner.Items.Clear;
    orders.OrderList.First;
    for I := 0 to PlannedOrders - 1 do
    begin
      start := monday + I div 2 + EncodeTime(9 + 4 * (I mod 2), 0, 0, 0);
      item := DeliveryPlanner.AddItem(start, IncHour(start, 2));
      item.Title := orders.OrderListId.AsString;
      item.Text := orders.OrderListCustomer.AsString;
      orders.OrderList.Next;
    end;
    orders.OrderList.First;
  finally
    DeliveryPlanner.EndUpdate;
  end;
  PlannerCompanion.Today := orders.AsOf;
end;

procedure TForm1.FillTree;
var
  I: Integer;
  group: TTMSFNCTreeViewNode;
  product: string;
begin
  CatalogueTree.BeginUpdate;
  try
    CatalogueTree.Columns.Clear;
    CatalogueTree.Columns.Add.Text := 'Product';
    CatalogueTree.Nodes.Clear;
    for I := Low(Catalogue) to High(Catalogue) do
    begin
      group := CatalogueTree.AddNode;
      group.Text[0] := Catalogue[I];
      for product in Products[I].Split([',']) do
        CatalogueTree.AddNode(group).Text[0] := product;
      group.Expanded := True;
    end;
  finally
    CatalogueTree.EndUpdate;
  end;
end;

procedure TForm1.ExampleClick(Sender: TObject);
begin
  if Sender = BoardExample then
    FActive := BoardCompanion
  else if Sender = PlanExample then
    FActive := PlannerCompanion
  else
    FActive := TreeCompanion;
  FActive.Execute((Sender as TTMSFNCButton).Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  companion: TTMSFNCAICompanion;
  surfaces: TTMSFNCAICompanionSurfaces;
begin
  if csLoading in ComponentState then
    Exit;
  surfaces := [];
  if CommandCheck.Checked then
    Include(surfaces, asfCommandBox);
  if TextCheck.Checked then
    Include(surfaces, asfControlText);
  if PromptCheck.Checked then
    Include(surfaces, asfPromptButton);
  for companion in Companions do
  begin
    companion.Surfaces := surfaces;
    if DataCheck.Checked then
      companion.AllowData := TMSFNCDataAllParts
    else
      companion.AllowData := [];
    companion.AllowTheme := ThemeCheck.Checked;
    if ProposeRadio.Checked then
      companion.ApplyMode := acamPropose
    else
      companion.ApplyMode := acamApply;
  end;
end;

procedure TForm1.PreviewClick(Sender: TObject);
begin
  if not Assigned(FActive) then
    Exit;
  FPreviewing := not FPreviewing;
  if FPreviewing then
    FActive.BeginPreview
  else
    FActive.EndPreview;
  ShowState;
end;

procedure TForm1.AcceptClick(Sender: TObject);
begin
  if FPreviewing then
    PreviewClick(PreviewButton);
  FActive.AcceptProposal;
end;

procedure TForm1.SkipClick(Sender: TObject);
begin
  if FPreviewing then
    PreviewClick(PreviewButton);
  FActive.SkipProposal;
end;

procedure TForm1.UndoClick(Sender: TObject);
begin
  FActive.Undo;
end;

procedure TForm1.ShowState;
var
  proposed: Boolean;
begin
  proposed := Assigned(FActive) and (FActive.Status = acsProposed);
  PreviewButton.Enabled := proposed;
  AcceptButton.Enabled := proposed;
  SkipButton.Enabled := proposed;
  UndoButton.Enabled := Assigned(FActive) and FActive.CanUndo;
  if FPreviewing then
    PreviewButton.Text := 'End preview'
  else
    PreviewButton.Text := 'Preview';
end;

procedure TForm1.CompanionStatusChanged(Sender: TObject);
begin
  FActive := Sender as TTMSFNCAICompanion;
  if FActive.StatusText <> '' then
  begin
    StatusLabel.Text := TTMSFNCUtils.EscapeHTML(FActive.StatusText);
    ShowLastAction(FActive.Name + ': ' + FActive.StatusText);
  end;
  ShowState;
end;

end.
