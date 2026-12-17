unit UDemo;

{ TMS FNC UI Pack - Project Board

  One tasks dataset shown as a Kanban board, a planner and a timeline, each bound through DataSource with
  write-back: dragging a card to another column or lane, moving or sizing a planner item or a timeline section
  writes the record, and the other views and the task grid follow. The board columns come from a status table
  (order and work-in-progress limit), the swimlanes and the planner resources from the owners table, and the
  selected task drives the checklist grid. A data navigator and a grid work on the same records. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataTools, VCL.TMSFNCPlannerData, VCL.TMSFNCDataGridCore,
  VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCPanel, VCL.TMSFNCDataGrid, VCL.TMSFNCDataNavigator, VCL.TMSFNCKanbanBoard, VCL.TMSFNCPlanner, VCL.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataTools, FMX.TMSFNCPlannerData, FMX.TMSFNCDataGridCore,
  FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCPanel, FMX.TMSFNCDataGrid, FMX.TMSFNCDataNavigator, FMX.TMSFNCKanbanBoard, FMX.TMSFNCPlanner, FMX.TMSFNCTimeline,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataTools, WEBLib.TMSFNCPlannerData,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCPanel, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataNavigator, WEBLib.TMSFNCKanbanBoard, WEBLib.TMSFNCPlanner, WEBLib.TMSFNCTimeline,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TDemoView = (dvBoard, dvPlanner, dvTimeline);

  TForm1 = class(TDemoFrameForm)
    ViewCaption: TTMSFNCHTMLText;
    BoardRadio: TTMSFNCRadioButton;
    PlannerRadio: TTMSFNCRadioButton;
    TimelineRadio: TTMSFNCRadioButton;
    BoardCaption: TTMSFNCHTMLText;
    ColumnsCheck: TTMSFNCCheckBox;
    LanesCheck: TTMSFNCCheckBox;
    BoardText: TTMSFNCHTMLText;
    DayCaption: TTMSFNCHTMLText;
    DayText: TTMSFNCHTMLText;
    PreviousButton: TTMSFNCButton;
    NextButton: TTMSFNCButton;
    RecordsCaption: TTMSFNCHTMLText;
    GridCheck: TTMSFNCCheckBox;
    BottomPanel: TTMSFNCPanel;
    SidePanel: TTMSFNCPanel;
    ChecklistCaption: TTMSFNCHTMLText;
    ChecklistGrid: TTMSFNCDataGrid;
    GridPanel: TTMSFNCPanel;
    TaskNavigator: TTMSFNCDataNavigator;
    TaskGrid: TTMSFNCDataGrid;
    Board: TTMSFNCKanbanBoard;
    Planner: TTMSFNCPlanner;
    Timeline: TTMSFNCTimeline;
    procedure FormCreate(Sender: TObject);
    procedure ViewChange(Sender: TObject);
    procedure BoardSettingChange(Sender: TObject);
    procedure GridCheckChange(Sender: TObject);
    procedure PreviousDayClick(Sender: TObject);
    procedure NextDayClick(Sender: TObject);
    procedure DataPostError(Sender: TObject; AItem: TObject; AError: Exception; var AMessage: string;
      var AAction: TTMSFNCDataPostErrorAction);
  private
    FStatuses: TDemoDataSet;
    FOwners: TDemoDataSet;
    FTasks: TDemoDataSet;
    FChecklist: TDemoDataSet;
    FStatusesSource: TDataSource;
    FOwnersSource: TDataSource;
    FTasksSource: TDataSource;
    FChecklistSource: TDataSource;
    FDay: TDateTime;
    FMonday: TDateTime;
    FPeople: TArray<string>;
    procedure CreateData;
    procedure BindViews;
    procedure ShowView(AView: TDemoView);
    procedure ShowDay;
    procedure TaskPosted(DataSet: TDataSet);
    procedure NewTask(DataSet: TDataSet);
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
  StatusCodes: array[0..4] of string = ('new', 'planned', 'doing', 'risk', 'done');
  StatusNames: array[0..4] of string = ('Not started', 'Planned', 'In progress', 'At risk', 'Done');
  StatusLimits: array[0..4] of Integer = (0, 0, 3, 2, 0);
  ChecklistItems: array[0..3] of string = ('Write the brief', 'Review with the team', 'Update the documentation', 'Inform the customer');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FMonday := Trunc(Date) - (DayOfWeek(Date) + 5) mod 7;
  FDay := FMonday;
  CreateData;
  BindViews;
  BoardSettingChange(nil);
  ShowView(dvBoard);
  ShowDay;
end;

procedure TForm1.CreateData;
var
  project: TArray<TTMSFNCSampleProjectTask>;
  todo: TArray<TTMSFNCSampleTask>;
  I, c, status, owner, count: Integer;
  start: TDateTime;

  procedure AddTask(const ATitle, ANotes: string; AStatus, AOwner, AIndex: Integer);
  begin
    FTasks.Append;
    FTasks.FieldByName('ID').AsInteger := AIndex + 1;
    FTasks.FieldByName('Title').AsString := ATitle;
    FTasks.FieldByName('Notes').AsString := ANotes;
    FTasks.FieldByName('Status').AsString := StatusCodes[AStatus];
    FTasks.FieldByName('OwnerID').AsInteger := AOwner + 1;
    start := FMonday + AIndex mod 5 + (9 + 2.5 * (AIndex mod 3)) / 24;
    FTasks.FieldByName('StartTime').AsDateTime := start;
    FTasks.FieldByName('EndTime').AsDateTime := start + (1.5 + AIndex mod 2) / 24;
    FTasks.FieldByName('Position').AsInteger := AIndex;
    FTasks.Post;
  end;

begin
  { the status table: the board columns, in order, with a work-in-progress limit }
  FStatuses := NewDemoDataSet(Self);
  FStatuses.FieldDefs.Add('Code', ftString, 10);
  FStatuses.FieldDefs.Add('Name', ftString, 30);
  FStatuses.FieldDefs.Add('SortOrder', ftInteger);
  FStatuses.FieldDefs.Add('WIPLimit', ftInteger);
  OpenDemoDataSet(FStatuses);
  for I := 0 to High(StatusCodes) do
  begin
    FStatuses.Append;
    FStatuses.FieldByName('Code').AsString := StatusCodes[I];
    FStatuses.FieldByName('Name').AsString := StatusNames[I];
    FStatuses.FieldByName('SortOrder').AsInteger := I;
    FStatuses.FieldByName('WIPLimit').AsInteger := StatusLimits[I];
    FStatuses.Post;
  end;
  FStatuses.First;
  FStatusesSource := NewDemoSource(Self, FStatuses);

  { the owners: the swimlanes of the board and the resources of the planner }
  FPeople := TTMSFNCSampleData.People;
  FOwners := NewDemoDataSet(Self);
  FOwners.FieldDefs.Add('OwnerID', ftInteger);
  FOwners.FieldDefs.Add('Name', ftString, 40);
  FOwners.FieldDefs.Add('SortOrder', ftInteger);
  OpenDemoDataSet(FOwners);
  for I := 0 to High(FPeople) do
  begin
    FOwners.Append;
    FOwners.FieldByName('OwnerID').AsInteger := I + 1;
    FOwners.FieldByName('Name').AsString := FPeople[I];
    FOwners.FieldByName('SortOrder').AsInteger := I;
    FOwners.Post;
  end;
  FOwners.First;
  FOwnersSource := NewDemoSource(Self, FOwners);

  { the tasks, shared by every view }
  FTasks := NewDemoDataSet(Self);
  FTasks.FieldDefs.Add('ID', ftInteger);
  FTasks.FieldDefs.Add('Title', ftString, 60);
  FTasks.FieldDefs.Add('Notes', ftString, 200);
  FTasks.FieldDefs.Add('Status', ftString, 10);
  FTasks.FieldDefs.Add('OwnerID', ftInteger);
  FTasks.FieldDefs.Add('StartTime', ftDateTime);
  FTasks.FieldDefs.Add('EndTime', ftDateTime);
  FTasks.FieldDefs.Add('Position', ftInteger);
  OpenDemoDataSet(FTasks);
  project := TTMSFNCSampleData.ProjectTasks;
  count := 0;
  for I := 0 to High(project) do
  begin
    status := 0;
    while (status < High(StatusNames)) and (StatusNames[status] <> project[I].Status) do
      Inc(status);
    owner := 0;
    while (owner < High(FPeople)) and (FPeople[owner] <> project[I].Owner) do
      Inc(owner);
    AddTask(project[I].Task, project[I].Project + ', ' + IntToStr(project[I].Progress) + '% done', status, owner, count);
    Inc(count);
  end;
  todo := TTMSFNCSampleData.Tasks;
  for I := 0 to High(todo) do
  begin
    if todo[I].Badge = 'Done' then
      status := 4
    else if todo[I].Badge = 'Overdue' then
      status := 3
    else
      status := 1 + I mod 2;
    AddTask(todo[I].Text, 'To do', status, (I + 2) mod Length(FPeople), count);
    Inc(count);
  end;
  FTasks.First;
  FTasks.FieldByName('ID').Visible := False;
  FTasks.FieldByName('Notes').Visible := False;
  FTasks.FieldByName('Position').Visible := False;
  FTasks.FieldByName('OwnerID').DisplayLabel := 'Owner';
  FTasks.FieldByName('StartTime').DisplayLabel := 'Start';
  FTasks.FieldByName('EndTime').DisplayLabel := 'End';
  FTasks.AfterPost := {$IFDEF WEBLIB}@{$ENDIF}TaskPosted;
  FTasks.OnNewRecord := {$IFDEF WEBLIB}@{$ENDIF}NewTask;
  FTasksSource := NewDemoSource(Self, FTasks);

  { the checklist of a task, shown for the selected card, item or section }
  FChecklist := NewDemoDataSet(Self);
  FChecklist.FieldDefs.Add('ItemID', ftInteger);
  FChecklist.FieldDefs.Add('TaskID', ftInteger);
  FChecklist.FieldDefs.Add('Item', ftString, 60);
  FChecklist.FieldDefs.Add('Done', ftBoolean);
  OpenDemoDataSet(FChecklist);
  for I := 0 to count - 1 do
    for c := 0 to 1 + I mod 3 do
    begin
      FChecklist.Append;
      FChecklist.FieldByName('ItemID').AsInteger := I * 10 + c;
      FChecklist.FieldByName('TaskID').AsInteger := I + 1;
      FChecklist.FieldByName('Item').AsString := ChecklistItems[c mod Length(ChecklistItems)];
      FChecklist.FieldByName('Done').AsBoolean := c < I mod 3;
      FChecklist.Post;
    end;
  FChecklist.First;
  FChecklist.FieldByName('ItemID').Visible := False;
  FChecklist.FieldByName('TaskID').Visible := False;
  FChecklistSource := NewDemoSource(Self, FChecklist);
end;

procedure TForm1.BindViews;
begin
  TaskNavigator.DataSource := FTasksSource;
  TaskGrid.DataSource := FTasksSource;
  Board.MasterDetail.DataSource := FChecklistSource;
  Board.MasterDetail.Enabled := True;
  Planner.DataOptions.ResourceSource := FOwnersSource;
  Planner.MasterDetail.DataSource := FChecklistSource;
  Planner.MasterDetail.Enabled := True;
  Timeline.MasterDetail.DataSource := FChecklistSource;
  Timeline.MasterDetail.Enabled := True;
  Board.DataSource := FTasksSource;
  Planner.DataSource := FTasksSource;
  Timeline.DataSource := FTasksSource;
end;

procedure TForm1.ShowView(AView: TDemoView);
begin
  Board.Visible := AView = dvBoard;
  Planner.Visible := AView = dvPlanner;
  Timeline.Visible := AView = dvTimeline;
end;

procedure TForm1.ShowDay;
begin
  Planner.ModeSettings.StartTime := FDay;
  Planner.ModeSettings.EndTime := FDay;
  { the working hours of the day of the planner: a week in one strip put every task in a few pixels }
  Timeline.Range.MinimumDate := FDay + 8 / 24;
  Timeline.Range.MaximumDate := FDay + 18 / 24;
  DayText.Text := FormatDateTime('dddd d mmmm', FDay);
end;

procedure TForm1.ViewChange(Sender: TObject);
begin
  if not Assigned(FTasksSource) then
    Exit;
  if BoardRadio.Checked then
    ShowView(dvBoard)
  else if PlannerRadio.Checked then
    ShowView(dvPlanner)
  else
    ShowView(dvTimeline);
end;

procedure TForm1.BoardSettingChange(Sender: TObject);
begin
  if not Assigned(FTasksSource) then
    Exit;
  Board.BeginUpdate;
  if ColumnsCheck.Checked then
    Board.DataOptions.ColumnSource := FStatusesSource
  else
    Board.DataOptions.ColumnSource := nil;
  if LanesCheck.Checked then
  begin
    Board.DataOptions.LaneField := 'OwnerID';
    Board.DataOptions.LaneSource := FOwnersSource;
  end
  else
  begin
    Board.DataOptions.LaneField := '';
    Board.DataOptions.LaneSource := nil;
  end;
  Board.EndUpdate;
end;

procedure TForm1.GridCheckChange(Sender: TObject);
begin
  GridPanel.Visible := GridCheck.Checked;
end;

procedure TForm1.PreviousDayClick(Sender: TObject);
begin
  FDay := FDay - 1;
  ShowDay;
  ShowLastAction('Day ' + DayText.Text);
end;

procedure TForm1.NextDayClick(Sender: TObject);
begin
  FDay := FDay + 1;
  ShowDay;
  ShowLastAction('Day ' + DayText.Text);
end;

procedure TForm1.TaskPosted(DataSet: TDataSet);
var
  owner: string;
  id: Integer;
begin
  { every write-back of a view ends in a post of the tasks dataset }
  id := DataSet.FieldByName('OwnerID').AsInteger;
  if (id >= 1) and (id <= Length(FPeople)) then
    owner := FPeople[id - 1]
  else
    owner := 'nobody';
  ShowLastAction('Written: ' + DataSet.FieldByName('Title').AsString + ', ' + DataSet.FieldByName('Status').AsString +
    ', ' + owner);
end;

procedure TForm1.NewTask(DataSet: TDataSet);
begin
  DataSet.FieldByName('ID').AsInteger := FTasks.RecordCount + 1;
  DataSet.FieldByName('Title').AsString := 'New task';
  DataSet.FieldByName('Status').AsString := StatusCodes[0];
  DataSet.FieldByName('OwnerID').AsInteger := 1;
  DataSet.FieldByName('StartTime').AsDateTime := FDay + 9 / 24;
  DataSet.FieldByName('EndTime').AsDateTime := FDay + 10 / 24;
  DataSet.FieldByName('Position').AsInteger := FTasks.RecordCount;
end;

procedure TForm1.DataPostError(Sender: TObject; AItem: TObject; AError: Exception; var AMessage: string;
  var AAction: TTMSFNCDataPostErrorAction);
begin
  ShowLastAction('Not written: ' + AMessage);
  AAction := dpeCancel;
end;

end.
