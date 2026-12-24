unit UDemo;

{ TMS FNC UI Pack - DataNavigator

  A data navigator and a data grid on one data source. The navigator's buttons follow the state of the dataset:
  First and Prior disable on the first record, Post and Cancel enable while a record is edited, Delete asks
  for a confirmation. Choose which buttons to show, their order and orientation; the grid gets its columns from
  the fields of the dataset and edits the current record in place. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms, Data.DB,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCDataTools,
  VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCPanel, VCL.TMSFNCDataNavigator, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, Data.DB,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCDataTools,
  FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCPanel, FMX.TMSFNCDataNavigator, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms, DB,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataTools,
  WEBLib.TMSFNCHTMLText, WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCRadioButton, WEBLib.TMSFNCPanel, WEBLib.TMSFNCDataNavigator, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame, UDemoData;

type
  TForm1 = class(TDemoFrameForm)
    ButtonsCaption: TTMSFNCHTMLText;
    FirstCheck: TTMSFNCCheckBox;
    PriorCheck: TTMSFNCCheckBox;
    NextCheck: TTMSFNCCheckBox;
    LastCheck: TTMSFNCCheckBox;
    InsertCheck: TTMSFNCCheckBox;
    DeleteCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    PostCheck: TTMSFNCCheckBox;
    CancelCheck: TTMSFNCCheckBox;
    RefreshCheck: TTMSFNCCheckBox;
    OptionsCaption: TTMSFNCHTMLText;
    HorizontalRadio: TTMSFNCRadioButton;
    VerticalRadio: TTMSFNCRadioButton;
    ConfirmCheck: TTMSFNCCheckBox;
    AppendCheck: TTMSFNCCheckBox;
    DatasetCaption: TTMSFNCHTMLText;
    DatasetText: TTMSFNCHTMLText;
    NavHolder: TTMSFNCPanel;
    Navigator: TTMSFNCDataNavigator;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure NavigatorButtonClick(Sender: TObject; AButton: TTMSFNCDataNavigatorButton);
  private
    FOrders: TDemoDataSet;
    FSource: TDataSource;
    FButtonChecks: array[TTMSFNCDataNavigatorButton] of TTMSFNCCheckBox;
    FNextNumber: Integer;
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

const
  ButtonNames: array[TTMSFNCDataNavigatorButton] of string = ('First', 'Prior', 'Next', 'Last', 'Insert', 'Delete',
    'Edit', 'Post', 'Cancel', 'Refresh');

procedure TForm1.FormCreate(Sender: TObject);
begin
  FButtonChecks[dnbFirst] := FirstCheck;
  FButtonChecks[dnbPrior] := PriorCheck;
  FButtonChecks[dnbNext] := NextCheck;
  FButtonChecks[dnbLast] := LastCheck;
  FButtonChecks[dnbInsert] := InsertCheck;
  FButtonChecks[dnbDelete] := DeleteCheck;
  FButtonChecks[dnbEdit] := EditCheck;
  FButtonChecks[dnbPost] := PostCheck;
  FButtonChecks[dnbCancel] := CancelCheck;
  FButtonChecks[dnbRefresh] := RefreshCheck;
  CreateData;
  Navigator.DataSource := FSource;
  Grid.DataSource := FSource;
  ApplySettings;
  DataChange(nil, nil);
end;

procedure TForm1.CreateData;
var
  orders: TArray<TTMSFNCSampleOrder>;
  I: Integer;
begin
  { the sample orders of the Core sample data unit in an in-memory dataset }
  FOrders := NewDemoDataSet(Self);
  FOrders.FieldDefs.Add('Number', ftString, 10);
  FOrders.FieldDefs.Add('Date', ftDate);
  FOrders.FieldDefs.Add('Customer', ftString, 40);
  FOrders.FieldDefs.Add('Total', ftCurrency);
  FOrders.FieldDefs.Add('Status', ftString, 20);
  FOrders.FieldDefs.Add('Progress', ftInteger);
  OpenDemoDataSet(FOrders);
  orders := TTMSFNCSampleData.Orders;
  for I := 0 to High(orders) do
  begin
    FOrders.Append;
    FOrders.FieldByName('Number').AsString := orders[I].Number;
    FOrders.FieldByName('Date').AsDateTime := orders[I].Date;
    FOrders.FieldByName('Customer').AsString := orders[I].Customer;
    FOrders.FieldByName('Total').AsFloat := orders[I].Total;
    FOrders.FieldByName('Status').AsString := orders[I].Status;
    FOrders.FieldByName('Progress').AsInteger := orders[I].Progress;
    FOrders.Post;
  end;
  FNextNumber := Length(orders) + 1;
  FOrders.First;
  FOrders.OnNewRecord := {$IFDEF WEBLIB}@{$ENDIF}NewRecord;
  FSource := NewDemoSource(Self, FOrders);
  FSource.OnDataChange := {$IFDEF WEBLIB}@{$ENDIF}DataChange;
end;

procedure TForm1.ApplySettings;
var
  b: TTMSFNCDataNavigatorButton;
  vis: TTMSFNCDataNavigatorButtons;
begin
  vis := [];
  for b := Low(TTMSFNCDataNavigatorButton) to High(TTMSFNCDataNavigatorButton) do
    if FButtonChecks[b].Checked then
      Include(vis, b);
  Navigator.BeginUpdate;
  Navigator.VisibleButtons := vis;
  if VerticalRadio.Checked then
  begin
    Navigator.Orientation := dnoVertical;
    NavHolder.Align := {$IFDEF FMX}TAlignLayout.Left{$ELSE}alLeft{$ENDIF};
    NavHolder.Width := 48;
  end
  else
  begin
    Navigator.Orientation := dnoHorizontal;
    NavHolder.Align := {$IFDEF FMX}TAlignLayout.Top{$ELSE}alTop{$ENDIF};
    NavHolder.Height := 44;
  end;
  Navigator.ConfirmDelete := ConfirmCheck.Checked;
  if AppendCheck.Checked then
    Navigator.InsertMode := dnimAppend
  else
    Navigator.InsertMode := dnimInsert;
  Navigator.KeyboardShortcuts := True;
  Navigator.EndUpdate;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if Assigned(FSource) then
    ApplySettings;
end;

procedure TForm1.NavigatorButtonClick(Sender: TObject; AButton: TTMSFNCDataNavigatorButton);
begin
  ShowLastAction(ButtonNames[AButton] + ' clicked');
end;

procedure TForm1.DataChange(Sender: TObject; Field: TField);
var
  s: string;
begin
  case FOrders.State of
    dsEdit: s := 'editing';
    dsInsert: s := 'inserting';
  else
    s := 'browsing';
  end;
  DatasetText.Text := 'Record ' + IntToStr(FOrders.RecNo) + ' of ' + IntToStr(FOrders.RecordCount) + ', ' + s;
end;

procedure TForm1.NewRecord(DataSet: TDataSet);
begin
  { a new order gets its number and today's date; the rest is typed in the grid }
  DataSet.FieldByName('Number').AsString := TTMSFNCSampleData.FormatID(FNextNumber);
  DataSet.FieldByName('Date').AsDateTime := Date;
  DataSet.FieldByName('Status').AsString := 'New';
  DataSet.FieldByName('Progress').AsInteger := 0;
  Inc(FNextNumber);
end;

end.
