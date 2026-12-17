unit UDemo;

{ TMS FNC UI Pack - Lookup Editor

  Support tickets with an Assignee that is a lookup field: the ticket stores the key of a person, the grid shows the
  name. A data grid column with LookupDetailFields is edited with a text field and a lookup list in the look of the
  drop-downs: type to find, the typed text is marked, every person has a second line (team and city), and a "New ..."
  link adds a person when OnLookupAddNew is assigned. Without LookupDetailFields the column is edited with a combo
  box. The edit below the grid is data-aware too: Lookup.ListSource, ListField and KeyField make it store the key and
  show the name. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCRadioButton, VCL.TMSFNCPanel, VCL.TMSFNCEdit, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCRadioButton, FMX.TMSFNCPanel, FMX.TMSFNCEdit, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCPanel, WEBLib.TMSFNCEdit, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TFDMemTable;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    GridCaption: TTMSFNCHTMLText;
    DetailCheck: TTMSFNCCheckBox;
    NewCheck: TTMSFNCCheckBox;
    EditCaption: TTMSFNCHTMLText;
    StartsRadio: TTMSFNCRadioButton;
    ContainsRadio: TTMSFNCRadioButton;
    HighlightCheck: TTMSFNCCheckBox;
    RecentCheck: TTMSFNCCheckBox;
    TryCaption: TTMSFNCHTMLText;
    TryText: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    EditPanel: TTMSFNCPanel;
    EditTitle: TTMSFNCHTMLText;
    TicketText: TTMSFNCHTMLText;
    AssigneeEdit: TTMSFNCEdit;
    KeyText: TTMSFNCHTMLText;
    EditNote: TTMSFNCHTMLText;
    procedure SettingChange(Sender: TObject);
  protected
    procedure DoShow; override;
  private
    FPeople: TDemoDataSet;
    FPeopleSource: TDataSource;
    FTickets: TDemoDataSet;
    FTicketsSource: TDataSource;
    procedure CreateData;
    procedure AddPerson(const AName, ATeam, ACity: string);
    procedure AddTicket(const ATitle, AStatus: string; AAssignee: Integer);
    procedure TicketChange(Sender: TObject; Field: TField);
    procedure PersonAdd(Sender: TObject; AColumn, ARow: Integer; const AText: string; var AAdded: Boolean);
    function AssigneeColumn: Integer;
    function NewSource(ADataSet: TDataSet): TDataSource;
    procedure ApplySettings;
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
  RecentChoices = 3;

procedure TForm1.DoShow;
begin
  inherited;
  CreateData;
  AssigneeEdit.Lookup.ListSource := FPeopleSource;
  AssigneeEdit.DataSource := FTicketsSource;
  Grid.DataSource := FTicketsSource;
  ApplySettings;
  TicketChange(nil, nil);
end;

function TForm1.NewSource(ADataSet: TDataSet): TDataSource;
begin
  {$IFDEF WEBLIB}
  Result := TWebDataSource.Create(Self);
  {$ELSE}
  Result := TDataSource.Create(Self);
  {$ENDIF}
  Result.DataSet := ADataSet;
end;

{ the datasets are in memory: the demo needs no database }
procedure TForm1.CreateData;
var
  I: Integer;
  assignee: TStringField;
begin
  { the people: the lookup table of the Assignee }
  FPeople := TDemoDataSet.Create(Self);
  FPeople.FieldDefs.Add('PersonID', ftInteger);
  FPeople.FieldDefs.Add('Name', ftString, 30);
  FPeople.FieldDefs.Add('Team', ftString, 20);
  FPeople.FieldDefs.Add('City', ftString, 20);
  {$IFDEF WEBLIB}
  FPeople.Active := True;
  {$ELSE}
  FPeople.CreateDataSet;
  FPeople.LogChanges := False;
  {$ENDIF}
  AddPerson('Maren Vos', 'Platform', 'Ghent');
  AddPerson('Teodor Brandt', 'Platform', 'Graz');
  AddPerson('Ines Marchetti', 'Support', 'Porto');
  AddPerson('Jonas Weber', 'Support', 'Lyon');
  AddPerson('Priya Raman', 'Design', 'Rotterdam');
  AddPerson('Luca Moretti', 'Design', 'Brussels');
  AddPerson('Sofia Haas', 'Data', 'Seattle');
  AddPerson('Emil Dahl', 'Data', 'Austin');
  AddPerson('Noor Hakim', 'Sales', 'Lyon');
  AddPerson('Tomas Novak', 'Sales', 'Graz');
  FPeople.First;
  FPeopleSource := NewSource(FPeople);

  { the tickets: the stored key AssigneeID and a lookup field that shows the name }
  FTickets := TDemoDataSet.Create(Self);
  FTickets.FieldDefs.Add('TicketID', ftInteger);
  FTickets.FieldDefs.Add('Title', ftString, 40);
  FTickets.FieldDefs.Add('Status', ftString, 12);
  FTickets.FieldDefs.Add('AssigneeID', ftInteger);
  { a lookup field needs the stored fields as persistent fields next to it }
  for I := 0 to FTickets.FieldDefs.Count - 1 do
    FTickets.FieldDefs[I].CreateField(FTickets);
  assignee := TStringField.Create(FTickets);
  assignee.FieldName := 'Assignee';
  assignee.FieldKind := fkLookup;
  assignee.Size := 30;
  assignee.KeyFields := 'AssigneeID';
  assignee.LookupDataSet := FPeople;
  assignee.LookupKeyFields := 'PersonID';
  assignee.LookupResultField := 'Name';
  assignee.DataSet := FTickets;
  {$IFDEF WEBLIB}
  FTickets.Active := True;
  {$ELSE}
  FTickets.CreateDataSet;
  FTickets.LogChanges := False;
  {$ENDIF}
  AddTicket('Login page times out', 'Open', 3);
  AddTicket('Invoice PDF misses the logo', 'In progress', 1);
  AddTicket('Search is slow on large lists', 'Open', 2);
  AddTicket('Dark theme: low contrast hint', 'In progress', 5);
  AddTicket('Export to Excel drops dates', 'Open', 7);
  AddTicket('Mobile layout overlaps footer', 'Review', 6);
  AddTicket('Typo in the welcome mail', 'Done', 9);
  AddTicket('Cannot change the time zone', 'Open', 4);
  FTickets.First;
  FTickets.FieldByName('TicketID').DisplayLabel := 'Ticket';
  FTickets.FieldByName('TicketID').ReadOnly := True;
  FTickets.FieldByName('TicketID').DisplayWidth := 6;
  FTickets.FieldByName('Title').DisplayWidth := 32;
  FTickets.FieldByName('Status').DisplayWidth := 12;
  FTickets.FieldByName('Assignee').DisplayWidth := 22;
  FTickets.FieldByName('AssigneeID').Visible := False;
  FTicketsSource := NewSource(FTickets);
  FTicketsSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}TicketChange;
end;

procedure TForm1.AddPerson(const AName, ATeam, ACity: string);
begin
  FPeople.Append;
  FPeople.FieldByName('PersonID').AsInteger := FPeople.RecordCount + 1;
  FPeople.FieldByName('Name').AsString := AName;
  FPeople.FieldByName('Team').AsString := ATeam;
  FPeople.FieldByName('City').AsString := ACity;
  FPeople.Post;
end;

procedure TForm1.AddTicket(const ATitle, AStatus: string; AAssignee: Integer);
begin
  FTickets.Append;
  FTickets.FieldByName('TicketID').AsInteger := 100 + FTickets.RecordCount + 1;
  FTickets.FieldByName('Title').AsString := ATitle;
  FTickets.FieldByName('Status').AsString := AStatus;
  FTickets.FieldByName('AssigneeID').AsInteger := AAssignee;
  FTickets.Post;
end;

{ the ticket under the cursor and the key the ticket stores for its assignee }
procedure TForm1.TicketChange(Sender: TObject; Field: TField);
begin
  if not Assigned(FTickets) or FTickets.IsEmpty then
    Exit;
  TicketText.Text := 'Ticket ' + FTickets.FieldByName('TicketID').AsString + ': ' + FTickets.FieldByName('Title').AsString;
  KeyText.Text := 'Stored in the ticket: AssigneeID ' + FTickets.FieldByName('AssigneeID').AsString;
end;

{ the "New ..." link: the typed text becomes a person, which the list then offers and chooses }
procedure TForm1.PersonAdd(Sender: TObject; AColumn, ARow: Integer; const AText: string; var AAdded: Boolean);
begin
  AddPerson(AText, 'New team', 'Ghent');
  AAdded := True;
  ShowLastAction('New person added: ' + AText);
end;

{ the column of the lookup field is the one with its label as header }
function TForm1.AssigneeColumn: Integer;
begin
  for Result := 0 to Grid.ColumnCount - 1 do
    if Grid.Strings[Result, 0] = 'Assignee' then
      Exit;
  Result := -1;
end;

procedure TForm1.ApplySettings;
var
  c: Integer;
begin
  c := AssigneeColumn;
  if c >= 0 then
  begin
    if DetailCheck.Checked then
      Grid.Columns[c].LookupDetailFields := 'Team;City'
    else
      Grid.Columns[c].LookupDetailFields := '';
  end;
  if NewCheck.Checked then
    Grid.OnLookupAddNew := {$IFDEF WEBLIB}@{$ENDIF}PersonAdd
  else
    Grid.OnLookupAddNew := nil;
  if ContainsRadio.Checked then
    AssigneeEdit.Lookup.MatchMode := elmContains
  else
    AssigneeEdit.Lookup.MatchMode := elmStartsWith;
  AssigneeEdit.Lookup.HighlightMatch := HighlightCheck.Checked;
  if RecentCheck.Checked then
    AssigneeEdit.Lookup.RecentCount := RecentChoices
  else
    AssigneeEdit.Lookup.RecentCount := 0;
end;

{ a radio button that is switched off reports the change too: the one switched on says it }
procedure TForm1.SettingChange(Sender: TObject);
begin
  if (csLoading in ComponentState) or not Assigned(FTickets) then
    Exit;
  ApplySettings;
  if not ((Sender is TTMSFNCRadioButton) and not TTMSFNCRadioButton(Sender).Checked) then
    if Sender is TTMSFNCCheckBox then
      ShowLastAction(TTMSFNCCheckBox(Sender).Text + ': ' + BoolToStr(TTMSFNCCheckBox(Sender).Checked, True))
    else
      ShowLastAction((Sender as TTMSFNCRadioButton).Text);
end;

end.
