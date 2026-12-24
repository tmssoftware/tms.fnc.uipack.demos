unit UDemo;

{ TMS FNC UI Pack - Kanban Board

  The sprint board of a small product team. Five columns from the backlog to done, with a work-in-progress limit
  on the columns where work happens (the board refuses a card above the limit while the limit is on), swimlanes
  for expedite and planned work, a column count in every header and the story points in every footer. A card
  shows its tag, owner, points and due date in HTML with theme colours and its priority as a status kind; an
  overdue date turns red. Type in the filter box to filter every column, drag cards between columns and lanes,
  double-click or press F2 to rename a card, and edit the selected card in the details pane. Delete removes a
  card with an undo message. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.DateUtils, System.Math, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCKanbanBoard, VCL.TMSFNCEdit,
  VCL.TMSFNCComboBox, VCL.TMSFNCSegmentedControl, VCL.TMSFNCNumberBox, VCL.TMSFNCDatePicker,
  VCL.TMSFNCProgressBar, VCL.TMSFNCToast, VCL.TMSFNCAvatar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.DateUtils, System.Math, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCKanbanBoard, FMX.TMSFNCEdit,
  FMX.TMSFNCComboBox, FMX.TMSFNCSegmentedControl, FMX.TMSFNCNumberBox, FMX.TMSFNCDatePicker,
  FMX.TMSFNCProgressBar, FMX.TMSFNCToast, FMX.TMSFNCAvatar,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, DateUtils, Math, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCKanbanBoard, WEBLib.TMSFNCEdit,
  WEBLib.TMSFNCComboBox, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCNumberBox, WEBLib.TMSFNCDatePicker,
  WEBLib.TMSFNCProgressBar, WEBLib.TMSFNCToast, WEBLib.TMSFNCAvatar,
  {$ENDIF}
  UDemoFrame;

type
  TCard = record
    Title: string;
    Notes: string;
    Tag: string;
    Owner: Integer;
    Points: Integer;
    Due: Integer;
    Priority: Integer;
    Column: Integer;
    Lane: Integer;
  end;

  TForm1 = class(TDemoFrameForm)
    BoardCaption: TTMSFNCHTMLText;
    LanesCheck: TTMSFNCCheckBox;
    LimitCheck: TTMSFNCCheckBox;
    NewCardButton: TTMSFNCButton;
    FilterCaption: TTMSFNCHTMLText;
    FilterEdit: TTMSFNCEdit;
    SprintCaption: TTMSFNCHTMLText;
    SprintText: TTMSFNCHTMLText;
    SprintProgress: TTMSFNCProgressBar;
    BoardNote: TTMSFNCHTMLText;
    DetailsPanel: TTMSFNCPanel;
    DetailsEmpty: TTMSFNCHTMLText;
    DetailsBody: TTMSFNCPanel;
    DetailsLeft: TTMSFNCPanel;
    TitleCaption: TTMSFNCHTMLText;
    TitleEdit: TTMSFNCEdit;
    OwnerCaption: TTMSFNCHTMLText;
    OwnerCombo: TTMSFNCComboBox;
    DetailsMiddle: TTMSFNCPanel;
    PriorityCaption: TTMSFNCHTMLText;
    PrioritySegments: TTMSFNCSegmentedControl;
    PointsCaption: TTMSFNCHTMLText;
    PointsRow: TTMSFNCPanel;
    PointsBox: TTMSFNCNumberBox;
    DueDate: TTMSFNCDatePicker;
    DetailsRight: TTMSFNCPanel;
    NotesCaption: TTMSFNCHTMLText;
    NotesText: TTMSFNCHTMLText;
    ButtonsRow: TTMSFNCPanel;
    DeleteButton: TTMSFNCButton;
    MoveButton: TTMSFNCButton;
    KanbanBoard: TTMSFNCKanbanBoard;
    CardToast: TTMSFNCToast;
    procedure LanesChange(Sender: TObject);
    procedure LimitChange(Sender: TObject);
    procedure NewCardClick(Sender: TObject);
    procedure FilterChange(Sender: TObject);
    procedure TitleChange(Sender: TObject);
    procedure OwnerSelect(Sender: TObject; AText: string; AItemIndex: Integer);
    procedure PriorityChange(Sender: TObject);
    procedure PointsChange(Sender: TObject);
    procedure DueSelect(Sender: TObject; ADate: TDate);
    procedure MoveClick(Sender: TObject);
    procedure DeleteClick(Sender: TObject);
    procedure BoardSelectItem(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn; AItem: TTMSFNCKanbanBoardItem);
    procedure BoardAfterDrop(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
      AFromItem, AToItem: TTMSFNCKanbanBoardItem);
    procedure BoardUpdateItemText(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn; AItem: TTMSFNCKanbanBoardItem;
      AText: string);
    {$IFDEF FMX}
    procedure BoardKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
    {$ELSE}
    procedure BoardKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    {$ENDIF}
    procedure ToastAction(Sender: TObject; AItem: TTMSFNCToastItem);
  protected
    procedure DoShow; override;
  private
    FCards: array of TCard;
    { the column names and work-in-progress limits of the board, as the form file has them }
    FColumnNames: array of string;
    FColumnLimits: array of Integer;
    FDeleted: TCard;
    FDeletedIndex: Integer;
    FUpdating: Boolean;
    procedure CreateCards;
    procedure AddLanes;
    procedure FillBoard;
    function AddCardItem(AIndex: Integer): TTMSFNCKanbanBoardItem;
    procedure UpdateCardItem(AItem: TTMSFNCKanbanBoardItem);
    function CardOf(AItem: TTMSFNCKanbanBoardItem): Integer;
    function CardText(AIndex: Integer): string;
    function DoneColumn: Integer;
    procedure UpdateTotals;
    procedure ShowCard(AItem: TTMSFNCKanbanBoardItem);
    procedure ApplyFilter;
    procedure DeleteCard(AItem: TTMSFNCKanbanBoardItem);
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
  LaneNames: array[0..1] of string = ('Expedite', 'Planned');
  Owners: array[0..4] of string = ('Ana Ruiz', 'Ben Okafor', 'Chen Wei', 'Dana Kim', 'Erik Lund');

procedure TForm1.DoShow;
var
  I: Integer;
begin
  inherited;
  FDeletedIndex := -1;
  SetLength(FColumnNames, KanbanBoard.Columns.Count);
  SetLength(FColumnLimits, KanbanBoard.Columns.Count);
  for I := 0 to KanbanBoard.Columns.Count - 1 do
  begin
    FColumnNames[I] := KanbanBoard.Columns[I].HeaderText;
    FColumnLimits[I] := KanbanBoard.Columns[I].WIPLimit;
  end;
  for I := Low(Owners) to High(Owners) do
    OwnerCombo.Items.Add(Owners[I]);
  CardToast.Position := tpsBottomRight;
  CreateCards;
  AddLanes;
  FillBoard;
  ShowCard(nil);
end;

procedure TForm1.CreateCards;

  procedure Add(const ATitle, ANotes, ATag: string; AOwner, APoints, ADue, APriority, AColumn, ALane: Integer);
  var
    c: TCard;
  begin
    c.Title := ATitle;
    c.Notes := ANotes;
    c.Tag := ATag;
    c.Owner := AOwner;
    c.Points := APoints;
    c.Due := ADue;
    c.Priority := APriority;
    c.Column := AColumn;
    c.Lane := ALane;
    SetLength(FCards, Length(FCards) + 1);
    FCards[High(FCards)] := c;
  end;

begin
  Add('Refunds fail for split payments', 'Customers who paid with two cards get the refund on the first card only.',
    'payments', 2, 5, -1, 3, 2, 0);
  Add('Card reader drops the connection', 'Seen on the counter terminals after the firmware update.', 'devices', 4,
    3, 1, 2, 1, 0);
  Add('Receipt e-mail in Dutch', 'Use the shop language of the order, fall back to English.', 'i18n', 0, 2, 6, 1, 0,
    1);
  Add('Monthly statement as PDF', 'One page per month, totals per payment method, the shop logo on top.', 'reports',
    1, 8, 12, 1, 0, 1);
  Add('Dark mode for the checkout page', 'Follow the system setting; keep the brand colour for the pay button.',
    'ui', 3, 3, 0, 0, 0, 1);
  Add('Rate limit the public API', '100 requests per minute per key, a clear error when it is reached.', 'api', 2, 5,
    9, 1, 1, 1);
  Add('Export orders to CSV', 'The columns of the order list, in the order the user sorted them.', 'reports', 1, 2,
    4, 0, 1, 1);
  Add('Saved cards for returning customers', 'Tokenised by the provider; nothing stored on our side.', 'payments', 0,
    8, 15, 2, 1, 1);
  Add('Search orders by customer e-mail', 'Partial matches, case-insensitive.', 'api', 4, 3, 3, 1, 2, 1);
  Add('Accessible labels in the checkout', 'Every field and button has a name for screen readers.', 'ui', 3, 2, 2, 2,
    2, 1);
  Add('Tip amount on the terminal', 'Three presets and a custom amount.', 'devices', 4, 5, -3, 2, 3, 0);
  Add('Webhooks retry with back-off', '1, 5, 30 minutes, then a failure mail to the shop.', 'api', 2, 3, 2, 1, 3, 1);
  Add('Currency on the invoice line', 'Show the currency code next to every amount.', 'reports', 1, 1, -6, 0, 4, 1);
  Add('Upgrade the payment SDK', 'Version 12, with the new 3-D Secure flow.', 'payments', 0, 5, -2, 2, 4, 1);
  Add('Login with a passkey', 'For the shop back office, next to the password.', 'security', 3, 8, -8, 1, 4, 1);
  Add('Sign-out on every device', 'One button in the profile page.', 'security', 3, 2, 20, 0, 0, 1);
end;

procedure TForm1.AddLanes;
var
  I: Integer;
begin
  for I := Low(LaneNames) to High(LaneNames) do
    KanbanBoard.Lanes.Add.Text := LaneNames[I];
end;

procedure TForm1.FillBoard;
var
  I: Integer;
begin
  KanbanBoard.BeginUpdate;
  try
    for I := 0 to KanbanBoard.Columns.Count - 1 do
      KanbanBoard.Columns[I].Items.Clear;
    for I := 0 to High(FCards) do
      if FCards[I].Column >= 0 then
        AddCardItem(I);
  finally
    KanbanBoard.EndUpdate;
  end;
  ApplyFilter;
  UpdateTotals;
end;

{ the card's index is kept in Tag, which a drop carries over to the new item }
function TForm1.AddCardItem(AIndex: Integer): TTMSFNCKanbanBoardItem;
begin
  Result := KanbanBoard.Columns[FCards[AIndex].Column].Items.Add;
  Result.Tag := AIndex + 1;
  UpdateCardItem(Result);
end;

function TForm1.CardOf(AItem: TTMSFNCKanbanBoardItem): Integer;
begin
  if Assigned(AItem) then
    Result := AItem.Tag - 1
  else
    Result := -1;
end;

{ the last column of the board is the done column }
function TForm1.DoneColumn: Integer;
begin
  Result := KanbanBoard.Columns.Count - 1;
end;

function TForm1.CardText(AIndex: Integer): string;
var
  c: TCard;
  due: TDateTime;
  s: string;
begin
  c := FCards[AIndex];
  Result := '<font color="var(--accent)">#' + c.Tag + '</font>&nbsp;&nbsp;<font color="var(--text-secondary)">' +
    TTMSFNCAvatar.InitialsOf(Owners[c.Owner]) + ' &middot; ' + IntToStr(c.Points) + '&nbsp;pts</font>';
  if c.Due <> 0 then
  begin
    due := IncDay(Date, c.Due);
    s := StringReplace(FormatDateTime('mmm d', due), ' ', '&nbsp;', []);
    if (c.Due < 0) and (c.Column <> DoneColumn) then
      Result := Result + '&nbsp;&nbsp;<font color="var(--error)">overdue&nbsp;' + s + '</font>'
    else
      Result := Result + '&nbsp;&nbsp;<font color="var(--text-secondary)">due&nbsp;' + s + '</font>';
  end;
end;

procedure TForm1.UpdateCardItem(AItem: TTMSFNCKanbanBoardItem);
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

procedure TForm1.UpdateTotals;
var
  I, J, k, pts, done, total: Integer;
  col: TTMSFNCKanbanBoardColumn;
begin
  done := 0;
  total := 0;
  for I := 0 to KanbanBoard.Columns.Count - 1 do
  begin
    col := KanbanBoard.Columns[I];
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
    { a column with a limit shows count/limit by itself }
    if col.WIPLimit > 0 then
      col.HeaderText := FColumnNames[I]
    else
      col.HeaderText := FColumnNames[I] + '  ' + IntToStr(col.Items.Count);
    Inc(total, pts);
    if I = DoneColumn then
      done := pts;
  end;
  SprintText.Text := '<b>Sprint 14 &middot; Harbor payments</b><br><font color="var(--text-secondary)">' +
    IntToStr(done) + ' of ' + IntToStr(total) + ' points done</font>';
  SprintProgress.Maximum := Max(1, total);
  SprintProgress.Value := done;
end;

procedure TForm1.ApplyFilter;
var
  I, J, k: Integer;
  f: string;
  it: TTMSFNCKanbanBoardItem;
begin
  f := LowerCase(Trim(FilterEdit.Text));
  KanbanBoard.BeginUpdate;
  try
    for I := 0 to KanbanBoard.Columns.Count - 1 do
      for J := 0 to KanbanBoard.Columns[I].Items.Count - 1 do
      begin
        it := KanbanBoard.Columns[I].Items[J];
        k := CardOf(it);
        it.Visible := (f = '') or ((k >= 0) and ((Pos(f, LowerCase(FCards[k].Title)) > 0) or
          (Pos(f, LowerCase(FCards[k].Tag)) > 0) or (Pos(f, LowerCase(Owners[FCards[k].Owner])) > 0)));
      end;
  finally
    KanbanBoard.EndUpdate;
  end;
end;

procedure TForm1.ShowCard(AItem: TTMSFNCKanbanBoardItem);
var
  k: Integer;
begin
  k := CardOf(AItem);
  DetailsEmpty.Visible := k < 0;
  DetailsBody.Visible := k >= 0;
  if k < 0 then
    Exit;

  FUpdating := True;
  try
    TitleEdit.Text := FCards[k].Title;
    OwnerCombo.ItemIndex := FCards[k].Owner;
    PrioritySegments.ItemIndex := FCards[k].Priority;
    PointsBox.Value := FCards[k].Points;
    if FCards[k].Due <> 0 then
      DueDate.SelectedDate := IncDay(Date, FCards[k].Due)
    else
      DueDate.SelectedDate := Date;
    NotesText.Text := FCards[k].Notes;
    MoveButton.Enabled := FCards[k].Column < DoneColumn;
  finally
    FUpdating := False;
  end;
end;

procedure TForm1.DeleteCard(AItem: TTMSFNCKanbanBoardItem);
var
  k: Integer;
begin
  k := CardOf(AItem);
  if k < 0 then
    Exit;
  FDeleted := FCards[k];
  FDeletedIndex := k;
  FCards[k].Column := -1;
  AItem.Column.Items.Delete(AItem.Index);
  ShowCard(nil);
  UpdateTotals;
  CardToast.ShowAction('Card deleted', '"' + FDeleted.Title + '" was removed from the board.', 'Undo', tskInfo);
  ShowLastAction('Deleted: ' + FDeleted.Title);
end;

procedure TForm1.BoardSelectItem(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn; AItem: TTMSFNCKanbanBoardItem);
var
  k: Integer;
begin
  ShowCard(AItem);
  k := CardOf(AItem);
  if k >= 0 then
    ShowLastAction('Selected: ' + FCards[k].Title);
end;

procedure TForm1.BoardAfterDrop(Sender: TObject; AFromColumn, AToColumn: TTMSFNCKanbanBoardColumn;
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
    { the date colour depends on the column: a done card is never overdue }
    AToItem.Text := CardText(k);
    ShowLastAction(FCards[k].Title + ' moved to ' + FColumnNames[AToColumn.Index]);
  end;
  ShowCard(AToItem);
end;

procedure TForm1.BoardUpdateItemText(Sender: TObject; AColumn: TTMSFNCKanbanBoardColumn;
  AItem: TTMSFNCKanbanBoardItem; AText: string);
var
  k: Integer;
begin
  k := CardOf(AItem);
  if k < 0 then
    Exit;
  FCards[k].Title := AItem.Title;
  ShowCard(AItem);
  ShowLastAction('Renamed to ' + FCards[k].Title);
end;

{$IFDEF FMX}
procedure TForm1.BoardKeyDown(Sender: TObject; var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
{$ELSE}
procedure TForm1.BoardKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
{$ENDIF}
begin
  if Key = KEY_DELETE then
  begin
    DeleteCard(KanbanBoard.SelectedItem);
    Key := 0;
  end
  else if Key = KEY_INSERT then
  begin
    NewCardClick(Self);
    Key := 0;
  end;
end;

procedure TForm1.FilterChange(Sender: TObject);
begin
  ApplyFilter;
end;

procedure TForm1.LanesChange(Sender: TObject);
var
  I, J: Integer;
begin
  KanbanBoard.BeginUpdate;
  try
    for I := 0 to KanbanBoard.Columns.Count - 1 do
      for J := 0 to KanbanBoard.Columns[I].Items.Count - 1 do
        UpdateCardItem(KanbanBoard.Columns[I].Items[J]);
    KanbanBoard.Lanes.Clear;
    if LanesCheck.Checked then
      AddLanes;
  finally
    KanbanBoard.EndUpdate;
  end;
end;

procedure TForm1.LimitChange(Sender: TObject);
var
  I: Integer;
begin
  KanbanBoard.Interaction.EnforceWIPLimit := LimitCheck.Checked;
  for I := 0 to KanbanBoard.Columns.Count - 1 do
    if LimitCheck.Checked then
      KanbanBoard.Columns[I].WIPLimit := FColumnLimits[I]
    else
      KanbanBoard.Columns[I].WIPLimit := 0;
  UpdateTotals;
end;

procedure TForm1.NewCardClick(Sender: TObject);
var
  c: TCard;
  it: TTMSFNCKanbanBoardItem;
begin
  c.Title := 'New card';
  c.Notes := 'Describe the work, then drag the card to ' + FColumnNames[1] + '.';
  c.Tag := 'triage';
  c.Owner := 0;
  c.Points := 1;
  c.Due := 0;
  c.Priority := 1;
  c.Column := 0;
  c.Lane := 1;
  SetLength(FCards, Length(FCards) + 1);
  FCards[High(FCards)] := c;
  it := AddCardItem(High(FCards));
  FilterEdit.Text := '';
  ApplyFilter;
  UpdateTotals;
  KanbanBoard.SelectedItem := it;
  ShowCard(it);
  TitleEdit.SetFocus;
  ShowLastAction('Card added to ' + FColumnNames[0]);
end;

procedure TForm1.TitleChange(Sender: TObject);
var
  k: Integer;
begin
  k := CardOf(KanbanBoard.SelectedItem);
  if FUpdating or (k < 0) or (Trim(TitleEdit.Text) = '') then
    Exit;
  FCards[k].Title := TitleEdit.Text;
  KanbanBoard.SelectedItem.Title := FCards[k].Title;
end;

procedure TForm1.OwnerSelect(Sender: TObject; AText: string; AItemIndex: Integer);
var
  k: Integer;
begin
  k := CardOf(KanbanBoard.SelectedItem);
  if FUpdating or (k < 0) or (AItemIndex < 0) then
    Exit;
  FCards[k].Owner := AItemIndex;
  UpdateCardItem(KanbanBoard.SelectedItem);
  ShowLastAction('Owner: ' + Owners[AItemIndex]);
end;

procedure TForm1.PriorityChange(Sender: TObject);
var
  k: Integer;
begin
  k := CardOf(KanbanBoard.SelectedItem);
  if FUpdating or (k < 0) or (PrioritySegments.ItemIndex < 0) then
    Exit;
  FCards[k].Priority := PrioritySegments.ItemIndex;
  UpdateCardItem(KanbanBoard.SelectedItem);
  ShowLastAction('Priority: ' + PrioritySegments.Items[PrioritySegments.ItemIndex].Text);
end;

procedure TForm1.PointsChange(Sender: TObject);
var
  k: Integer;
begin
  k := CardOf(KanbanBoard.SelectedItem);
  if FUpdating or (k < 0) then
    Exit;
  FCards[k].Points := Round(PointsBox.Value);
  UpdateCardItem(KanbanBoard.SelectedItem);
  UpdateTotals;
  ShowLastAction('Story points: ' + IntToStr(FCards[k].Points));
end;

procedure TForm1.DueSelect(Sender: TObject; ADate: TDate);
var
  k: Integer;
begin
  k := CardOf(KanbanBoard.SelectedItem);
  if FUpdating or (k < 0) then
    Exit;
  FCards[k].Due := DaysBetween(Date, ADate);
  if ADate < Date then
    FCards[k].Due := -FCards[k].Due;
  UpdateCardItem(KanbanBoard.SelectedItem);
  ShowLastAction('Due date: ' + FormatDateTime('mmm d', ADate));
end;

procedure TForm1.MoveClick(Sender: TObject);
var
  it, nw: TTMSFNCKanbanBoardItem;
  col: Integer;
begin
  it := KanbanBoard.SelectedItem;
  if not Assigned(it) or (it.Column.Index >= DoneColumn) then
    Exit;
  col := it.Column.Index + 1;
  if LimitCheck.Checked and (FColumnLimits[col] > 0) and (KanbanBoard.Columns[col].Items.Count >= FColumnLimits[col]) then
  begin
    CardToast.ShowWarning('Column is full', FColumnNames[col] + ' holds at most ' + IntToStr(FColumnLimits[col]) +
      ' cards. Finish one first.');
    ShowLastAction(FColumnNames[col] + ' is full');
    Exit;
  end;
  nw := KanbanBoard.Columns[col].Items.Add;
  nw.Assign(it);
  it.Column.Items.Delete(it.Index);
  UpdateTotals;
  nw.Text := CardText(CardOf(nw));
  KanbanBoard.SelectedItem := nw;
  ShowCard(nw);
  ShowLastAction(FCards[CardOf(nw)].Title + ' moved to ' + FColumnNames[col]);
end;

procedure TForm1.DeleteClick(Sender: TObject);
begin
  DeleteCard(KanbanBoard.SelectedItem);
end;

procedure TForm1.ToastAction(Sender: TObject; AItem: TTMSFNCToastItem);
var
  it: TTMSFNCKanbanBoardItem;
begin
  if FDeletedIndex < 0 then
    Exit;
  FCards[FDeletedIndex] := FDeleted;
  it := AddCardItem(FDeletedIndex);
  FDeletedIndex := -1;
  ApplyFilter;
  UpdateTotals;
  KanbanBoard.SelectedItem := it;
  ShowCard(it);
  ShowLastAction('Restored: ' + FDeleted.Title);
end;

end.
