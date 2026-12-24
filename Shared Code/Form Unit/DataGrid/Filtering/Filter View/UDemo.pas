unit UDemo;

{ TMS FNC UI Pack - DataGrid Filter View

  The filter view in the settings panel filters a client data set of animals, shown in the grid through the database
  adapter: a name panel with an optional second condition, a check box, a track bar for the minimum size and a combo
  box with the areas read from the data. Every change gives one filter text that the data set applies. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCCheckBox, VCL.TMSFNCComboBox,
  VCL.TMSFNCTrackBar, VCL.TMSFNCFilterView, VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid, VCL.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCCheckBox, FMX.TMSFNCComboBox,
  FMX.TMSFNCTrackBar, FMX.TMSFNCFilterView, FMX.TMSFNCDataGridCell, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridBase,
  FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid, FMX.TMSFNCDataGridDatabaseAdapter,
  {$ENDIF}
  Data.DB, Datasnap.DBClient, MidasLib, TMS.TMSFNCFilterBuilder, TMS.TMSFNCFilterStructure, TMS.TMSFNCValue,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    FilterView: TTMSFNCFilterView;
    ExtinctCheck: TTMSFNCFilterViewCheckBox;
    SizeLabel: TTMSFNCHTMLText;
    SizeValueLbl: TTMSFNCHTMLText;
    SizeTrackBar: TTMSFNCFilterViewTrackBar;
    AreaCombo: TTMSFNCComboBox;
    AreaLabel: TTMSFNCHTMLText;
    NamePanel: TTMSFNCFilterViewPanel;
    NameCombo1: TTMSFNCFilterViewExpressionValueEdit;
    SecondConditionCheck: TTMSFNCCheckBox;
    Grid: TTMSFNCDataGrid;
    Adapter: TTMSFNCDataGridDatabaseAdapter;
    AnimalSource: TDataSource;
    AnimalDataSet: TClientDataSet;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FilterViewFilterTextChanged(Sender: TObject; AFilterText: string);
    procedure SizeTrackBarChanged(Sender: TObject);
    procedure AreaComboChange(Sender: TObject);
    procedure SecondConditionCheckChange(Sender: TObject);
  private
    FNameCombo2: TTMSFNCFilterViewExpressionValueEdit;
    FSecondOperator: TTMSFNCFilterBuilderExpressionOperator;
    FSecondValue: TTMSFNCValue;
    FAreaExpressions: TTMSFNCFilterViewExpressions;
    procedure AreaExpressionNotFound(Sender: TObject; APropertyValue: string;
      var AFilterItemParameters: TTMSFNCFilterViewExpressionParameters);
    procedure FillAreas;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  FSecondOperator := feoStartsWith;
  FSecondValue := 'B';
  SizeTrackBarChanged(SizeTrackBar);

  { the area combo is not a filter view control: an expression collection adds its item to the filter }
  FAreaExpressions := TTMSFNCFilterViewExpressions.Create(AreaCombo);
  FAreaExpressions.DefaultFilterProperties.FilterFieldName := 'AREA';
  FAreaExpressions.DefaultFilterProperties.FilterFieldType := fdtText;
  FAreaExpressions.DefaultFilterProperties.ExpressionOperator := feoEqual;
  FAreaExpressions.OnExpressionNotFound := AreaExpressionNotFound;
  FAreaExpressions.AddFilterItem('All');
  FillAreas;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FAreaExpressions.Free;
end;

{ 'All' adds nothing to the filter, any other area filters on itself }
procedure TForm1.AreaExpressionNotFound(Sender: TObject; APropertyValue: string;
  var AFilterItemParameters: TTMSFNCFilterViewExpressionParameters);
begin
  AFilterItemParameters.FilterValue := APropertyValue;
  AFilterItemParameters.AddToFilter := APropertyValue <> 'All';
end;

{ the distinct areas of the whole data set, sorted, after 'All' }
procedure TForm1.FillAreas;
var
  areas: TStringList;
  wasFiltered: Boolean;
begin
  areas := TStringList.Create;
  try
    areas.Sorted := True;
    areas.Duplicates := dupIgnore;
    AnimalDataSet.DisableControls;
    wasFiltered := AnimalDataSet.Filtered;
    try
      AnimalDataSet.Filtered := False;
      AnimalDataSet.First;
      while not AnimalDataSet.Eof do
      begin
        areas.Add(AnimalDataSet.FieldByName('AREA').AsString);
        AnimalDataSet.Next;
      end;
    finally
      AnimalDataSet.Filtered := wasFiltered;
      AnimalDataSet.EnableControls;
    end;
    AreaCombo.Items.Clear;
    AreaCombo.Items.Add('All');
    AreaCombo.Items.AddStrings(areas);
    AreaCombo.ItemIndex := 0;
  finally
    areas.Free;
  end;
end;

procedure TForm1.AreaComboChange(Sender: TObject);
begin
  if AreaCombo.ItemIndex >= 0 then
    FAreaExpressions.UpdateFilterItem(AreaCombo.Items[AreaCombo.ItemIndex]);
end;

{ a second name condition below the first one; its value is kept while it is off }
procedure TForm1.SecondConditionCheckChange(Sender: TObject);
begin
  NamePanel.BeginUpdate;
  if SecondConditionCheck.Checked and not Assigned(FNameCombo2) then
  begin
    FNameCombo2 := NamePanel.AddFilterExpressionValueEdit(FNCValueToString(FSecondValue, FormatSettings), 'NAME',
      fdtText, FSecondOperator);
    FNameCombo2.Height := NameCombo1.Height;
    {$IFDEF FMX}
    FNameCombo2.Align := TAlignLayout.Top;
    FNameCombo2.Position.Y := 800;
    {$ELSE}
    FNameCombo2.Align := alTop;
    FNameCombo2.Top := 800;
    {$ENDIF}
    FNameCombo2.ShowNameLabel := False;
    if NamePanel.GroupOperator = fgoAND then
      SecondConditionCheck.Text := FilterView.UILanguage.AndOperatorText
    else
      SecondConditionCheck.Text := FilterView.UILanguage.OrOperatorText;
  end
  else if not SecondConditionCheck.Checked and Assigned(FNameCombo2) then
  begin
    FSecondValue := FNameCombo2.FilterExpression.FilterValue;
    FSecondOperator := FNameCombo2.FilterExpression.ExpressionOperator;
    SecondConditionCheck.Text := 'Add second condition';
    FreeAndNil(FNameCombo2);
  end;
  NamePanel.EndUpdate;
  NamePanel.UpdateHeight;
end;

procedure TForm1.SizeTrackBarChanged(Sender: TObject);
begin
  SizeValueLbl.Text := SizeTrackBar.Value.ToString;
end;

procedure TForm1.FilterViewFilterTextChanged(Sender: TObject; AFilterText: string);
begin
  if not Assigned(AnimalDataSet) then  // while the form loads
    Exit;
  AnimalDataSet.Filter := AFilterText;
  AnimalDataSet.Filtered := AFilterText <> '';
  ShowLastAction(Format('%d animals shown', [AnimalDataSet.RecordCount]));
end;

end.
