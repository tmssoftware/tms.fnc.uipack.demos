unit UDemo;

{ TMS FNC UI Pack - TreeView Database Adapter

  Page "Self-referencing": one table where every record names its parent (ParentID). The adapter
  (Mode tamSelfReferencing) builds the tree, loads children when a node expands (LoadMode
  tlmOnExpand), writes names edited in place back to the record (taoEdit), moves a record to another
  parent when a node is dropped onto another node (taoReparent) and keeps the selected node and the
  current record in sync (taoSyncSelection).
  Page "Levels": two linked tables, departments and their employees (Mode tamLevels).

  The trees and the adapters are set up in the designer; the data lives in in-memory datasets created
  in code: TFDMemTable (FMX, VCL) and TWebClientDataSet (WEB). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCHTMLText,
  VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCTabSet, VCL.TMSFNCTreeViewBase, VCL.TMSFNCTreeViewData,
  VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView, VCL.TMSFNCTreeViewDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCHTMLText,
  FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCTabSet, FMX.TMSFNCTreeViewBase, FMX.TMSFNCTreeViewData,
  FMX.TMSFNCCustomTreeView, FMX.TMSFNCTreeView, FMX.TMSFNCTreeViewDatabaseAdapter,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, DB, WEBLib.DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCButton, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCTabSet,
  WEBLib.TMSFNCTreeViewBase, WEBLib.TMSFNCTreeViewData, WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCTreeView,
  WEBLib.TMSFNCTreeViewDatabaseAdapter,
  {$ENDIF}
  UDemoFrame;

type
  {$IFDEF WEBLIB}
  TDemoDataSet = TWebClientDataSet;
  {$ELSE}
  TDemoDataSet = TFDMemTable;
  {$ENDIF}

  TForm1 = class(TDemoFrameForm)
    TreeCaption: TTMSFNCHTMLText;
    LazyCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    DragCheck: TTMSFNCCheckBox;
    RecordsCaption: TTMSFNCHTMLText;
    AddChildButton: TTMSFNCButton;
    AddRootButton: TTMSFNCButton;
    DeleteButton: TTMSFNCButton;
    CurrentCaption: TTMSFNCHTMLText;
    CurrentText: TTMSFNCHTMLText;
    RecordsNote: TTMSFNCHTMLText;
    PageTabs: TTMSFNCTabSet;
    UnitsTree: TTMSFNCTreeView;
    LevelsTree: TTMSFNCTreeView;
    UnitsAdapter: TTMSFNCTreeViewDatabaseAdapter;
    LevelsAdapter: TTMSFNCTreeViewDatabaseAdapter;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure AddChildButtonClick(Sender: TObject);
    procedure AddRootButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure PageTabsChangeTab(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
    procedure AdapterNodeToFields(Sender: TObject; ANode: TTMSFNCTreeViewNode; ALevel: Integer; AFields: TFields);
  private
    FNextID: Integer;
    FUnits: TDemoDataSet;
    function NewDataSet(const AFields: array of string): TDemoDataSet;
    function NewSource(ADataSet: TDataSet): TDataSource;
    procedure AddRecord(ADataSet: TDataSet; const AKeys: array of Integer; const AName: string);
    procedure CreateData;
    function ActiveAdapter: TTMSFNCTreeViewDatabaseAdapter;
    procedure ApplyTo(AAdapter: TTMSFNCTreeViewDatabaseAdapter; ATree: TTMSFNCTreeView);
    procedure ApplySettings;
    procedure UnitsDataChange(Sender: TObject; Field: TField);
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

{ data }

function TForm1.NewDataSet(const AFields: array of string): TDemoDataSet;
var
  I: Integer;
begin
  { an empty in-memory dataset: integer fields, the last one a name (WEB: opening it creates it) }
  Result := TDemoDataSet.Create(Self);
  for I := 0 to Length(AFields) - 2 do
    Result.FieldDefs.Add(AFields[I], ftInteger);
  Result.FieldDefs.Add(AFields[Length(AFields) - 1], ftString, 40);
  {$IFDEF WEBLIB}
  Result.Active := True;
  {$ELSE}
  Result.CreateDataSet;
  Result.LogChanges := False;
  {$ENDIF}
end;

function TForm1.NewSource(ADataSet: TDataSet): TDataSource;
begin
  {$IFDEF WEBLIB}
  Result := TWebDataSource.Create(Self);
  {$ELSE}
  Result := TDataSource.Create(Self);
  {$ENDIF}
  ADataSet.First;
  Result.DataSet := ADataSet;
end;

procedure TForm1.AddRecord(ADataSet: TDataSet; const AKeys: array of Integer; const AName: string);
var
  I: Integer;
begin
  { the integer fields in their order (0: left empty, a root without a parent), then the name }
  ADataSet.Append;
  for I := 0 to Length(AKeys) - 1 do
    if AKeys[I] <> 0 then
      ADataSet.Fields[I].AsInteger := AKeys[I];
  ADataSet.Fields[Length(AKeys)].AsString := AName;
  ADataSet.Post;
end;

procedure TForm1.CreateData;
const
  { ID, parent ID (0: a root), name }
  Units: array[0..24] of string = ('TMS Software', 'Development', 'FNC components', 'UI Pack', 'Core', 'Cloud Pack',
    'Maps', 'VCL components', 'Grid', 'Planner', 'WEB Core', 'Compiler', 'Component library', 'Sales', 'Europe',
    'Americas', 'Asia Pacific', 'Support', 'Helpdesk', 'Forum', 'Documentation', 'Partners', 'Resellers',
    'Consultants', 'Training centres');
  UnitParents: array[0..24] of Integer = (0, 1, 2, 3, 3, 3, 3, 2, 8, 8, 2, 11, 11, 1, 14, 14, 14, 1, 18, 18, 18,
    0, 22, 22, 22);
  Departments: array[0..3] of string = ('Development', 'Sales', 'Support', 'Marketing');
  Employees: array[0..11] of string = ('Ann Becker', 'Bruno Costa', 'Chen Wei', 'Dana Ilic', 'Emil Novak',
    'Fatima Haddad', 'Gert Jansen', 'Hana Sato', 'Ivo Peeters', 'Jade Moreau', 'Karim Aziz', 'Lena Vogel');
var
  ds: TDemoDataSet;
  I: Integer;
begin
  { a self-referencing table: every unit names its parent; roots have no parent }
  FUnits := NewDataSet(['ID', 'ParentID', 'Name']);
  for I := 0 to Length(Units) - 1 do
    AddRecord(FUnits, [I + 1, UnitParents[I]], Units[I]);
  FNextID := 100;
  UnitsAdapter.DataSource := NewSource(FUnits);
  UnitsAdapter.DataSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}UnitsDataChange;

  { two linked tables: departments (level 0) and their employees (level 1, DeptID) }
  ds := NewDataSet(['ID', 'Name']);
  for I := 0 to Length(Departments) - 1 do
    AddRecord(ds, [I + 1], Departments[I]);
  LevelsAdapter.DataSource := NewSource(ds);
  ds := NewDataSet(['ID', 'DeptID', 'Name']);
  for I := 0 to Length(Employees) - 1 do
    AddRecord(ds, [101 + I, I mod Length(Departments) + 1], Employees[I]);
  LevelsAdapter.Levels[0].DataSource := NewSource(ds);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  ApplySettings;
  UnitsAdapter.Active := True;
  LevelsAdapter.Active := True;
  UnitsDataChange(nil, nil);
end;

{ settings }

function TForm1.ActiveAdapter: TTMSFNCTreeViewDatabaseAdapter;
begin
  if PageTabs.ActiveTabIndex = 0 then
    Result := UnitsAdapter
  else
    Result := LevelsAdapter;
end;

procedure TForm1.ApplyTo(AAdapter: TTMSFNCTreeViewDatabaseAdapter; ATree: TTMSFNCTreeView);
var
  o: TTMSFNCTreeViewDatabaseAdapterOptions;
begin
  if LazyCheck.Checked then
    AAdapter.LoadMode := tlmOnExpand
  else
    AAdapter.LoadMode := tlmAll;
  o := [taoSyncSelection, taoInsert, taoDelete];
  if EditCheck.Checked then
    Include(o, taoEdit);
  if DragCheck.Checked then
    Include(o, taoReparent);
  AAdapter.Options := o;
  ATree.Interaction.ReadOnly := not EditCheck.Checked;
  { the in-place editor of the column; the adapter writes the edited text to the field (taoEdit) }
  if EditCheck.Checked then
    ATree.Columns[0].EditorType := tcetEdit
  else
    ATree.Columns[0].EditorType := tcetNone;
  if DragCheck.Checked then
    ATree.Interaction.DragDropMode := tdmMove
  else
    ATree.Interaction.DragDropMode := tdmNone;
end;

procedure TForm1.ApplySettings;
begin
  ApplyTo(UnitsAdapter, UnitsTree);
  ApplyTo(LevelsAdapter, LevelsTree);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.PageTabsChangeTab(Sender: TObject; APreviousTabIndex, ACurrentTabIndex: Integer);
begin
  UnitsTree.Visible := ACurrentTabIndex = 0;
  LevelsTree.Visible := ACurrentTabIndex = 1;
  ShowLastAction('Page: ' + PageTabs.Tabs[ACurrentTabIndex].Text);
end;

{ records }

procedure TForm1.AdapterNodeToFields(Sender: TObject; ANode: TTMSFNCTreeViewNode; ALevel: Integer; AFields: TFields);
begin
  { a record added with AddRecord (ANode is nil): give it a key and a name }
  if not Assigned(ANode) and (AFields.DataSet.State = dsInsert) then
  begin
    Inc(FNextID);
    AFields.FieldByName('ID').AsInteger := FNextID;
    AFields.FieldByName('Name').AsString := 'New item ' + IntToStr(FNextID);
  end;
end;

procedure TForm1.AddChildButtonClick(Sender: TObject);
var
  n: TTMSFNCTreeViewNode;
begin
  n := ActiveAdapter.TreeView.SelectedNode;
  if not Assigned(n) then
  begin
    ShowLastAction('Add child: select a node first');
    Exit;
  end;
  n := ActiveAdapter.AddRecord(n);
  if Assigned(n) then
  begin
    ActiveAdapter.TreeView.SelectNode(n);
    ShowLastAction('Added a child record');
  end;
end;

procedure TForm1.AddRootButtonClick(Sender: TObject);
var
  n: TTMSFNCTreeViewNode;
begin
  n := ActiveAdapter.AddRecord(nil);
  if Assigned(n) then
  begin
    ActiveAdapter.TreeView.SelectNode(n);
    ShowLastAction('Added a root record');
  end;
end;

procedure TForm1.DeleteButtonClick(Sender: TObject);
begin
  if not Assigned(ActiveAdapter.TreeView.SelectedNode) then
  begin
    ShowLastAction('Delete: select a node first');
    Exit;
  end;
  ActiveAdapter.DeleteRecord(ActiveAdapter.TreeView.SelectedNode);
  ShowLastAction('Deleted the record');
end;

procedure TForm1.UnitsDataChange(Sender: TObject; Field: TField);
var
  s: string;
begin
  if not Assigned(FUnits) or not FUnits.Active then
    Exit;
  if FUnits.IsEmpty then
    s := 'No records'
  else
  begin
    s := '<b>' + FUnits.FieldByName('Name').AsString + '</b><br>ID ' + FUnits.FieldByName('ID').AsString;
    if FUnits.FieldByName('ParentID').IsNull then
      s := s + ', a root'
    else
      s := s + ', parent ' + FUnits.FieldByName('ParentID').AsString;
  end;
  CurrentText.Text := s;
end;

end.
