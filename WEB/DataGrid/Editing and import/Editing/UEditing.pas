unit UEditing;

{ demo-colors: TMSFNCDataGrid1.Layouts - random cell colours shown by the colour picker column }

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  VCL.Controls, VCL.Forms, JS, Web, WEBLib.Graphics, WEBLib.Forms, VCL.Graphics, VCL.Dialogs, VCL.StdCtrls,
  WEBLib.TMSFNCCustomControl,
  WEBLib.TMSFNCCustomScrollControl, WEBLib.TMSFNCDataGridData, WEBLib.TMSFNCCustomGrid,
  WEBLib.TMSFNCDataGrid, WEBLib.TMSFNCDataGridCell, WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils,
  WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCDataGridBase,
  WEBLib.TMSFNCDataGridCore, WEBLib.TMSFNCDataGridRenderer, Rtti,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCDataGridCell, VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase,
  VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer, WEBLib.StdCtrls,
  VCL.TMSFNCCustomControl, VCL.TMSFNCDataGrid,
  WEBLib.TMSFNCPanel, WEBLib.TMSFNCButton, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCThemeSelector;

type
  TForm130 = class(TWebForm)
    lblTitle: TWebLabel;
    lblDescription: TWebLabel;
    ThemeManager: TTMSFNCThemeManager;
    DemoBar: TTMSFNCPanel;
    DemoThemeSelector: TTMSFNCThemeSelector;
    TMSFNCDataGrid1: TTMSFNCDataGrid;
    procedure FormCreate(Sender: TObject);
    procedure TMSFNCDataGrid1GetInplaceEditorProperties(Sender: TObject;
      ACell: TTMSFNCDataGridCellCoord;
      AInplaceEditor: TTMSFNCDataGridInplaceEditor;
      AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
    procedure TMSFNCDataGrid1CellAnchorClick(Sender: TObject; AColumn,
      ARow: Integer; AAnchor: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form130: TForm130;

implementation

{$R *.dfm}


procedure TForm130.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  TMSFNCDataGrid1.Options.IO.StartColumn := 1;
  TMSFNCDataGrid1.Options.IO.StartRow := 1;
  TMSFNCDataGrid1.LoadFromCSVData('cars.csv', TEncoding.UTF8);
  TMSFNCDataGrid1.DefaultColumnWidth := 100;
  TMSFNCDataGrid1.DefaultRowHeight := 24;

  TMSFNCDataGrid1.Options.Keyboard.TabKeyDirectEdit := True;
  TMSFNCDataGrid1.Options.Keyboard.ArrowKeyDirectEdit := True;
  TMSFNCDataGrid1.Options.Keyboard.EnterKeyDirectEdit := True;

  TMSFNCDataGrid1.Cells[0, 0] := 'Default';
  TMSFNCDataGrid1.Cells[1, 0] := 'ComboBox';
  TMSFNCDataGrid1.Cells[2, 0] := 'Edit';
  TMSFNCDataGrid1.Cells[3, 0] := 'TrackBar';
  TMSFNCDataGrid1.Cells[4, 0] := 'DatePicker';
  TMSFNCDataGrid1.Cells[5, 0] := 'ColorPicker';
  TMSFNCDataGrid1.Cells[6, 0] := 'SpinBox';
  TMSFNCDataGrid1.Cells[7, 0] := 'HTML Editor';

  TMSFNCDataGrid1.Columns[1].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[1].AddSetting(gcsEditorItems);
  TMSFNCDataGrid1.Columns[1].Editor := getComboBox;
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Meridian');
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Arvena');
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Bravelli');
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Valdoro');
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Jasperline');
  TMSFNCDataGrid1.Columns[1].EditorItems.Add('Brenmark');
  TMSFNCDataGrid1.Columns[3].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[3].Editor := getTrackBar;
  TMSFNCDataGrid1.Columns[4].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[4].Editor := getDatePicker;
  TMSFNCDataGrid1.Columns[4].AddSetting(gcsFormatting);
  TMSFNCDataGrid1.Columns[4].Formatting.&Type := gdftDateTime;
  TMSFNCDataGrid1.Columns[5].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[5].Editor := getColorPicker;
  TMSFNCDataGrid1.Columns[5].AddSetting(gcsEditorTarget);
  TMSFNCDataGrid1.Columns[5].EditorTarget := getFillColor;
  TMSFNCDataGrid1.Columns[6].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[6].Editor := getSpinBox;
  TMSFNCDataGrid1.Columns[7].AddSetting(gcsEditor);
  TMSFNCDataGrid1.Columns[7].Editor := getHTMLEditor;

  TMSFNCDataGrid1.AutoNumberColumn(0, 1);

  for I := 1 to TMSFNCDataGrid1.RowCount - 1 do
  begin
    TMSFNCDataGrid1.Cells[6, I] := Random(100);
    TMSFNCDataGrid1.Cells[4, I] := Int(Now - 100 + Random(200));
    TMSFNCDataGrid1.Cells[7, I] := '<b>This</b> is <i><a href="https://www.tmssoftware.com">HTML</a></i>';
    TMSFNCDataGrid1.Layouts[5, I].Fill.Kind := gfkSolid;
    TMSFNCDataGrid1.Layouts[5, I].Fill.Color := MakeGraphicsColor(Random(255), Random(255), Random(255));
  end;

  TMSFNCDataGrid1.DeleteColumn(8);
  TMSFNCDataGrid1.Options.Column.Stretching.Enabled := True;
end;

procedure TForm130.TMSFNCDataGrid1CellAnchorClick(Sender: TObject; AColumn,
  ARow: Integer; AAnchor: string);
begin
  TTMSFNCUtils.OpenURL(AAnchor);
end;

procedure TForm130.TMSFNCDataGrid1GetInplaceEditorProperties(Sender: TObject;
  ACell: TTMSFNCDataGridCellCoord; AInplaceEditor: TTMSFNCDataGridInplaceEditor;
  AInplaceEditorType: TTMSFNCDataGridInplaceEditorType);
begin
  if AInplaceEditorType = getTrackBar then
    (AInplaceEditor as TTMSFNCDataGridTrackBar).Max := 3000;
end;

end.
