unit UDemo;

{ TMS FNC UI Pack - Service Desk Details

  One detail view (TTMSFNCDetailView) beside the list controls of a service desk, each a master through its
  MasterDetail: a tree of customers with their tickets (a customer shows its tickets, a ticket its comments through
  the MasterDetail of the tree's ticket level), a ticket board (the comments of the selected card) and a list of
  agents without a database (the tickets of an agent, filled in OnGetDetailData: open and done ones in two sections).
  A data grid of customers shows its details in the rows, under captions over its columns (ColumnGroups); the tree
  shows them under its nodes too (Where: Rows), with a chip per section on each node (Ctrl+Enter or a chip opens it).
  Sections split a detail: the records and the record itself as a form that is edited in place (MasterDetail.Sections,
  Ctrl+PgDn / Ctrl+PgUp change the section), offered as tabs, as captions under each other or as a list at the left
  (SectionBar.Mode); a new detail opens on the section chosen last. The badge of the tickets counts the open ones in
  the warning colour (OnGetSectionBadge); the grid has a chip per section on every customer (SectionChips) and a
  button in its tool bar that opens the detail in place of the list (ToolBar.ShowPlacementSwitch). Cards show the roles of
  the fields (title, status, note); Enter opens the form of a card in place (Cards.EditMode), the grid shows them in
  one row that scrolls sideways (Cards.Flow), and Arrange fields in the tool bar orders and groups the fields. Pick how the records show (grid, form, cards, tabs), where (beside,
  below or in place of the list, with Back to return), the tool bar (search, the record count and Add through
  OnAddRecord) and editing. At design time the same setup takes a few clicks: Data > Details in the context menu of a
  list control, or the Details section of its quick setup. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Winapi.Windows, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCMasterDetail,
  VCL.TMSFNCDetailView, VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView, VCL.TMSFNCDataTools,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCSegmentedControl, VCL.TMSFNCCheckBox, VCL.TMSFNCPanel, VCL.TMSFNCSplitter, VCL.TMSFNCTreeView, VCL.TMSFNCKanbanBoard, VCL.TMSFNCListBox, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCMasterDetail,
  FMX.TMSFNCDetailView, FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView, FMX.TMSFNCDataTools,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCSegmentedControl, FMX.TMSFNCCheckBox, FMX.TMSFNCPanel, FMX.TMSFNCSplitter, FMX.TMSFNCTreeView, FMX.TMSFNCKanbanBoard, FMX.TMSFNCListBox, FMX.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TDemoMaster = (dmCustomers, dmGrid, dmBoard, dmAgents);
  TDemoWhere = (dwBeside, dwBelow, dwInPlace, dwInline);

  TForm1 = class(TDemoFrameForm)
    MasterCaption: TTMSFNCHTMLText;
    CustomersRadio: TTMSFNCRadioButton;
    GridRadio: TTMSFNCRadioButton;
    BoardRadio: TTMSFNCRadioButton;
    AgentsRadio: TTMSFNCRadioButton;
    TemplateCaption: TTMSFNCHTMLText;
    GridTplRadio: TTMSFNCRadioButton;
    FormTplRadio: TTMSFNCRadioButton;
    CardsTplRadio: TTMSFNCRadioButton;
    TabsTplRadio: TTMSFNCRadioButton;
    WhereCaption: TTMSFNCHTMLText;
    WhereSeg: TTMSFNCSegmentedControl;
    DetailCaption: TTMSFNCHTMLText;
    BarModeSeg: TTMSFNCSegmentedControl;
    ToolBarCheck: TTMSFNCCheckBox;
    EditingCheck: TTMSFNCCheckBox;
    BottomHost: TTMSFNCPanel;
    BottomSplitter: TTMSFNCSplitter;
    RightHost: TTMSFNCPanel;
    DetailView: TTMSFNCDetailView;
    RightSplitter: TTMSFNCSplitter;
    MasterHost: TTMSFNCPanel;
    Tree: TTMSFNCTreeView;
    Board: TTMSFNCKanbanBoard;
    AgentList: TTMSFNCListBox;
    CustomerGrid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure MasterChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ViewGetDetailData(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
      ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
    procedure ViewAddRecord(Sender: TObject; ADetail: TTMSFNCDataGridRenderer; var AHandled: Boolean);
  private
    FMaster: TDemoMaster;
    FWhere: TDemoWhere;
    FTemplate: Integer;
    FMasterRadios: array[TDemoMaster] of TTMSFNCRadioButton;
    FTemplateRadios: array[0..3] of TTMSFNCRadioButton;
    FCustomers: TDemoDataSet;
    FTickets: TDemoDataSet;
    FCustomerTickets: TDemoDataSet;
    FComments: TDemoDataSet;
    FGridTickets: TDemoDataSet;
    FGridComments: TDemoDataSet;
    FCustomersSource: TDataSource;
    FGridTicketsSource: TDataSource;
    FTicketsSource: TDataSource;
    FCustomerTicketsSource: TDataSource;
    FCommentsSource: TDataSource;
    procedure CreateData;
    procedure ConfigureMasters;
    procedure LinkMasters;
    procedure ShowMaster(AMaster: TDemoMaster);
    procedure PlaceDetail(AWhere: TDemoWhere);
    procedure ShowUnderNodes(ASettings: TTMSFNCTreeViewMasterDetail);
    procedure ApplySettings;
    procedure SetSections(AMaster: TDemoMaster; ASettings: TTMSFNCMasterDetail; ATemplate: TTMSFNCMasterDetailTemplate;
      const ARecords: string);
    function MasterControl(AMaster: TDemoMaster): TControl;
    function MasterSettings(AMaster: TDemoMaster): TTMSFNCMasterDetail;
    procedure SetFields(ADataSet: TDataSet);
    function AgentTickets(const AAgent: string; ADone: Boolean): Integer;
    procedure GetSectionBadge(Sender: TObject; ASection: TTMSFNCMasterDetailSection; ADataSet: TDataSet; ACount: Integer;
      var AText: string; var AState: TTMSFNCMasterDetailBadgeState);
    function Px(AValue: Integer): Integer;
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
  Companies: array[0..5] of string = ('Larkhaven Traders', 'Blue Harbor Hotels', 'Brightvale Clinics', 'Ferrowick Labs',
    'Frostpeak Ski House', 'Kitewell Air');
  Cities: array[0..5] of string = ('Seattle', 'Ghent', 'Lyon', 'Graz', 'Innsbruck', 'Porto');
  Countries: array[0..5] of string = ('United States', 'Belgium', 'France', 'Austria', 'Austria', 'Portugal');
  Agents: array[0..3] of string = ('Ann Peeters', 'Bart Claes', 'Chen Li', 'Dana Novak');
  Statuses: array[0..3] of string = ('Open', 'In progress', 'Waiting', 'Done');
  Priorities: array[0..2] of string = ('Low', 'Normal', 'High');
  Titles: array[0..13] of string = ('Printer queue stuck', 'VPN drops every hour', 'New laptop for intern',
    'Mailbox full', 'Badge reader offline', 'License renewal', 'Slow file share', 'Password reset loop',
    'Wi-Fi in meeting room 2', 'Monitor flickers', 'Backup failed', 'Install design tools', 'Phone not ringing',
    'Shared calendar missing');
  Notes: array[0..5] of string = ('Asked for the exact error message.', 'Reproduced on a second machine.',
    'Waiting for the vendor to answer.', 'Applied the latest update.', 'Customer confirmed it works again.',
    'Scheduled a visit on site.');

{ a size in pixels at 96 DPI as the form's DPI shows it: sizes set in code are not scaled by the form }
function TForm1.Px(AValue: Integer): Integer;
begin
  {$IFDEF VCL}
  Result := MulDiv(AValue, CurrentPPI, 96);
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FMasterRadios[dmCustomers] := CustomersRadio;
  FMasterRadios[dmGrid] := GridRadio;
  FMasterRadios[dmBoard] := BoardRadio;
  FMasterRadios[dmAgents] := AgentsRadio;
  FTemplateRadios[0] := GridTplRadio;
  FTemplateRadios[1] := FormTplRadio;
  FTemplateRadios[2] := CardsTplRadio;
  FTemplateRadios[3] := TabsTplRadio;
  CreateData;
  ConfigureMasters;
  LinkMasters;
  FWhere := dwBeside;
  PlaceDetail(dwBeside);
  ShowMaster(dmCustomers);
end;

procedure TForm1.CreateData;
var
  I, t, c: Integer;
begin
  FCustomers := NewDemoDataSet(Self);
  FCustomers.FieldDefs.Add('CustomerID', ftInteger);
  FCustomers.FieldDefs.Add('Company', ftString, 40);
  FCustomers.FieldDefs.Add('Active', ftBoolean);
  FCustomers.FieldDefs.Add('City', ftString, 30);
  FCustomers.FieldDefs.Add('Country', ftString, 30);
  FCustomers.FieldDefs.Add('Since', ftDate);
  OpenDemoDataSet(FCustomers);
  for I := 0 to High(Companies) do
    FCustomers.AppendRecord([I + 1, Companies[I], I <> 4, Cities[I], Countries[I], EncodeDate(2018 + I, 1 + I * 2, 1)]);
  FCustomers.First;

  FTickets := NewDemoDataSet(Self);
  FTickets.FieldDefs.Add('TicketID', ftInteger);
  FTickets.FieldDefs.Add('CustomerID', ftInteger);
  FTickets.FieldDefs.Add('Title', ftString, 60);
  FTickets.FieldDefs.Add('Status', ftString, 20);
  FTickets.FieldDefs.Add('Priority', ftString, 10);
  FTickets.FieldDefs.Add('Agent', ftString, 30);
  FTickets.FieldDefs.Add('Opened', ftDate);
  OpenDemoDataSet(FTickets);
  for I := 0 to High(Titles) do
    FTickets.AppendRecord([101 + I, (I mod Length(Companies)) + 1, Titles[I], Statuses[(I * 3 + I div 4) mod Length(Statuses)],
      Priorities[(I * 2) mod Length(Priorities)], Agents[I mod Length(Agents)], Date - 20 + I]);
  FTickets.First;

  // the tickets of a customer: a second cursor on the same records, filtered by the tree's MasterDetail
  FCustomerTickets := NewDemoDataSet(Self);
  FCustomerTickets.CloneCursor(FTickets, False, False);
  // the tab of a detail table is named after the table
  FCustomerTickets.Name := 'Tickets';

  FComments := NewDemoDataSet(Self);
  FComments.FieldDefs.Add('CommentID', ftInteger);
  FComments.FieldDefs.Add('TicketID', ftInteger);
  FComments.FieldDefs.Add('Author', ftString, 30);
  FComments.FieldDefs.Add('Comment', ftString, 120);
  FComments.FieldDefs.Add('Posted', ftDateTime);
  OpenDemoDataSet(FComments);
  FComments.Name := 'Comments';
  // the number of a comment is no news to a reader of the detail
  FComments.FieldByName('CommentID').Visible := False;
  c := 1;
  for t := 0 to High(Titles) do
    for I := 0 to (t mod 3) do
    begin
      FComments.AppendRecord([c, 101 + t, Agents[(t + I) mod Length(Agents)], Notes[(t + I) mod Length(Notes)],
        Date - 20 + t + I * 0.25]);
      Inc(c);
    end;
  FComments.First;

  FCustomersSource := NewDemoSource(Self, FCustomers);

  // the data grid: tables that follow the customers (MasterSource), the tickets with their comments
  FGridTickets := NewDemoDataSet(Self);
  FGridTickets.CloneCursor(FTickets, False, False);
  // the names give the captions of the details (a chip per detail on the rows): Tickets, Comments
  FGridTickets.Name := 'qryTickets';
  FGridTickets.IndexFieldNames := 'CustomerID';
  FGridTickets.MasterSource := FCustomersSource;
  FGridTickets.MasterFields := 'CustomerID';
  FGridTicketsSource := NewDemoSource(Self, FGridTickets);
  FGridComments := NewDemoDataSet(Self);
  FGridComments.CloneCursor(FComments, False, False);
  FGridComments.Name := 'qryComments';
  FGridComments.IndexFieldNames := 'TicketID';
  FGridComments.MasterSource := FGridTicketsSource;
  FGridComments.MasterFields := 'TicketID';

  SetFields(FCustomers);
  SetFields(FTickets);
  SetFields(FCustomerTickets);
  SetFields(FComments);
  SetFields(FGridTickets);
  SetFields(FGridComments);
  // the tickets of a customer fit the view beside the tree without the date
  FCustomerTickets.FieldByName('Opened').Visible := False;
  FGridComments.FieldByName('CommentID').Visible := False;
  // the number of a ticket next to the button that opens its comments
  FGridTickets.FieldByName('TicketID').DisplayWidth := 8;

  FTicketsSource := NewDemoSource(Self, FTickets);
  FCustomerTicketsSource := NewDemoSource(Self, FCustomerTickets);
  FCommentsSource := NewDemoSource(Self, FComments);
end;

{ the captions a reader sees in a form, a card and a column header, and the widths of the columns: a column is as
  wide as the DisplayWidth of its field, and the size of a text field is more than its texts need }
procedure TForm1.SetFields(ADataSet: TDataSet);
const
  Names: array[0..14] of string = ('CustomerID', 'TicketID', 'CommentID', 'Company', 'City', 'Title', 'Status',
    'Priority', 'Agent', 'Author', 'Comment', 'Posted', 'Country', 'Active', 'Since');
  Labels: array[0..14] of string = ('Customer no.', 'Ticket', 'Comment no.', '', '', '', '', '', '', '', '', '', '',
    '', 'Customer since');
  // the columns of a customer no wider than their texts: the room right of the last column is for the section chips
  Widths: array[0..14] of Integer = (6, 5, 6, 18, 9, 18, 9, 6, 10, 10, 34, 10, 10, 5, 10);
var
  I: Integer;
  f: TField;
begin
  for I := 0 to High(Names) do
  begin
    f := ADataSet.FindField(Names[I]);
    if not Assigned(f) then
      Continue;

    if Labels[I] <> '' then
      f.DisplayLabel := Labels[I];
    f.DisplayWidth := Widths[I];
    if f is TDateTimeField then
      TDateTimeField(f).DisplayFormat := FormatSettings.ShortDateFormat;
  end;
end;

procedure TForm1.ConfigureMasters;
var
  I: Integer;
begin
  Tree.DataOptions.KeyField := 'CustomerID';
  Tree.DataOptions.TextField := 'Company';
  Tree.DataOptions.ExpandLevel := 1;
  with Tree.DataOptions.Levels.Add do
  begin
    DataSource := FTicketsSource;
    KeyField := 'TicketID';
    MasterKeyField := 'CustomerID';
    TextField := 'Title';
  end;
  Tree.DataSource := FCustomersSource;

  Board.DataOptions.KeyField := 'TicketID';
  Board.DataOptions.ColumnField := 'Status';
  Board.DataOptions.TitleField := 'Title';
  Board.DataOptions.TextField := 'Agent';
  Board.DataSource := FTicketsSource;

  AgentList.BeginUpdate;
  try
    AgentList.Items.Clear;
    for I := 0 to High(Agents) do
      AgentList.Items.Add.Text := Agents[I];
  finally
    AgentList.EndUpdate;
  end;

  { the details of a customer in the rows of the grid, its columns under two captions }
  CustomerGrid.DataOptions.NewRowLine := False;
  { the room right of the columns goes to the last one: the chips of the sections are drawn there }
  CustomerGrid.DataOptions.ColumnStretch := gdcsLastColumn;
  CustomerGrid.DataSource := FCustomersSource;
  CustomerGrid.MasterDetail.DetailHeight := Px(380);
  CustomerGrid.ColumnGroups.Add('Customer', ['CustomerID', 'Company', 'Active']);
  CustomerGrid.ColumnGroups.Add('Location', ['City', 'Country']);
end;

{ what Data > Details sets at design time: the target, the detail table and its link field }
procedure TForm1.LinkMasters;
begin
  Tree.MasterDetail.DataSource := FCustomerTicketsSource;
  Tree.MasterDetail.DetailFields := 'CustomerID';
  Tree.MasterDetail.Target := DetailView;
  Tree.DataOptions.Levels[0].MasterDetail.DataSource := FCommentsSource;
  Tree.DataOptions.Levels[0].MasterDetail.DetailFields := 'TicketID';
  Tree.DataOptions.Levels[0].MasterDetail.Target := DetailView;

  Board.MasterDetail.DataSource := FCommentsSource;
  Board.MasterDetail.DetailFields := 'TicketID';
  Board.MasterDetail.Target := DetailView;

  AgentList.MasterDetail.Target := DetailView;
end;

function TForm1.MasterControl(AMaster: TDemoMaster): TControl;
begin
  case AMaster of
    dmGrid: Result := CustomerGrid;
    dmBoard: Result := Board;
    dmAgents: Result := AgentList;
  else
    Result := Tree;
  end;
end;

function TForm1.MasterSettings(AMaster: TDemoMaster): TTMSFNCMasterDetail;
begin
  case AMaster of
    dmGrid: Result := CustomerGrid.MasterDetail;
    dmBoard: Result := Board.MasterDetail;
    dmAgents: Result := AgentList.MasterDetail;
  else
    Result := Tree.MasterDetail;
  end;
end;

procedure TForm1.PlaceDetail(AWhere: TDemoWhere);
var
  show: Boolean;
begin
  DetailView.DrillBack;
  { the grid shows the details in its rows, the tree under its nodes: no view beside them; a board or a list has no
    rows for a detail: the view beside it }
  show := (AWhere <> dwInPlace) and (FMaster <> dmGrid) and not ((AWhere = dwInline) and (FMaster = dmCustomers));
  RightHost.Visible := show and (AWhere <> dwBelow);
  RightSplitter.Visible := RightHost.Visible;
  BottomHost.Visible := show and (AWhere = dwBelow);
  BottomSplitter.Visible := BottomHost.Visible;
  { one view: it moves to the host that is shown }
  if BottomHost.Visible then
    DetailView.Parent := BottomHost
  else
    DetailView.Parent := RightHost;
  DetailView.Visible := show;
end;

procedure TForm1.ShowMaster(AMaster: TDemoMaster);
var
  m: TDemoMaster;
begin
  DetailView.DrillBack;
  FMaster := AMaster;
  for m := Low(TDemoMaster) to High(TDemoMaster) do
  begin
    MasterControl(m).Visible := m = AMaster;
  end;

  // one master at a time feeds the view; the grid shows its details itself
  Tree.MasterDetail.Enabled := AMaster = dmCustomers;
  Tree.DataOptions.Levels[0].MasterDetail.Enabled := AMaster = dmCustomers;
  Board.MasterDetail.Enabled := AMaster = dmBoard;
  AgentList.MasterDetail.Enabled := AMaster = dmAgents;
  CustomerGrid.MasterDetail.Enabled := AMaster = dmGrid;
  if (AMaster = dmAgents) and (AgentList.ItemIndex < 0) then
    AgentList.ItemIndex := 0;

  PlaceDetail(FWhere);
  ApplySettings;
end;

{ the sections of a detail: the records (shown as the radio buttons say) and the record itself as a form that is
  edited in place; an agent has the open and the done tickets, filled in OnGetDetailData (ATab is the section) }
procedure TForm1.SetSections(AMaster: TDemoMaster; ASettings: TTMSFNCMasterDetail; ATemplate: TTMSFNCMasterDetailTemplate;
  const ARecords: string);
var
  s: TTMSFNCMasterDetailSection;
begin
  ASettings.Sections.BeginUpdate;
  try
    ASettings.Sections.Clear;
    if (BarModeSeg.ItemIndex <= 0) then
      Exit;

    if AMaster = dmAgents then
    begin
      s := ASettings.Sections.Add;
      s.Text := 'Open';
      s.Content := mdscCustom;
      s := ASettings.Sections.Add;
      s.Text := 'Done';
      s.Content := mdscCustom;
      Exit;
    end;

    s := ASettings.Sections.Add;
    s.Text := ARecords;
    if ATemplate <> mdtTabs then
      s.Template := ATemplate;
    s := ASettings.Sections.Add;
    s.Text := 'Details';
    s.Content := mdscMasterRecord;
  finally
    ASettings.Sections.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
const
  Templates: array[0..3] of TTMSFNCMasterDetailTemplate = (mdtGrid, mdtForm, mdtCards, mdtTabs);
  Modes: array[0..3] of TTMSFNCMasterDetailSectionBarMode = (mdbmTabs, mdbmTabs, mdbmStack, mdbmList);
var
  m: TDemoMaster;
  md: TTMSFNCMasterDetail;
  s: string;
  t: Integer;
begin
  t := FTemplate;
  for m := Low(TDemoMaster) to High(TDemoMaster) do
  begin
    md := MasterSettings(m);
    md.BeginUpdate;
    try
      md.Template := Templates[t];
      md.ToolBar.Visible := ToolBarCheck.Checked;
      // Add adds a ticket or a comment (OnAddRecord); the tickets of an agent are a list to read
      md.ToolBar.ShowAddButton := m <> dmAgents;
      md.Cards.TitleField := 'Title';
      md.AllowEdit := EditingCheck.Checked;
      md.SectionBar.Mode := Modes[Max(0, BarModeSeg.ItemIndex)];
      md.OnGetSectionBadge := GetSectionBadge;
      // the grid: a chip per section on every customer, and a button in the tool bar that opens the detail in place
      // of the list and back
      md.SectionChips := m = dmGrid;
      md.ToolBar.ShowPlacementSwitch := m = dmGrid;
      // cards: the roles of the fields (title, status badge, note), Enter opens the form of a card in place, Esc folds
      // it; in the rows of the grid one row of cards that scrolls sideways; Arrange fields in the tool bar
      md.Cards.EditMode := mdceInPlace;
      if m = dmGrid then
        md.Cards.Flow := mdcfStrip
      else
        md.Cards.Flow := mdcfGrid;
      md.ToolBar.ShowArrangeButton := True;
      if m = dmGrid then
        md.Placement := mdpInline
      else if FWhere = dwInPlace then
        md.Placement := mdpDrillDown
      else if (FWhere = dwInline) and (m = dmCustomers) then
        md.Placement := mdpInline
      else
        md.Placement := mdpTarget;
      // under the nodes of the tree: no target, a chip per section on each node
      if m = dmCustomers then
        ShowUnderNodes(Tree.MasterDetail);
      if m = dmBoard then
        SetSections(m, md, Templates[t], 'Comments')
      else
        SetSections(m, md, Templates[t], 'Tickets');
    finally
      md.EndUpdate;
    end;
  end;
  md := Tree.DataOptions.Levels[0].MasterDetail;
  md.BeginUpdate;
  try
    md.Template := Tree.MasterDetail.Template;
    md.ToolBar.Visible := ToolBarCheck.Checked;
    md.Cards.TitleField := 'Author';
    md.AllowEdit := EditingCheck.Checked;
    md.Placement := Tree.MasterDetail.Placement;
    md.SectionBar.Mode := Tree.MasterDetail.SectionBar.Mode;
    ShowUnderNodes(Tree.DataOptions.Levels[0].MasterDetail);
    SetSections(dmCustomers, md, Templates[t], 'Comments');
  finally
    md.EndUpdate;
  end;

  Board.MasterDetail.Cards.TitleField := 'Author';

  { what to do now, in a line }
  case FMaster of
    dmGrid: s := 'Click a chip or drag a caption.';
    dmBoard: s := 'Pick a card: its comments show.';
    dmAgents: s := 'Pick an agent: tickets come from code.';
  else if FWhere = dwInline then
    s := TTMSFNCUtils.PlatformShortcutText('Ctrl+Enter or a chip opens a detail.')
  else
    s := 'Pick a customer, then a ticket.';
  end;
  ShowLastAction(s);
end;

{ the detail of a customer and of a ticket under its node, or in the view }
procedure TForm1.ShowUnderNodes(ASettings: TTMSFNCTreeViewMasterDetail);
begin
  if FWhere = dwInline then
    ASettings.Target := nil
  else
    ASettings.Target := DetailView;
  ASettings.SectionChips := FWhere = dwInline;
  ASettings.DetailHeight := Px(260);
end;

procedure TForm1.MasterChange(Sender: TObject);
var
  m: TDemoMaster;
begin
  for m := Low(TDemoMaster) to High(TDemoMaster) do
    if (Sender = FMasterRadios[m]) and FMasterRadios[m].Checked and (m <> FMaster) then
      ShowMaster(m);
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  w: TDemoWhere;
  I: Integer;
begin
  // the radio button that lost its check tells it too: the one that got it applies the choice
  if (Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked then
    Exit;

  for I := 0 to High(FTemplateRadios) do
    if Sender = FTemplateRadios[I] then
      FTemplate := I;

  w := TDemoWhere(Max(0, WhereSeg.ItemIndex));
  if w <> FWhere then
  begin
    FWhere := w;
    PlaceDetail(w);
  end;
  ApplySettings;
end;

{ the badge of the tickets of a customer: the tickets that are not done, in the warning colour; all done in the
  success colour }
procedure TForm1.GetSectionBadge(Sender: TObject; ASection: TTMSFNCMasterDetailSection; ADataSet: TDataSet; ACount: Integer;
  var AText: string; var AState: TTMSFNCMasterDetailBadgeState);
var
  bm: TBookmark;
  n: Integer;
begin
  if not Assigned(ADataSet) or not ADataSet.Active or (ADataSet.FindField('Status') = nil) or (ACount <= 0) then
    Exit;

  n := 0;
  bm := ADataSet.GetBookmark;
  ADataSet.DisableControls;
  try
    ADataSet.First;
    while not ADataSet.Eof do
    begin
      if ADataSet.FieldByName('Status').AsString <> 'Done' then
        Inc(n);
      ADataSet.Next;
    end;
    if ADataSet.BookmarkValid(bm) then
      ADataSet.GotoBookmark(bm);
  finally
    ADataSet.FreeBookmark(bm);
    ADataSet.EnableControls;
  end;

  if n > 0 then
  begin
    AText := Format('%d open', [n]);
    AState := mdbsWarning;
  end
  else
  begin
    AText := 'done';
    AState := mdbsSuccess;
  end;
end;

{ the number of tickets of an agent that are done, or that are not }
function TForm1.AgentTickets(const AAgent: string; ADone: Boolean): Integer;
var
  bm: TBookmark;
begin
  Result := 0;
  bm := FTickets.GetBookmark;
  FTickets.DisableControls;
  try
    FTickets.First;
    while not FTickets.Eof do
    begin
      if (FTickets.FieldByName('Agent').AsString = AAgent) and ((FTickets.FieldByName('Status').AsString = 'Done') = ADone) then
        Inc(Result);
      FTickets.Next;
    end;
  finally
    FTickets.GotoBookmark(bm);
    FTickets.FreeBookmark(bm);
    FTickets.EnableControls;
  end;
end;

{ the tickets of the selected agent: a header row, then a row per ticket; the open ones, or with the tabs the done
  ones on the second tab. The form of an agent gets two lines more }
procedure TForm1.ViewGetDetailData(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
  ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
var
  agent: string;
  r: Integer;
  bm: TBookmark;
  done: Boolean;
begin
  if (FMaster <> dmAgents) or (AgentList.ItemIndex < 0) then
    Exit;

  agent := AgentList.Items[AgentList.ItemIndex].Text;
  if (AgentList.MasterDetail.Template = mdtForm) and (AgentList.MasterDetail.Sections.Count = 0) then
  begin
    // the form of an item has a line per field of the item: its text, called Agent here
    r := ADetail.RowCount;
    if r > 0 then
      ADetail.Cells[0, 0] := 'Agent';
    ADetail.RowCount := r + 2;
    ADetail.Cells[0, r] := 'Open tickets';
    ADetail.Cells[1, r] := AgentTickets(agent, False);
    ADetail.Cells[0, r + 1] := 'Done';
    ADetail.Cells[1, r + 1] := AgentTickets(agent, True);
    Exit;
  end;

  // with sections ATab is the section (Open, Done); the tabs template without sections has the same two
  done := ((AgentList.MasterDetail.Sections.Count > 0) or (AgentList.MasterDetail.Template = mdtTabs)) and (ATab = 1);
  ADetail.ColumnCount := 4;
  ADetail.RowCount := 1;
  ADetail.Cells[0, 0] := 'Ticket';
  ADetail.Cells[1, 0] := 'Title';
  ADetail.Cells[2, 0] := 'Status';
  ADetail.Cells[3, 0] := 'Priority';
  // the widths of the columns to each other: the view gives them its room
  ADetail.ColumnWidths[0] := 60;
  ADetail.ColumnWidths[1] := 190;
  ADetail.ColumnWidths[2] := 100;
  ADetail.ColumnWidths[3] := 80;

  bm := FTickets.GetBookmark;
  FTickets.DisableControls;
  try
    r := 1;
    FTickets.First;
    while not FTickets.Eof do
    begin
      if (FTickets.FieldByName('Agent').AsString = agent) and ((FTickets.FieldByName('Status').AsString = 'Done') = done) then
      begin
        ADetail.RowCount := r + 1;
        ADetail.Cells[0, r] := FTickets.FieldByName('TicketID').AsInteger;
        ADetail.Cells[1, r] := FTickets.FieldByName('Title').AsString;
        ADetail.Cells[2, r] := FTickets.FieldByName('Status').AsString;
        ADetail.Cells[3, r] := FTickets.FieldByName('Priority').AsString;
        Inc(r);
      end;
      FTickets.Next;
    end;
  finally
    FTickets.GotoBookmark(bm);
    FTickets.FreeBookmark(bm);
    FTickets.EnableControls;
  end;
end;

{ the Add button of the tool bar: a ticket for the customer, or a comment for the ticket. The link of the view knows
  the detail table, its link field and the record of the master }
procedure TForm1.ViewAddRecord(Sender: TObject; ADetail: TTMSFNCDataGridRenderer; var AHandled: Boolean);
var
  ds: TDataSet;
  key: Variant;
begin
  if (FMaster = dmAgents) or not Assigned(DetailView.Link) or (DetailView.Link.DataSource = nil) or
    (Length(DetailView.Link.MasterRecord.Keys) = 0) then
    Exit;

  ds := DetailView.Link.DataSource.DataSet;
  key := DetailView.Link.MasterRecord.Keys[0];
  ds.Append;
  ds.FieldByName(DetailView.Link.ActiveDetailFields).Value := key;
  if ds = FComments then
  begin
    ds.FieldByName('CommentID').AsInteger := FComments.RecordCount + 1000;
    ds.FieldByName('Author').AsString := 'You';
    ds.FieldByName('Comment').AsString := 'Added with the Add button.';
    ds.FieldByName('Posted').AsDateTime := Now;
  end
  else
  begin
    ds.FieldByName('TicketID').AsInteger := 101 + FTickets.RecordCount;
    ds.FieldByName('Title').AsString := 'New ticket';
    ds.FieldByName('Status').AsString := Statuses[0];
    ds.FieldByName('Priority').AsString := Priorities[1];
    ds.FieldByName('Agent').AsString := Agents[0];
    ds.FieldByName('Opened').AsDateTime := Date;
  end;
  ds.Post;
  AHandled := True;
end;

end.
