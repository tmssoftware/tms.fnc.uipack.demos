unit UDemo;

{ TMS FNC UI Pack - AI Data Desk

  AI and data together: one request ("Plan the follow-up of the late orders") becomes a plan (TTMSFNCAIPlan) of
  steps on three controls: a filter on the orders grid, follow-up cards on the Kanban board, calls in the planner.
  TTMSFNCAIPlanView (DeskPlan) shows every step with its reason before anything changes; the user accepts a step,
  skips it or accepts all, and Undo takes a step or the whole plan back. The operations of the steps are the ones the
  AI companion uses (TTMSFNCAICapabilityOperations): each is checked against its control before it runs. A step
  names its control; the registry finds it on this form (FindComponent). The plan comes from the demo model: the
  scripted answer "desk" of the FNC Showcase data (UShowcaseData), so nothing leaves this computer and no key is
  needed. FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.DateUtils, Winapi.Windows, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCEdit, VCL.TMSFNCDataGrid, VCL.TMSFNCKanbanBoard, VCL.TMSFNCPlanner,
  VCL.TMSFNCPlannerData, VCL.TMSFNCAIPlanView, VCL.TMSFNCAIControlOperations,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.DateUtils, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCEdit, FMX.TMSFNCDataGrid, FMX.TMSFNCKanbanBoard, FMX.TMSFNCPlanner,
  FMX.TMSFNCPlannerData, FMX.TMSFNCAIPlanView, FMX.TMSFNCAIControlOperations,
  {$ENDIF}
  TMS.TMSFNCAIBase, UShowcaseData, UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    RequestCaption: TTMSFNCHTMLText;
    RequestNote: TTMSFNCHTMLText;
    ViewCaption: TTMSFNCHTMLText;
    DetailsCheck: TTMSFNCCheckBox;
    HeaderCheck: TTMSFNCCheckBox;
    ReadOnlyCheck: TTMSFNCCheckBox;
    ModelCaption: TTMSFNCHTMLText;
    ModelText: TTMSFNCHTMLText;
    AskBar: TTMSFNCPanel;
    UndoAllButton: TTMSFNCButton;
    AcceptAllButton: TTMSFNCButton;
    PlanButton: TTMSFNCButton;
    AskEdit: TTMSFNCEdit;
    DeskPlan: TTMSFNCAIPlanView;
    WorkPanel: TTMSFNCPanel;
    OrdersGrid: TTMSFNCDataGrid;
    FollowUpBoard: TTMSFNCKanbanBoard;
    CallPlanner: TTMSFNCPlanner;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PlanClick(Sender: TObject);
    procedure AcceptAllClick(Sender: TObject);
    procedure UndoAllClick(Sender: TObject);
    procedure StepChanged(Sender: TObject; AStep: TTMSFNCAIPlanStep);
  private
    FRegistry: TTMSFNCAIOperationRegistry;
    FPlan: TTMSFNCAIPlan;
    procedure ShowState;
    function Px(AValue: Integer): Integer;
  public
    destructor Destroy; override;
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
  BoardColumns: array[0..2] of string = ('To call', 'Called', 'Solved');
  AnswerDesk = 'desk';
  EmptyPlanText = 'Press Plan: the steps show here before anything changes.';
  PlannerDays = 5;
  // the time line in half hours: 8:00 to 18:00
  PlannerFirstUnit = 16;
  PlannerLastUnit = 35;
  // the height of half an hour: room for the time line labels
  PlannerUnitSize = 32;

procedure TForm1.FormCreate(Sender: TObject);
var
  column: string;
begin
  FRegistry := TTMSFNCAIOperationRegistry.Create;
  TTMSFNCAICapabilityOperations.RegisterOperations(FRegistry,
    function(const ATarget: string): TComponent
    begin
      Result := FindComponent(ATarget);
    end);
  FPlan := TTMSFNCAIPlan.Create;
  DeskPlan.EmptyText := EmptyPlanText;
  FollowUpBoard.Columns.Clear;
  for column in BoardColumns do
    FollowUpBoard.Columns.Add.HeaderText := column;
  CallPlanner.BeginUpdate;
  try
    CallPlanner.Mode := pmMultiDay;
    CallPlanner.ModeSettings.StartTime := StartOfTheWeek(IncDay(ShowcaseData.AsOf, 2));
    CallPlanner.Positions.Count := PlannerDays;
    CallPlanner.TimeLine.DisplayStart := PlannerFirstUnit;
    CallPlanner.TimeLine.DisplayEnd := PlannerLastUnit;
    CallPlanner.TimeLine.DisplayUnitSize := Px(PlannerUnitSize);
  finally
    CallPlanner.EndUpdate;
  end;
end;

destructor TForm1.Destroy;
begin
  // the plan view lets go of the plan before the plan goes; a form that failed to load has no plan view
  if Assigned(DeskPlan) then
    DeskPlan.Plan := nil;
  FPlan.Free;
  FRegistry.Free;
  inherited;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  if DetailsCheck.Checked then
    DeskPlan.Actions := DeskPlan.Actions + [apvaDetails]
  else
    DeskPlan.Actions := DeskPlan.Actions - [apvaDetails];
  DeskPlan.ShowHeader := HeaderCheck.Checked;
  DeskPlan.ReadOnly := ReadOnlyCheck.Checked;
end;

procedure TForm1.PlanClick(Sender: TObject);
var
  error: string;
begin
  UndoAllClick(UndoAllButton);
  DeskPlan.Plan := nil;
  if FPlan.TryParse(ShowcaseData.ModelAnswer(AnswerDesk), FRegistry, error) then
  begin
    FPlan.Title := AskEdit.Text;
    DeskPlan.Plan := FPlan;
    ShowLastAction(Format('Plan: %d steps, nothing changed yet', [FPlan.Count]));
  end
  else
    ShowLastAction('No plan: ' + error);
  ShowState;
end;

procedure TForm1.AcceptAllClick(Sender: TObject);
begin
  ShowLastAction(Format('Accept all: %d steps applied', [DeskPlan.AcceptAll]));
  ShowState;
end;

procedure TForm1.UndoAllClick(Sender: TObject);
var
  I: Integer;
begin
  if DeskPlan.Plan = nil then
    Exit;
  for I := FPlan.Count - 1 downto 0 do
    if FPlan[I].Status = apsApplied then
      DeskPlan.PerformAction(FPlan[I], apvaUndo);
  ShowState;
end;

procedure TForm1.StepChanged(Sender: TObject; AStep: TTMSFNCAIPlanStep);
begin
  ShowLastAction(AStep.Title + ': ' + TMSFNCAIPlanStepStatusToString(AStep.Status));
  ShowState;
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

procedure TForm1.ShowState;
var
  I: Integer;
  open, applied: Boolean;
begin
  open := False;
  applied := False;
  if DeskPlan.Plan <> nil then
    for I := 0 to FPlan.Count - 1 do
    begin
      open := open or (FPlan[I].Status = apsProposed);
      applied := applied or (FPlan[I].Status = apsApplied);
    end;
  AcceptAllButton.Enabled := open and not DeskPlan.ReadOnly;
  UndoAllButton.Enabled := applied;
end;

end.
