unit UDemo;

{ TMS FNC UI Pack - Kanban Database

  A kanban board on a table: the database adapter makes a card of every record and writes a card that is dropped on
  another column, or edited in place, back to its record. The table is an in-memory dataset; its Status field holds the
  index of the column and is shown as the header of that column. The adapter and its fields are set in the designer,
  the code makes the table and switches the settings. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCTheme, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox, VCL.TMSFNCButton, VCL.TMSFNCKanbanBoard,
  VCL.TMSFNCKanbanBoardDatabaseAdapter, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridCell,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCTheme, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox, FMX.TMSFNCButton, FMX.TMSFNCKanbanBoard,
  FMX.TMSFNCKanbanBoardDatabaseAdapter, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridCell,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, System.UITypes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCTheme, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCComboBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCKanbanBoard,
  WEBLib.TMSFNCKanbanBoardDatabaseAdapter, WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridCell,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    AdapterCaption: TTMSFNCHTMLText;
    ActiveCheck: TTMSFNCCheckBox;
    ReloadCheck: TTMSFNCCheckBox;
    BoardCaption: TTMSFNCHTMLText;
    MoveCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    RefuseCheck: TTMSFNCCheckBox;
    LimitLabel: TTMSFNCHTMLText;
    LimitCombo: TTMSFNCComboBox;
    CardRow: TTMSFNCPanel;
    CardRowLeft: TTMSFNCPanel;
    AddButton: TTMSFNCButton;
    CardRowRight: TTMSFNCPanel;
    DeleteButton: TTMSFNCButton;
    TablePanel: TTMSFNCPanel;
    TableHeader: TTMSFNCPanel;
    TableCaption: TTMSFNCHTMLText;
    CountText: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    BoardPanel: TTMSFNCPanel;
    Board: TTMSFNCKanbanBoard;
    Adapter: TTMSFNCKanbanBoardDatabaseAdapter;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure AddClick(Sender: TObject);
    procedure DeleteClick(Sender: TObject);
    procedure BoardBeforeDrop(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
      AFromItem, AToItem: TTMSFNCKanbanBoardItem; var ACanDrop: Boolean);
    procedure BoardCustomizeColumn(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn;
      ATableView: TTMSFNCKanbanBoardTableView);
    procedure GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
    procedure GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
    procedure AdapterItemToFields(Sender: TObject; AItem: TTMSFNCKanbanBoardItem; AFields: TFields);
    procedure AdapterItemUpdated(Sender: TObject; AItem: TTMSFNCKanbanBoardItem);
  private
    FTasks: TDemoDataSet;
    TasksSource: TDataSource;
    FLastID: Integer;
    FWrittenID: string;
    procedure CreateData;
    procedure AddTask(const ATitle, AText: string; AColumn: Integer);
    procedure ShowCount;
    function IsWrittenStatus(ACell: TTMSFNCDataGridCell): Boolean;
    procedure StatusGetText(Sender: TField; var Text: string; DisplayText: Boolean);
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
  OnOff: array[Boolean] of string = ('off', 'on');
  { the columns of the board }
  ToDo = 0;
  Doing = 1;
  Done = 2;
  { the column of the table after the one with the record mark }
  IDColumn = 1;

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  TasksSource := NewDemoSource(Self, FTasks);
  Grid.DataSource := TasksSource;
  Adapter.Item.DataSource := TasksSource;
  Adapter.Active := True;
end;

procedure TForm1.CreateData;
begin
  FTasks := NewDemoDataSet(Self);
  FTasks.FieldDefs.Add('ID', ftInteger);
  FTasks.FieldDefs.Add('Title', ftString, 40);
  FTasks.FieldDefs.Add('Text', ftString, 60);
  FTasks.FieldDefs.Add('Status', ftInteger);
  FTasks.FieldDefs.Add('Changed', ftString, 10);
  OpenDemoDataSet(FTasks);
  FTasks.FieldByName('Title').DisplayWidth := 30;
  FTasks.FieldByName('Text').DisplayWidth := 30;
  FTasks.FieldByName('Status').DisplayWidth := 14;
  FTasks.FieldByName('Changed').DisplayWidth := 14;
  FTasks.FieldByName('Status').Alignment := taLeftJustify;
  FTasks.FieldByName('Status').OnGetText := {$IFDEF WEBLIB}@{$ENDIF}StatusGetText;
  AddTask('Order new chairs', 'Meeting room', ToDo);
  AddTask('Paint the hall', 'Second coat', Doing);
  AddTask('Repair the lift', 'Waiting for a part', Doing);
  AddTask('Replace the lamps', 'Kitchen', Done);
  AddTask('Check smoke alarms', 'All floors', ToDo);
  FTasks.First;
end;

procedure TForm1.AddTask(const ATitle, AText: string; AColumn: Integer);
begin
  Inc(FLastID);
  FTasks.Append;
  FTasks.FieldByName('ID').AsInteger := FLastID;
  FTasks.FieldByName('Title').AsString := ATitle;
  FTasks.FieldByName('Text').AsString := AText;
  FTasks.FieldByName('Status').AsInteger := AColumn;
  FTasks.Post;
  ShowCount;
end;

procedure TForm1.ShowCount;
begin
  CountText.Text := Format('%d records', [FTasks.RecordCount]);
end;

{ the column index in the Status field, shown as the header of that column }
procedure TForm1.StatusGetText(Sender: TField; var Text: string; DisplayText: Boolean);
begin
  if Sender.IsNull then
    Text := ''
  else
    Text := Board.Columns[Sender.AsInteger].HeaderText;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Board.Interaction.EnforceWIPLimit := RefuseCheck.Checked;
  Board.Interaction.Editing := EditCheck.Checked;
  if MoveCheck.Checked then
    Board.Interaction.DragDropMode := kbdmMove
  else
    Board.Interaction.DragDropMode := kbdmNone;
  Board.Columns[Doing].WIPLimit := StrToIntDef(LimitCombo.Text, 0);
  Adapter.AutoReload := ReloadCheck.Checked;
  Adapter.Active := ActiveCheck.Checked;
  if (Sender = ReloadCheck) and ReloadCheck.Checked then
    Adapter.LoadItems;
  if Sender = LimitCombo then
    ShowLastAction('Limit of Doing: ' + LimitCombo.Text)
  else
    ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.AddClick(Sender: TObject);
begin
  AddTask('New task', 'Added to the table', ToDo);
  ShowLastAction(Format('Record %d added', [FLastID]));
end;

procedure TForm1.DeleteClick(Sender: TObject);
var
  id: string;
begin
  if FTasks.IsEmpty then
    Exit;
  id := FTasks.FieldByName('ID').AsString;
  FTasks.Delete;
  ShowCount;
  ShowLastAction('Record ' + id + ' deleted');
end;

{ ACanDrop is False here when the column already holds its limit }
procedure TForm1.BoardBeforeDrop(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
  AFromItem, AToItem: TTMSFNCKanbanBoardItem; var ACanDrop: Boolean);
begin
  if not ACanDrop then
    ShowLastAction(AToColumn.HeaderText + ' is full');
end;

{ the header of a column: the title at the left, the number of cards at the right }
procedure TForm1.BoardCustomizeColumn(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn;
  ATableView: TTMSFNCKanbanBoardTableView);
var
  count: string;
begin
  count := IntToStr(AColumn.Items.Count);
  if AColumn.WIPLimit > 0 then
    count := count + ' of ' + IntToStr(AColumn.WIPLimit);
  ATableView.Header.Text := '<table width="100%"><tr><td>' + AColumn.HeaderText + '</td><td align="right">' + count +
    '</td></tr></table>';
end;

{ the Status of the record that the board wrote last }
function TForm1.IsWrittenStatus(ACell: TTMSFNCDataGridCell): Boolean;
begin
  Result := (ACell.Row > 0) and (FWrittenID <> '') and (Grid.Strings[IDColumn, ACell.Row] = FWrittenID) and
    (Grid.Strings[ACell.Column, 0] = 'Status');
end;

procedure TForm1.GridGetCellLayout(Sender: TObject; ACell: TTMSFNCDataGridCell);
begin
  if IsWrittenStatus(ACell) then
    ACell.Layout.Font.Style := [TFontStyle.fsBold];
end;

procedure TForm1.GridAfterDrawCell(Sender: TObject; AGraphics: TTMSFNCGraphics; ACell: TTMSFNCDataGridCell);
const
  FrameWidth = 2;
var
  R: TRectF;
begin
  if not IsWrittenStatus(ACell) then
    Exit;
  AGraphics.Fill.Kind := gfkNone;
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Width := FrameWidth;
  AGraphics.Stroke.Color := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current)[ttAccent];
  R := ACell.Rect;
  InflateRectEx(R, -FrameWidth / 2, -FrameWidth / 2);
  AGraphics.DrawRectangle(R);
end;

{ the adapter writes the card to its record: Changed gets the time }
procedure TForm1.AdapterItemToFields(Sender: TObject; AItem: TTMSFNCKanbanBoardItem; AFields: TFields);
begin
  AFields.FieldByName('Changed').AsString := FormatDateTime('hh:nn:ss', Now);
end;

procedure TForm1.AdapterItemUpdated(Sender: TObject; AItem: TTMSFNCKanbanBoardItem);
begin
  FWrittenID := AItem.DBKey;
  Grid.Invalidate;
  ShowLastAction(Format('Record %s written: Status is %s', [AItem.DBKey, FTasks.FieldByName('Status').DisplayText]));
end;

end.
