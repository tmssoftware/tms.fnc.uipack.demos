unit UDemo;

{ TMS FNC UI Pack - DataGrid Database Editing

  Edit a dataset in the data grid: a new row line at the bottom, Enter on the last row appends, the Insert key inserts a
  record, rows can be dragged into another order (written to the Position field), Ctrl+Z undoes ten steps, Escape
  cancels the row and a delete asks for a confirmation. The grid takes its columns from the fields of the dataset and
  writes every edit back through its DataSource; every option has a switch on the left. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataTools,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCButton, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataTools,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCButton, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataTools,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    NewCaption: TTMSFNCHTMLText;
    NewRowCheck: TTMSFNCCheckBox;
    AppendCheck: TTMSFNCCheckBox;
    InsertCheck: TTMSFNCCheckBox;
    OrderCaption: TTMSFNCHTMLText;
    DragCheck: TTMSFNCCheckBox;
    MoveHintCheck: TTMSFNCCheckBox;
    SortButton: TTMSFNCButton;
    EditingCaption: TTMSFNCHTMLText;
    UndoCheck: TTMSFNCCheckBox;
    EscapeCheck: TTMSFNCCheckBox;
    DeleteCheck: TTMSFNCCheckBox;
    ConfirmCheck: TTMSFNCCheckBox;
    IndicatorCheck: TTMSFNCCheckBox;
    DatasetCaption: TTMSFNCHTMLText;
    DatasetText: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure SortByOrderClick(Sender: TObject);
  private
    FTasks: TDemoDataSet;
    FSource: TDataSource;
    procedure CreateData;
    procedure ApplySettings;
    procedure DataChange(Sender: TObject; Field: TField);
    procedure NewRecord(DataSet: TDataSet);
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
  CreateData;
  Grid.DataSource := FSource;
  ApplySettings;
  DataChange(nil, nil);
end;

procedure TForm1.CreateData;
var
  tasks: TArray<TTMSFNCSampleProjectTask>;
  I: Integer;
begin
  { the sample project tasks; Position carries the order the user drags the rows into }
  FTasks := NewDemoDataSet(Self);
  FTasks.FieldDefs.Add('Position', ftInteger);
  FTasks.FieldDefs.Add('Project', ftString, 30);
  FTasks.FieldDefs.Add('Task', ftString, 60);
  FTasks.FieldDefs.Add('Owner', ftString, 30);
  FTasks.FieldDefs.Add('Status', ftString, 20);
  FTasks.FieldDefs.Add('Progress', ftInteger);
  OpenDemoDataSet(FTasks);
  tasks := TTMSFNCSampleData.ProjectTasks;
  for I := 0 to High(tasks) do
  begin
    FTasks.Append;
    FTasks.FieldByName('Position').AsInteger := I + 1;
    FTasks.FieldByName('Project').AsString := tasks[I].Project;
    FTasks.FieldByName('Task').AsString := tasks[I].Task;
    FTasks.FieldByName('Owner').AsString := tasks[I].Owner;
    FTasks.FieldByName('Status').AsString := tasks[I].Status;
    FTasks.FieldByName('Progress').AsInteger := tasks[I].Progress;
    FTasks.Post;
  end;
  FTasks.First;
  FTasks.OnNewRecord := {$IFDEF WEBLIB}@{$ENDIF}NewRecord;
  { column widths in characters, as TField.DisplayWidth, so no text is cut }
  FTasks.FieldByName('Project').DisplayWidth := 28;
  FTasks.FieldByName('Task').DisplayWidth := 24;
  FTasks.FieldByName('Owner').DisplayWidth := 18;
  FTasks.FieldByName('Status').DisplayWidth := 13;
  FSource := NewDemoSource(Self, FTasks);
  FSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}DataChange;
end;

procedure TForm1.ApplySettings;
begin
  Grid.BeginUpdate;
  Grid.DataOptions.NewRowLine := NewRowCheck.Checked;
  Grid.DataOptions.AppendOnLastRow := AppendCheck.Checked;
  Grid.DataOptions.AllowInsert := InsertCheck.Checked;
  Grid.DataOptions.RowDragging := DragCheck.Checked;
  Grid.DataOptions.ShowMoveHint := MoveHintCheck.Checked;
  Grid.DataOptions.AllowUndo := UndoCheck.Checked;
  Grid.DataOptions.CancelOnEscape := EscapeCheck.Checked;
  Grid.DataOptions.AllowDelete := DeleteCheck.Checked;
  Grid.DataOptions.ConfirmDelete := ConfirmCheck.Checked;
  Grid.DataOptions.ShowIndicator := IndicatorCheck.Checked;
  Grid.EndUpdate;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if not Assigned(FSource) then
    Exit;
  ApplySettings;
  ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + BoolToStr(TTMSFNCCheckBox(Sender).Checked, True));
end;

procedure TForm1.DataChange(Sender: TObject; Field: TField);
var
  s: string;
begin
  if not Assigned(DatasetText) or not FTasks.Active then
    Exit;
  case FTasks.State of
    dsEdit: s := 'editing';
    dsInsert: s := 'inserting';
  else
    s := 'browsing';
  end;
  DatasetText.Text := IntToStr(FTasks.RecordCount) + ' tasks, ' + s + '<br>Position <b>' +
    FTasks.FieldByName('Position').AsString + '</b>';
end;

procedure TForm1.NewRecord(DataSet: TDataSet);
begin
  { a new task starts with sensible values; the grid fills the Position from the drop or the end of the list }
  DataSet.FieldByName('Project').AsString := 'Backlog';
  DataSet.FieldByName('Status').AsString := 'Planned';
  DataSet.FieldByName('Progress').AsInteger := 0;
end;

procedure TForm1.SortByOrderClick(Sender: TObject);
begin
  { the dataset sorted on the order field shows the rows in the order they were dragged into }
  {$IFNDEF WEBLIB}
  FTasks.IndexFieldNames := 'Position';
  ShowLastAction('Sorted by Position');
  {$ELSE}
  ShowLastAction('The browser dataset has no index: sort the Position column instead');
  {$ENDIF}
end;

end.
