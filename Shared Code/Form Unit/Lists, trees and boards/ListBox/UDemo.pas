unit UDemo;

{ TMS FNC UI Pack - ListBox

  A small mail client made of list boxes. The folder list shows tinted theme icons, a Modern pill selection and an
  unread count as a badge per folder (accent for the inbox, warning for spam). The message list shows sender,
  subject and snippet as HTML in rows of variable height with a badge for the first label; type a letter to jump
  to a sender (lookup), filter with the search box, sort with the segmented control and drag a message onto a
  folder to move it. The reading pane shows the selected message, and its labels are a checked list box: checking
  a label tags the message. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCLooks,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCCustomTreeView, VCL.TMSFNCListBox, VCL.TMSFNCCheckedListBox,
  VCL.TMSFNCEdit, VCL.TMSFNCSegmentedControl, VCL.TMSFNCThemeIcons,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Math, FMX.Types, FMX.Forms, FMX.Controls,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCLooks,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCCustomTreeView, FMX.TMSFNCListBox, FMX.TMSFNCCheckedListBox,
  FMX.TMSFNCEdit, FMX.TMSFNCSegmentedControl, FMX.TMSFNCThemeIcons,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCLooks, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCListBox,
  WEBLib.TMSFNCCheckedListBox, WEBLib.TMSFNCEdit, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCThemeIcons,
  {$ENDIF}
  UDemoFrame;

type
  TMessage = record
    Folder: Integer;
    Sender: string;
    Subject: string;
    Body: string;
    Time: string;
    Order: Integer;
    Unread: Boolean;
    Labels: Integer;
  end;

  TForm1 = class(TDemoFrameForm)
    FoldersCaption: TTMSFNCHTMLText;
    FolderList: TTMSFNCListBox;
    SearchCaption: TTMSFNCHTMLText;
    SearchEdit: TTMSFNCEdit;
    SortCaption: TTMSFNCHTMLText;
    SortSegments: TTMSFNCSegmentedControl;
    MailNote: TTMSFNCHTMLText;
    ReaderPanel: TTMSFNCPanel;
    ReadSubject: TTMSFNCHTMLText;
    ReadBody: TTMSFNCHTMLText;
    LabelsCaption: TTMSFNCHTMLText;
    LabelList: TTMSFNCCheckedListBox;
    LabelsNote: TTMSFNCHTMLText;
    MessageList: TTMSFNCListBox;
    procedure FolderSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
    procedure MessageSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
    procedure FolderBeforeDrop(Sender: TObject; AFromItem, AToItem: TTMSFNCListBoxItem; var ACanDrop: Boolean);
    procedure ListBeforeDrop(Sender: TObject; AFromItem, AToItem: TTMSFNCListBoxItem; var ACanDrop: Boolean);
    procedure LabelCheckChange(Sender: TObject; AItem: TTMSFNCCheckedListBoxItem);
    procedure SearchChange(Sender: TObject);
    procedure SortChange(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    FMessages: array of TMessage;
    FUpdating: Boolean;
    procedure CreateMessages;
    procedure FillFolders;
    procedure FillMessages;
    procedure ShowMessageAt(AIndex: Integer);
    function CurrentFolder: Integer;
    function MessageOf(AItem: TTMSFNCListBoxItem): Integer;
    function UnreadCount(AFolder: Integer): Integer;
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
  FolderNames: array[0..5] of string = ('Inbox', 'Flagged', 'Drafts', 'Sent', 'Archive', 'Spam');
  FolderIcons: array[0..5] of string = ('Document', 'StarFilled', 'Edit', 'Send', 'Folder', 'Warning');
  FolderSpam = 5;
  FolderIconSize = 20;

procedure TForm1.DoShow;
begin
  inherited;
  CreateMessages;
  FillFolders;
  FolderList.ItemIndex := 0;
  FillMessages;
end;

procedure TForm1.CreateMessages;

  procedure Add(AFolder: Integer; const ASender, ASubject, ABody, ATime: string; AUnread: Boolean; ALabels: Integer);
  var
    m: TMessage;
  begin
    m.Folder := AFolder;
    m.Sender := ASender;
    m.Subject := ASubject;
    m.Body := ABody;
    m.Time := ATime;
    m.Order := Length(FMessages);
    m.Unread := AUnread;
    m.Labels := ALabels;
    SetLength(FMessages, Length(FMessages) + 1);
    FMessages[High(FMessages)] := m;
  end;

begin
  Add(0, 'Ana Ruiz', 'Release notes for 8.0', 'The draft is in the shared folder. Can you check the list of new ' +
    'controls before Friday?', '09:42', True, 1);
  Add(0, 'Harbor Air', 'Your flight to Lisbon', 'Booking HX-2291 is confirmed: Thursday 14:05, seat 12C. Check-in ' +
    'opens 24 hours before departure.', '08:15', True, 2);
  Add(0, 'Ben Okafor', 'Lunch on Thursday?', 'The new place next to the station has a terrace. 12:30?', '07:58',
    False, 0);
  Add(0, 'Larkhaven Power', 'Invoice October', 'Your invoice of 84.20 EUR is ready. It is paid by direct debit ' +
    'on the 28th.', 'Yesterday', True, 4);
  Add(0, 'Chen Wei', 'Theme colours for the dashboard', 'I tried the dark theme with the accent of the brand; ' +
    'screenshots attached.', 'Yesterday', False, 1);
  Add(0, 'Mum', 'Sunday', 'Dinner at six, bring the photos of the trip!', 'Mon', False, 8);
  Add(0, 'Dana Kim', 'Review: master-detail', 'Two small things in the detail toolbar, otherwise good to merge.',
    'Mon', True, 1);
  Add(0, 'City Library', 'Books due next week', 'Three books are due on the 18th. Renew them online.', 'Sun',
    False, 0);
  Add(1, 'Erik Lund', 'Contract renewal', 'Please sign before the end of the month.', 'Fri', False, 1 + 4);
  Add(1, 'Harbor Air', 'Boarding pass', 'Your boarding pass for HX-2291 is attached.', 'Thu', False, 2);
  Add(2, 'Me', 'Holiday request', 'I would like to take the week of the 22nd off.', 'Wed', False, 1);
  Add(3, 'Me', 'Re: Theme colours', 'Looks good, keep the contrast of the badges.', 'Tue', False, 1);
  Add(3, 'Me', 'Photos', 'Here are the photos of the trip.', 'Mon', False, 8);
  Add(4, 'Larkhaven Power', 'Invoice September', 'Your invoice of 79.10 EUR is ready.', 'Sep 28', False, 4);
  Add(4, 'Ana Ruiz', 'Kick-off 8.0', 'Agenda for the kick-off meeting.', 'Sep 2', False, 1);
  Add(FolderSpam, 'Prize Desk', 'You have won!', 'Click here to claim your prize.', 'Tue', True, 0);
  Add(FolderSpam, 'Account Team', 'Verify your password', 'Your mailbox is almost full.', 'Mon', True, 0);
end;

function TForm1.UnreadCount(AFolder: Integer): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to High(FMessages) do
    if (FMessages[I].Folder = AFolder) and FMessages[I].Unread then
      Inc(Result);
end;

procedure TForm1.FillFolders;
var
  I, n, sel: Integer;
  it: TTMSFNCListBoxItem;
begin
  sel := Max(0, FolderList.ItemIndex);
  FUpdating := True;
  FolderList.BeginUpdate;
  try
    FolderList.Items.Clear;
    for I := Low(FolderNames) to High(FolderNames) do
    begin
      it := FolderList.Items.Add;
      it.Text := FolderNames[I];
      it.DataInteger := I;
      TTMSFNCThemeIcons.LoadInto(it.Bitmap, FolderIcons[I], FolderIconSize, gcBlack);
      n := UnreadCount(I);
      if n > 0 then
        it.Badge := IntToStr(n);
      if I = 0 then
        it.BadgeKind := tskAccent
      else if I = FolderSpam then
        it.BadgeKind := tskWarning;
    end;
  finally
    FolderList.EndUpdate;
    FUpdating := False;
  end;
  FolderList.ItemIndex := sel;
end;

function TForm1.CurrentFolder: Integer;
begin
  Result := Max(0, FolderList.ItemIndex);
end;

function TForm1.MessageOf(AItem: TTMSFNCListBoxItem): Integer;
begin
  if Assigned(AItem) then
    Result := AItem.DataInteger
  else
    Result := -1;
end;

procedure TForm1.FillMessages;
var
  idx: array of Integer;
  I, J, t, n: Integer;
  f, s: string;
  m: TMessage;
  it: TTMSFNCListBoxItem;

  function Before(A, B: Integer): Boolean;
  begin
    case SortSegments.ItemIndex of
      1: Result := CompareText(FMessages[A].Sender, FMessages[B].Sender) < 0;
      2: Result := CompareText(FMessages[A].Subject, FMessages[B].Subject) < 0;
    else
      Result := FMessages[A].Order < FMessages[B].Order;
    end;
  end;

begin
  f := LowerCase(Trim(SearchEdit.Text));
  SetLength(idx, 0);
  for I := 0 to High(FMessages) do
  begin
    m := FMessages[I];
    if m.Folder <> CurrentFolder then
      Continue;
    if (f <> '') and (Pos(f, LowerCase(m.Sender + ' ' + m.Subject + ' ' + m.Body)) = 0) then
      Continue;
    SetLength(idx, Length(idx) + 1);
    idx[High(idx)] := I;
  end;
  for I := 1 to High(idx) do
  begin
    t := idx[I];
    J := I - 1;
    while (J >= 0) and Before(t, idx[J]) do
    begin
      idx[J + 1] := idx[J];
      Dec(J);
    end;
    idx[J + 1] := t;
  end;

  FUpdating := True;
  MessageList.BeginUpdate;
  try
    MessageList.Items.Clear;
    n := 0;
    for I := 0 to High(idx) do
    begin
      m := FMessages[idx[I]];
      it := MessageList.Items.Add;
      it.DataInteger := idx[I];
      it.DataString := 'message';
      if m.Unread then
        s := '<b>' + m.Sender + '</b>'
      else
        s := m.Sender;
      it.Text := s + '&nbsp;&nbsp;<font color="var(--text-secondary)">' + m.Time + '</font><br>' + m.Subject +
        '<br><font color="var(--text-secondary)">' + Copy(m.Body, 1, 60) + '...</font>';
      for J := 0 to LabelList.Items.Count - 1 do
        if m.Labels and (1 shl J) <> 0 then
        begin
          it.Badge := LabelList.Items[J].Text;
          Break;
        end;
      if m.Unread then
        Inc(n);
    end;
    MessageList.Header.Text := FolderNames[CurrentFolder] + '&nbsp;&nbsp;<font color="var(--text-secondary)">' +
      IntToStr(Length(idx)) + ' messages, ' + IntToStr(n) + ' unread</font>';
  finally
    MessageList.EndUpdate;
    FUpdating := False;
  end;
  if MessageList.Items.Count > 0 then
  begin
    MessageList.ItemIndex := 0;
    ShowMessageAt(MessageOf(MessageList.Items[0]));
  end
  else
    ShowMessageAt(-1);
end;

procedure TForm1.ShowMessageAt(AIndex: Integer);
var
  I: Integer;
begin
  FUpdating := True;
  try
    for I := 0 to LabelList.Items.Count - 1 do
      LabelList.Checked[I] := (AIndex >= 0) and (FMessages[AIndex].Labels and (1 shl I) <> 0);
  finally
    FUpdating := False;
  end;
  LabelList.Enabled := AIndex >= 0;
  if AIndex < 0 then
  begin
    ReadSubject.Text := '<b>No message</b>';
    ReadBody.Text := 'This folder has no messages that match.';
    Exit;
  end;
  ReadSubject.Text := '<b>' + FMessages[AIndex].Subject + '</b>';
  ReadBody.Text := '<b>' + FMessages[AIndex].Sender + '</b>&nbsp;&nbsp;' + FMessages[AIndex].Time + '<br><br>' +
    '<font color="var(--text)">' + FMessages[AIndex].Body + '</font>';
end;

procedure TForm1.FolderSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
begin
  if not FUpdating then
  begin
    FillMessages;
    ShowLastAction('Folder: ' + FolderNames[CurrentFolder]);
  end;
end;

procedure TForm1.MessageSelected(Sender: TObject; AItem: TTMSFNCListBoxItem);
var
  k: Integer;
begin
  if FUpdating then
    Exit;
  k := MessageOf(AItem);
  ShowMessageAt(k);
  if k < 0 then
    Exit;
  ShowLastAction('Message: ' + FMessages[k].Subject);
  if FMessages[k].Unread then
  begin
    { reading a message marks it read: the sender is no longer bold and the folder badge counts one less }
    FMessages[k].Unread := False;
    AItem.Text := StringReplace(StringReplace(AItem.Text, '<b>', '', []), '</b>', '', []);
    FillFolders;
  end;
end;

{ a message dropped onto a folder moves there; the folder list itself keeps its items }
procedure TForm1.FolderBeforeDrop(Sender: TObject; AFromItem, AToItem: TTMSFNCListBoxItem; var ACanDrop: Boolean);
var
  k: Integer;
begin
  ACanDrop := False;
  if not Assigned(AFromItem) or not Assigned(AToItem) or (AFromItem.DataString <> 'message') then
    Exit;
  k := MessageOf(AFromItem);
  if (k < 0) or (AToItem.DataInteger = FMessages[k].Folder) then
    Exit;
  FMessages[k].Folder := AToItem.DataInteger;
  FillFolders;
  FillMessages;
  ShowLastAction('Moved to ' + FolderNames[AToItem.DataInteger] + ': ' + FMessages[k].Subject);
end;

{ the message list is sorted by the segmented control: no reordering by drag inside it }
procedure TForm1.ListBeforeDrop(Sender: TObject; AFromItem, AToItem: TTMSFNCListBoxItem; var ACanDrop: Boolean);
begin
  ACanDrop := False;
end;

procedure TForm1.LabelCheckChange(Sender: TObject; AItem: TTMSFNCCheckedListBoxItem);
var
  k, I, sel: Integer;
begin
  k := MessageOf(MessageList.SelectedItem);
  if FUpdating or (k < 0) then
    Exit;
  FMessages[k].Labels := 0;
  for I := 0 to LabelList.Items.Count - 1 do
    if LabelList.Checked[I] then
      FMessages[k].Labels := FMessages[k].Labels or (1 shl I);
  sel := MessageList.ItemIndex;
  MessageList.SelectedItem.Badge := '';
  for I := 0 to LabelList.Items.Count - 1 do
    if LabelList.Checked[I] then
    begin
      MessageList.SelectedItem.Badge := LabelList.Items[I].Text;
      Break;
    end;
  MessageList.ItemIndex := sel;
  ShowLastAction('Label ' + AItem.Text + ' on: ' + FMessages[k].Subject);
end;

procedure TForm1.SearchChange(Sender: TObject);
begin
  FillMessages;
end;

procedure TForm1.SortChange(Sender: TObject);
begin
  FillMessages;
  ShowLastAction('Sorted by ' + LowerCase(SortSegments.Items[SortSegments.ItemIndex].Text));
end;

end.
