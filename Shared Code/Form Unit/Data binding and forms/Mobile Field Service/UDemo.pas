unit UDemo;

{ TMS FNC UI Pack - Mobile Field Service

  The phone app of a service technician, shown in a device frame whose width you switch (phone, tablet, full width).
  Jobs: a data grid with the Mobile preset of Quick setup applied in code (44 px rows, touch scrolling, finger-sized
  click and sizing margins, single-row selection); the columns with a HidePriority leave the grid one by one when it
  gets narrow, and a job opens its tasks under the row or, on a phone (DrillDown.Width), in place of the list with a
  breadcrumb back. Customers: a tree view with 44 px nodes and a breadcrumb that follows the selected node. Parts: a
  list box with 44 px items and a search edit. On Android and iOS the app fills the screen without the frame. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.ExtCtrls, Winapi.Windows,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCLooks, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCTreeViewData,
  VCL.TMSFNCCustomTreeView, VCL.TMSFNCMasterDetail,
  VCL.TMSFNCHTMLText, VCL.TMSFNCRadioButton, VCL.TMSFNCCheckBox, VCL.TMSFNCPanel, VCL.TMSFNCSegmentedControl, VCL.TMSFNCDataGrid, VCL.TMSFNCBreadcrumb, VCL.TMSFNCTreeView, VCL.TMSFNCEdit, VCL.TMSFNCListBox,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCLooks, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCTreeViewData,
  FMX.TMSFNCCustomTreeView, FMX.TMSFNCMasterDetail,
  FMX.TMSFNCHTMLText, FMX.TMSFNCRadioButton, FMX.TMSFNCCheckBox, FMX.TMSFNCPanel, FMX.TMSFNCSegmentedControl, FMX.TMSFNCDataGrid, FMX.TMSFNCBreadcrumb, FMX.TMSFNCTreeView, FMX.TMSFNCEdit, FMX.TMSFNCListBox,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCLooks, WEBLib.TMSFNCDataGridRenderer,
  WEBLib.TMSFNCTreeViewData, WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCMasterDetail,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCPanel, WEBLib.TMSFNCSegmentedControl, WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCBreadcrumb, WEBLib.TMSFNCTreeView, WEBLib.TMSFNCEdit, WEBLib.TMSFNCListBox,
  {$ENDIF}
  UDemoFrame;

type
  TDemoDevice = (ddPhone, ddTablet, ddFull);
  TAppPage = (apJobs, apCustomers, apParts);

  TJob = record
    Slot, Number, Customer, Address, Kind, Technician, Status: string;
    Minutes: Integer;
  end;

  TForm1 = class(TDemoFrameForm)
    DeviceCaption: TTMSFNCHTMLText;
    PhoneRadio: TTMSFNCRadioButton;
    TabletRadio: TTMSFNCRadioButton;
    FullRadio: TTMSFNCRadioButton;
    TouchCaption: TTMSFNCHTMLText;
    PresetCheck: TTMSFNCCheckBox;
    HideCheck: TTMSFNCCheckBox;
    DrillCheck: TTMSFNCCheckBox;
    HelpText: TTMSFNCHTMLText;
    DeviceFrame: TTMSFNCPanel;
    AppBar: TTMSFNCPanel;
    AppTitle: TTMSFNCHTMLText;
    Pages: TTMSFNCSegmentedControl;
    JobsPage: TTMSFNCPanel;
    JobsGrid: TTMSFNCDataGrid;
    CustomersPage: TTMSFNCPanel;
    Path: TTMSFNCBreadcrumb;
    Tree: TTMSFNCTreeView;
    PartsPage: TTMSFNCPanel;
    Search: TTMSFNCEdit;
    PartsList: TTMSFNCListBox;
    PathTimer: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PageChange(Sender: TObject);
    procedure SearchChange(Sender: TObject);
    procedure TreeSelect(Sender: TObject; ANode: TTMSFNCTreeViewVirtualNode);
    procedure PathClick(Sender: TObject; AIndex: Integer);
    procedure PathTimerTimer(Sender: TObject);
    procedure JobDblClick(Sender: TObject; AColumn, ARow: Integer);
    procedure GetJobTasks(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
      ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
  private
    FPageHosts: array[TAppPage] of TTMSFNCPanel;
    FDevice: TDemoDevice;
    FPathIndex: Integer;
    procedure FillJobs;
    procedure FillCustomers;
    procedure FillParts;
    procedure ApplySettings;
    procedure LayoutFrame;
    procedure UpdatePath;
    function IsMobilePlatform: Boolean;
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
{$IFDEF WEBLIB}
{$R *.dfm}
{$ENDIF}

const
  DeviceWidths: array[TDemoDevice] of Integer = (390, 768, 0);
  { a phone narrower than this opens a job in place of the list }
  PhoneWidth = 520;
  Jobs: array[0..8] of TJob = (
    (Slot: '08:00'; Number: 'J-2041'; Customer: 'Larkhaven Bakery'; Address: 'Market Street 12'; Kind: 'Oven service';
      Technician: 'Ava Lindqvist'; Status: 'Done'; Minutes: 45),
    (Slot: '09:15'; Number: 'J-2042'; Customer: 'Harbor Dental'; Address: 'Quay 3, unit 7'; Kind: 'Compressor repair';
      Technician: 'Ava Lindqvist'; Status: 'Done'; Minutes: 60),
    (Slot: '10:30'; Number: 'J-2043'; Customer: 'Bluebell Hotel'; Address: 'Station Road 88'; Kind: 'Boiler inspection';
      Technician: 'Ravi Menon'; Status: 'On site'; Minutes: 90),
    (Slot: '11:45'; Number: 'J-2044'; Customer: 'City Library'; Address: 'Grand Place 1'; Kind: 'Lift check';
      Technician: 'Ravi Menon'; Status: 'Travelling'; Minutes: 30),
    (Slot: '13:00'; Number: 'J-2045'; Customer: 'Oak & Ivy'; Address: 'Linden Lane 5'; Kind: 'Cooling unit';
      Technician: 'Ava Lindqvist'; Status: 'Planned'; Minutes: 75),
    (Slot: '14:15'; Number: 'J-2046'; Customer: 'Greenleaf School'; Address: 'Park Avenue 40'; Kind: 'Heat pump';
      Technician: 'Sam Okafor'; Status: 'Planned'; Minutes: 60),
    (Slot: '15:30'; Number: 'J-2047'; Customer: 'Riverside Clinic'; Address: 'Bridge Street 9'; Kind: 'Ventilation';
      Technician: 'Sam Okafor'; Status: 'Delayed'; Minutes: 45),
    (Slot: '16:30'; Number: 'J-2048'; Customer: 'Sunrise Gym'; Address: 'Dock Road 21'; Kind: 'Water heater';
      Technician: 'Ravi Menon'; Status: 'Planned'; Minutes: 30),
    (Slot: '17:15'; Number: 'J-2049'; Customer: 'Corner Pharmacy'; Address: 'Main Street 77'; Kind: 'Fridge alarm';
      Technician: 'Ava Lindqvist'; Status: 'Planned'; Minutes: 20));
  Tasks: array[0..4] of string = ('Check the safety switch', 'Clean the filters', 'Measure the pressure',
    'Replace worn seals', 'Test run and sign off');
  Regions: array[0..2] of string = ('North', 'Centre', 'Harbour');
  Parts: array[0..11] of string = ('Air filter F7', 'Ball valve 15 mm', 'Boiler pump', 'Capacitor 35 uF',
    'Door seal 60 cm', 'Expansion vessel 8 L', 'Fan motor 120 W', 'Flue gasket', 'Pressure sensor',
    'Relay 24 V', 'Thermostat dial', 'Water filter cartridge');
  Stock: array[0..11] of Integer = (14, 30, 2, 9, 0, 3, 5, 22, 7, 40, 11, 6);
  { the job columns that leave first on a narrow screen: the highest number; 0 stays }
  Priorities: array[0..6] of Integer = (0, 2, 0, 5, 3, 4, 1);

function StatusHTML(const AStatus: string): string;
var
  c: string;
begin
  if AStatus = 'Done' then
    c := 'var(--success)'
  else if AStatus = 'Delayed' then
    c := 'var(--error)'
  else if (AStatus = 'On site') or (AStatus = 'Travelling') then
    c := 'var(--warning)'
  else
    c := 'var(--text-secondary)';
  Result := '<font color="' + c + '">&#9679;</font> ' + AStatus;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPageHosts[apJobs] := JobsPage;
  FPageHosts[apCustomers] := CustomersPage;
  FPageHosts[apParts] := PartsPage;
  if IsMobilePlatform then
    FDevice := ddFull
  else
    FDevice := ddPhone;
  { on a phone or tablet the app is the whole screen }
  SettingsPanel.Visible := not IsMobilePlatform;
  {$IFDEF FMX}
  Search.TextPrompt := 'Search parts';
  { FMX: OnChange waits for Enter or the focus leaving, the list follows every key }
  Search.OnChangeTracking := SearchChange;
  {$ELSE}
  Search.TextHint := 'Search parts';
  {$ENDIF}
  FillJobs;
  FillCustomers;
  FillParts;
  ApplySettings;
end;

function TForm1.IsMobilePlatform: Boolean;
begin
  Result := False;
  {$IFDEF ANDROID}
  Result := True;
  {$ENDIF}
  {$IFDEF IOS}
  Result := True;
  {$ENDIF}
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

procedure TForm1.FillJobs;
const
  Captions: array[0..6] of string = ('Time', 'Job', 'Customer', 'Address', 'Work', 'Technician', 'Status');
  { the first column also holds the arrow of the job: 64 cut the time to '08:'; time, customer and status fill the
    phone. No stretched column: with Options.Column.Stretching the grid measures every column as DefaultColumnWidth
    for HidePriority, and the columns would not leave when they no longer fit }
  Widths: array[0..6] of Integer = (88, 76, 140, 150, 140, 120, 96);
var
  I, c: Integer;
begin
  JobsGrid.BeginUpdate;
  try
    JobsGrid.ColumnCount := Length(Captions);
    JobsGrid.RowCount := 1 + Length(Jobs);
    for c := 0 to High(Captions) do
    begin
      JobsGrid.Cells[c, 0] := Captions[c];
      JobsGrid.ColumnWidths[c] := Px(Widths[c]);
    end;
    for I := 0 to High(Jobs) do
    begin
      JobsGrid.Cells[0, I + 1] := Jobs[I].Slot;
      JobsGrid.Cells[1, I + 1] := Jobs[I].Number;
      JobsGrid.Cells[2, I + 1] := Jobs[I].Customer;
      JobsGrid.Cells[3, I + 1] := Jobs[I].Address;
      JobsGrid.Cells[4, I + 1] := Jobs[I].Kind;
      JobsGrid.Cells[5, I + 1] := Jobs[I].Technician;
      JobsGrid.Cells[6, I + 1] := StatusHTML(Jobs[I].Status);
    end;
  finally
    JobsGrid.EndUpdate;
  end;
  { a job opens its tasks }
  JobsGrid.MasterDetail.Enabled := True;
  JobsGrid.MasterDetail.Load;
end;

{ a double click (a tap twice) on a job opens it: under the row, or on a phone in place of the list }
procedure TForm1.JobDblClick(Sender: TObject; AColumn, ARow: Integer);
begin
  if JobsGrid.MasterDetail.IsMasterRow(ARow) and not JobsGrid.MasterDetail.IsExpanded(ARow) then
  begin
    JobsGrid.MasterDetail.Expand(ARow);
    ShowLastAction('Opened job ' + JobsGrid.Strings[1, ARow]);
  end;
end;

procedure TForm1.GetJobTasks(Sender: TObject; AMaster: TTMSFNCDataGridRenderer; AMasterRow, ATab: Integer;
  ADetail: TTMSFNCDataGridRenderer; var ANested: Boolean);
var
  I, n, job: Integer;
  number: string;
begin
  { the job of the row by its number: the rows can be sorted }
  number := AMaster.Strings[1, AMasterRow];
  job := 0;
  for I := 0 to High(Jobs) do
    if Jobs[I].Number = number then
      job := I;
  n := 3 + job mod 3;
  ADetail.ColumnCount := 2;
  ADetail.RowCount := 1 + n;
  ADetail.Cells[0, 0] := 'Task';
  ADetail.Cells[1, 0] := 'State';
  for I := 1 to n do
  begin
    ADetail.Cells[0, I] := Tasks[(job + I - 1) mod Length(Tasks)];
    if Jobs[job].Status = 'Done' then
      ADetail.Cells[1, I] := StatusHTML('Done')
    else if (Jobs[job].Status = 'On site') and (I < n) then
      ADetail.Cells[1, I] := StatusHTML('Done')
    else
      ADetail.Cells[1, I] := StatusHTML('Planned');
  end;
  ADetail.ColumnWidths[0] := Px(200);
  ADetail.ColumnWidths[1] := Px(110);
end;

procedure TForm1.FillCustomers;
var
  r, I: Integer;
  region, n: TTMSFNCTreeViewNode;
begin
  Tree.BeginUpdate;
  try
    for r := 0 to High(Regions) do
    begin
      region := Tree.AddNode(nil);
      region.Text[0] := '<b>' + Regions[r] + '</b>';
      for I := 0 to High(Jobs) do
        if I mod Length(Regions) = r then
        begin
          n := Tree.AddNode(region);
          n.Text[0] := Jobs[I].Customer + '<br><font color="var(--text-secondary)">' + Jobs[I].Address + '</font>';
          n.DataInteger := I;
        end;
      region.Expanded := r = 0;
    end;
  finally
    Tree.EndUpdate;
  end;
  UpdatePath;
end;

procedure TForm1.FillParts;
var
  I: Integer;
  it: TTMSFNCListBoxItem;
  s, q: string;
begin
  q := LowerCase(Trim(Search.Text));
  PartsList.BeginUpdate;
  try
    PartsList.Items.Clear;
    for I := 0 to High(Parts) do
      if (q = '') or (Pos(q, LowerCase(Parts[I])) > 0) then
      begin
        it := PartsList.Items.Add;
        if Stock[I] = 0 then
          s := '<font color="var(--error)">out of stock</font>'
        else if Stock[I] < 5 then
          s := '<font color="var(--warning)">' + IntToStr(Stock[I]) + ' in the van</font>'
        else
          s := '<font color="var(--text-secondary)">' + IntToStr(Stock[I]) + ' in the van</font>';
        it.Text := Parts[I] + '&nbsp;&nbsp;' + s;
      end;
  finally
    PartsList.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
var
  rowH, c: Integer;
begin
  if PhoneRadio.Checked then
    FDevice := ddPhone
  else if TabletRadio.Checked then
    FDevice := ddTablet
  else
    FDevice := ddFull;

  { the Mobile preset of Quick setup, applied in code }
  if PresetCheck.Checked then
    rowH := Px(44)
  else
    rowH := Px(30);
  JobsGrid.BeginUpdate;
  try
    JobsGrid.DefaultRowHeight := rowH;
    JobsGrid.Options.Selection.Mode := gsmSingleRow;
    JobsGrid.Options.Sorting.Enabled := True;
    JobsGrid.Options.Banding.Enabled := not PresetCheck.Checked;
    JobsGrid.Options.Mouse.TouchScrolling := PresetCheck.Checked;
    if PresetCheck.Checked then
    begin
      JobsGrid.Options.Mouse.ClickMargin := Px(8);
      JobsGrid.Options.Mouse.ColumnSizeMargin := Px(12);
      JobsGrid.Options.Mouse.RowSizeMargin := Px(12);
    end
    else
    begin
      JobsGrid.Options.Mouse.ClickMargin := Px(2);
      JobsGrid.Options.Mouse.ColumnSizeMargin := Px(6);
      JobsGrid.Options.Mouse.RowSizeMargin := Px(6);
    end;
    for c := 0 to High(Priorities) do
      if HideCheck.Checked then
        JobsGrid.Columns[c].HidePriority := Priorities[c]
      else
        JobsGrid.Columns[c].HidePriority := 0;
    if DrillCheck.Checked then
      JobsGrid.MasterDetail.DrillDown.Width := Px(PhoneWidth)
    else
      JobsGrid.MasterDetail.DrillDown.Width := 0;
  finally
    JobsGrid.EndUpdate;
  end;

  Tree.NodesAppearance.HeightMode := tnhmFixed;
  Tree.NodesAppearance.FixedHeight := rowH;
  Tree.NodesAppearance.ShowLines := not PresetCheck.Checked;
  PartsList.ItemsAppearance.HeightMode := lihmFixed;
  PartsList.ItemsAppearance.FixedHeight := rowH;

  LayoutFrame;
end;

procedure TForm1.LayoutFrame;
var
  w, h, maxW: Integer;
begin
  if not Assigned(PartsList) then
    Exit;
  maxW := Round(DemoContent.Width);
  h := Round(DemoContent.Height);
  if (FDevice = ddFull) or IsMobilePlatform then
    w := maxW
  else
    w := Px(DeviceWidths[FDevice]);
  if w > maxW then
    w := maxW;
  DeviceFrame.SetBounds((maxW - w) div 2, 0, w, h);
end;

procedure TForm1.UpdatePath;
var
  n: TTMSFNCTreeViewNode;
  names: array of string;
  I: Integer;
  s: string;
begin
  Path.BeginUpdate;
  try
    Path.Items.Clear;
    Path.Items.AddItem('Customers');
    n := Tree.SelectedNode;
    SetLength(names, 0);
    while Assigned(n) do
    begin
      s := n.Text[0];
      if Pos('<br>', s) > 0 then
        s := Copy(s, 1, Pos('<br>', s) - 1);
      s := StringReplace(StringReplace(s, '<b>', '', [rfReplaceAll]), '</b>', '', [rfReplaceAll]);
      SetLength(names, Length(names) + 1);
      names[High(names)] := s;
      n := Tree.GetParentNode(n);
    end;
    for I := High(names) downto 0 do
      Path.Items.AddItem(names[I]);
  finally
    Path.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if Assigned(PartsList) then
  begin
    ApplySettings;
    ShowLastAction('Device and touch settings applied');
  end;
end;

procedure TForm1.PageChange(Sender: TObject);
var
  pg: TAppPage;
begin
  if not Assigned(PartsList) then
    Exit;
  for pg := Low(TAppPage) to High(TAppPage) do
    FPageHosts[pg].Visible := Ord(pg) = Pages.ItemIndex;
  ShowLastAction('Opened ' + Pages.Items[Pages.ItemIndex].Text);
end;

procedure TForm1.FormResize(Sender: TObject);
begin
  LayoutFrame;
end;

procedure TForm1.SearchChange(Sender: TObject);
begin
  if Assigned(PartsList) then
    FillParts;
end;

procedure TForm1.TreeSelect(Sender: TObject; ANode: TTMSFNCTreeViewVirtualNode);
begin
  UpdatePath;
end;

procedure TForm1.PathClick(Sender: TObject; AIndex: Integer);
begin
  { the breadcrumb is rebuilt after its click event, not inside it }
  FPathIndex := AIndex;
  PathTimer.Enabled := True;
end;

procedure TForm1.PathTimerTimer(Sender: TObject);
var
  n: TTMSFNCTreeViewNode;
  I, depth: Integer;
begin
  PathTimer.Enabled := False;
  { the segment clicked: 0 is the root, then the region, then the customer }
  n := Tree.SelectedNode;
  depth := Path.Items.Count - 1;
  for I := depth downto FPathIndex + 1 do
    if Assigned(n) then
      n := Tree.GetParentNode(n);
  if FPathIndex = 0 then
  begin
    Tree.UnSelectAllNodes;
    Tree.CollapseAll;
  end
  else if Assigned(n) then
    Tree.SelectedNode := n;
  UpdatePath;
end;

end.
