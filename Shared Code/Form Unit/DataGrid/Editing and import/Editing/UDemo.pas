unit UDemo;

{ TMS FNC UI Pack - DataGrid Editing

  Every column of the grid edits with another built-in editor: a combo box with brands, a plain edit, a track bar, a
  date picker, a colour picker that colours the cell, a spin box and an HTML editor (its link opens in the browser).
  The settings choose which keys start editing right away. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Rtti, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridRenderer, VCL.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Rtti, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridCell,
  FMX.TMSFNCDataGridRenderer, FMX.TMSFNCDataGrid,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Controls, WEBLib.Forms,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCHTMLText,
  WEBLib.TMSFNCCheckBox, WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCDataGridCell,
  WEBLib.TMSFNCDataGridRenderer, WEBLib.TMSFNCDataGrid,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    KeysCaption: TTMSFNCHTMLText;
    KeysNote: TTMSFNCHTMLText;
    TabCheck: TTMSFNCCheckBox;
    ArrowCheck: TTMSFNCCheckBox;
    EnterCheck: TTMSFNCCheckBox;
    EditorsCaption: TTMSFNCHTMLText;
    EditorsNote: TTMSFNCHTMLText;
    Grid: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure GridGetInplaceEditorProperties(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
      AInplaceEditor: TTMSFNCDataGridInplaceEditor; AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
    procedure GridCellEditSetData(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
      AInplaceEditor: TTMSFNCDataGridInplaceEditor; var AValue: TTMSFNCDataGridCellValue);
    procedure GridCellAnchorClick(Sender: TObject; AColumn, ARow: Integer; AAnchor: string);
  private
    procedure SetEditor(AColumn: Integer; AEditor: TTMSFNCDataGridInplaceEditorType);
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
  Headers: array[0..7] of string = ('Default', 'ComboBox', 'Edit', 'TrackBar', 'DatePicker', 'ColorPicker', 'SpinBox',
    'HTML Editor');
  CountryColumn = 8;

procedure TForm1.SetEditor(AColumn: Integer; AEditor: TTMSFNCDataGridInplaceEditorType);
begin
  Grid.Columns[AColumn].AddSetting(gcsEditor);
  Grid.Columns[AColumn].Editor := AEditor;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  {$IFDEF WEBLIB}
  Grid.LoadFromCSVData('CARS.CSV', TEncoding.UTF8);
  {$ELSE}
  Grid.LoadFromCSVData('CARS.CSV');
  {$ENDIF}
  Grid.DeleteColumn(CountryColumn);
  for I := Low(Headers) to High(Headers) do
    Grid.Cells[I, 0] := Headers[I];

  SetEditor(1, getComboBox);
  Grid.Columns[1].AddSetting(gcsEditorItems);
  Grid.Columns[1].EditorItems.CommaText := 'Mercedes,Audi,Bugatti,"Alfa Romeo",Jaguar,BMW';
  SetEditor(3, getTrackBar);
  SetEditor(4, getDatePicker);
  Grid.Columns[4].AddSetting(gcsFormatting);
  Grid.Columns[4].Formatting.&Type := gdftDateTime;
  SetEditor(5, getColorPicker);
  Grid.Columns[5].AddSetting(gcsEditorTarget);
  Grid.Columns[5].EditorTarget := getFillColor;
  SetEditor(6, getSpinBox);
  SetEditor(7, getHTMLEditor);

  Grid.AutoNumberColumn(0, 1);
  for I := 1 to Grid.RowCount - 1 do
  begin
    Grid.Cells[6, I] := Random(100);
    Grid.Cells[4, I] := Int(Now - 100 + Random(200));
    Grid.Cells[7, I] := '<b>This</b> is <i><a href="https://www.tmssoftware.com">HTML</a></i>';
    Grid.Layouts[5, I].Fill.Kind := gfkSolid;
    Grid.Layouts[5, I].Fill.Color := MakeGraphicsColor(Random(255), Random(255), Random(255));
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  Grid.Options.Keyboard.TabKeyDirectEdit := TabCheck.Checked;
  Grid.Options.Keyboard.ArrowKeyDirectEdit := ArrowCheck.Checked;
  Grid.Options.Keyboard.EnterKeyDirectEdit := EnterCheck.Checked;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

{ the engine size column (cc): a track bar up to 3000 }
procedure TForm1.GridGetInplaceEditorProperties(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
  AInplaceEditor: TTMSFNCDataGridInplaceEditor; AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
begin
  if AInplaceEditorType = getTrackBar then
    (AInplaceEditor as TTMSFNCDataGridTrackBar).Max := 3000;
end;

procedure TForm1.GridCellEditSetData(Sender: TObject; ACell: TTMSFNCDataGridCellCoord;
  AInplaceEditor: TTMSFNCDataGridInplaceEditor; var AValue: TTMSFNCDataGridCellValue);
begin
  if (ACell.Column >= Low(Headers)) and (ACell.Column <= High(Headers)) then
    ShowLastAction(Format('Row %d edited with the %s editor', [ACell.Row, Headers[ACell.Column]]));
end;

procedure TForm1.GridCellAnchorClick(Sender: TObject; AColumn, ARow: Integer; AAnchor: string);
begin
  ShowLastAction('Link opened: ' + AAnchor);
  TTMSFNCUtils.OpenURL(AAnchor);
end;

end.
