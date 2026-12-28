unit UDemo;

{ TMS FNC UI Pack - Record as a List

  The object inspector on a data source shows the current record as a list: a row per field, the name of the field at the
  left and its value at the right. A value is edited in place, a date and a yes / no with their own editor, and Enter
  posts it to the table. The grid shows three fields of the same table and picks the record. The events of the inspector
  leave the ID out and keep the days off at their maximum. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataTools, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox,
  VCL.TMSFNCButton, VCL.TMSFNCCustomTreeView, VCL.TMSFNCObjectInspector, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataTools, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox,
  FMX.TMSFNCButton, FMX.TMSFNCCustomTreeView, FMX.TMSFNCObjectInspector, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataTools, WEBLib.TMSFNCPanel, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCButton, WEBLib.TMSFNCCustomTreeView, WEBLib.TMSFNCObjectInspector,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    ListCaption: TTMSFNCHTMLText;
    IDCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    LimitCheck: TTMSFNCCheckBox;
    RecordCaption: TTMSFNCHTMLText;
    RecordRow: TTMSFNCPanel;
    RecordRowLeft: TTMSFNCPanel;
    PriorButton: TTMSFNCButton;
    RecordRowRight: TTMSFNCPanel;
    NextButton: TTMSFNCButton;
    TablePanel: TTMSFNCPanel;
    TableHeader: TTMSFNCPanel;
    TableCaption: TTMSFNCHTMLText;
    TableText: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    FieldsPanel: TTMSFNCPanel;
    FieldsHeader: TTMSFNCPanel;
    FieldsCaption: TTMSFNCHTMLText;
    FieldsText: TTMSFNCHTMLText;
    Inspector: TTMSFNCObjectInspector;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PriorClick(Sender: TObject);
    procedure NextClick(Sender: TObject);
    procedure InspectorReadDBField(Sender: TObject; AField: TField; var ACanRead: Boolean);
    procedure InspectorWriteDBFieldValue(Sender: TObject; AField: TField; var AFieldValue: string; var ACanWrite: Boolean);
  private
    FStaff: TDemoDataSet;
    StaffSource: TDataSource;
    procedure CreateData;
    procedure ShowRecord(Sender: TObject; Field: TField);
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
  StaffCount = 14;
  MaxDaysOff = 30;
  { the names of the fields are the names of the rows }
  IDField = 'ID';
  DaysOffField = 'Days off';

procedure TForm1.FormCreate(Sender: TObject);
begin
  CreateData;
  StaffSource := NewDemoSource(Self, FStaff);
  StaffSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}ShowRecord;
  Grid.DataSource := StaffSource;
  Inspector.DataSource := StaffSource;
  TableText.Text := Format('%d records', [FStaff.RecordCount]);
  ShowRecord(nil, nil);
end;

procedure TForm1.CreateData;
var
  people: TArray<TTMSFNCSampleItem>;
  I: Integer;
begin
  FStaff := NewDemoDataSet(Self);
  FStaff.FieldDefs.Add(IDField, ftInteger);
  FStaff.FieldDefs.Add('Name', ftString, 40);
  FStaff.FieldDefs.Add('Role', ftString, 40);
  FStaff.FieldDefs.Add('Department', ftString, 40);
  FStaff.FieldDefs.Add('Phone', ftString, 20);
  FStaff.FieldDefs.Add('Joined', ftDate);
  FStaff.FieldDefs.Add('Part time', ftBoolean);
  FStaff.FieldDefs.Add(DaysOffField, ftInteger);
  OpenDemoDataSet(FStaff);
  people := TTMSFNCSampleData.Generate(sstPeople, StaffCount);
  for I := 0 to High(people) do
  begin
    FStaff.Append;
    FStaff.FieldByName(IDField).AsInteger := I + 1;
    FStaff.FieldByName('Name').AsString := people[I].Title;
    FStaff.FieldByName('Role').AsString := people[I].Detail;
    FStaff.FieldByName('Department').AsString := people[I].Group;
    FStaff.FieldByName('Phone').AsString := '555-01' + TTMSFNCSampleData.FormatID(I + 1, 2);
    FStaff.FieldByName('Joined').AsDateTime := people[I].Date;
    FStaff.FieldByName('Part time').AsBoolean := I mod 4 = 1;
    FStaff.FieldByName(DaysOffField).AsInteger := 20 + I mod 6;
    FStaff.Post;
  end;
  FStaff.FieldByName(IDField).ReadOnly := True;
  { the grid shows three fields, the list shows them all }
  FStaff.FieldByName(IDField).Visible := False;
  FStaff.FieldByName('Phone').Visible := False;
  FStaff.FieldByName('Joined').Visible := False;
  FStaff.FieldByName('Part time').Visible := False;
  FStaff.FieldByName(DaysOffField).Visible := False;
  FStaff.FieldByName('Name').DisplayWidth := 20;
  FStaff.FieldByName('Role').DisplayWidth := 22;
  FStaff.FieldByName('Department').DisplayWidth := 14;
  FStaff.First;
end;

procedure TForm1.ShowRecord(Sender: TObject; Field: TField);
begin
  FieldsText.Text := Format('%d of %d', [FStaff.RecNo, FStaff.RecordCount]);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Inspector.Interaction.ReadOnly := not EditCheck.Checked;
  if Sender = IDCheck then
    Inspector.RebuildList;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

procedure TForm1.PriorClick(Sender: TObject);
begin
  FStaff.Prior;
  ShowLastAction('Record of ' + FStaff.FieldByName('Name').AsString);
end;

procedure TForm1.NextClick(Sender: TObject);
begin
  FStaff.Next;
  ShowLastAction('Record of ' + FStaff.FieldByName('Name').AsString);
end;

{ asked for every field when the list is made }
procedure TForm1.InspectorReadDBField(Sender: TObject; AField: TField; var ACanRead: Boolean);
begin
  ACanRead := IDCheck.Checked or (AField.FieldName <> IDField);
end;

{ the value that was typed, before it is posted: a text that does not fit the field keeps the value that was there }
procedure TForm1.InspectorWriteDBFieldValue(Sender: TObject; AField: TField; var AFieldValue: string;
  var ACanWrite: Boolean);
var
  days: Integer;
  yes: Boolean;
begin
  case AField.DataType of
    ftInteger:
      begin
        days := StrToIntDef(AFieldValue, AField.AsInteger);
        if LimitCheck.Checked then
          days := Min(days, MaxDaysOff);
        AFieldValue := IntToStr(days);
      end;
    ftBoolean:
      if TryStrToBool(AFieldValue, yes) then
        AFieldValue := BoolToStr(yes, True)
      else
        AFieldValue := AField.AsString;
  end;
  ShowLastAction(AField.FieldName + ' posted: ' + AFieldValue);
end;

end.
