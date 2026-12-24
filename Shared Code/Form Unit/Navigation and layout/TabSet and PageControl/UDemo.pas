unit UDemo;

{ TMS FNC UI Pack - TabSet and PageControl

  A page control with four pages: Preferences (a format tool bar above a data grid loaded from CARS.CSV, its tab with
  a progress bar), Statistics (a tree view of cars, its tab with a progress circle and a hint), Map (an image, its tab
  with a badge and without a close button) and a hidden fourth page. The settings switch the close, insert and tab
  list buttons, dragging to reorder and renaming a tab with a double-click. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCHTMLText,
  VCL.TMSFNCCheckBox, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCBitmapContainer,
  VCL.TMSFNCCustomScrollControl, VCL.TMSFNCTabSet, VCL.TMSFNCPageControl, VCL.TMSFNCDataGridCell,
  VCL.TMSFNCDataGridData, VCL.TMSFNCDataGridBase, VCL.TMSFNCDataGridCore, VCL.TMSFNCDataGridRenderer,
  VCL.TMSFNCDataGrid, VCL.TMSFNCTreeViewBase, VCL.TMSFNCTreeViewData, VCL.TMSFNCCustomTreeView, VCL.TMSFNCTreeView,
  VCL.TMSFNCImage, VCL.TMSFNCToolBar, VCL.TMSFNCRichEditorToolBar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCHTMLText,
  FMX.TMSFNCCheckBox, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCBitmapContainer,
  FMX.TMSFNCCustomScrollControl, FMX.TMSFNCTabSet, FMX.TMSFNCPageControl, FMX.TMSFNCDataGridCell,
  FMX.TMSFNCDataGridData, FMX.TMSFNCDataGridBase, FMX.TMSFNCDataGridCore, FMX.TMSFNCDataGridRenderer,
  FMX.TMSFNCDataGrid, FMX.TMSFNCTreeViewBase, FMX.TMSFNCTreeViewData, FMX.TMSFNCCustomTreeView, FMX.TMSFNCTreeView,
  FMX.TMSFNCImage, FMX.TMSFNCToolBar, FMX.TMSFNCRichEditorToolBar,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    TabsCaption: TTMSFNCHTMLText;
    CloseCheck: TTMSFNCCheckBox;
    InsertCheck: TTMSFNCCheckBox;
    TabListCheck: TTMSFNCCheckBox;
    InteractionCaption: TTMSFNCHTMLText;
    ReorderCheck: TTMSFNCCheckBox;
    EditCheck: TTMSFNCCheckBox;
    TabsNote: TTMSFNCHTMLText;
    PageControl: TTMSFNCPageControl;
    PreferencesPage: TTMSFNCPageControlContainer;
    StatisticsPage: TTMSFNCPageControlContainer;
    MapPage: TTMSFNCPageControlContainer;
    HiddenPage: TTMSFNCPageControlContainer;
    FormatToolBar: TTMSFNCRichEditorFormatToolBar;
    Grid: TTMSFNCDataGrid;
    CarTree: TTMSFNCTreeView;
    MapImage: TTMSFNCImage;
    Images: TTMSFNCBitmapContainer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
  private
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

const
  OnOff: array[Boolean] of string = ('off', 'on');
  CloseModes: array[Boolean] of TTMSFNCTabSetCloseMode = (TTMSFNCTabSetCloseMode.tcmNone, TTMSFNCTabSetCloseMode.tcmTab);
  InsertModes: array[Boolean] of TTMSFNCTabSetInsertMode = (timNone, timTab);

procedure TForm1.FormCreate(Sender: TObject);
begin
  Grid.LoadFromCSVData('CARS.CSV');
  FormatToolBar.FontNamePicker.SelectedFontName := 'Tahoma';
  FormatToolBar.FontSizePicker.SelectedFontSize := 12;
  ApplySettings;
end;

{ the settings panel into the page control }
procedure TForm1.ApplySettings;
begin
  PageControl.Options.CloseMode := CloseModes[CloseCheck.Checked];
  PageControl.Options.InsertMode := InsertModes[InsertCheck.Checked];
  PageControl.Options.TabListButton := TabListCheck.Checked;
  PageControl.Interaction.Reorder := ReorderCheck.Checked;
  PageControl.Interaction.Editing := EditCheck.Checked;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  ApplySettings;
  ShowLastAction((Sender as TTMSFNCCheckBox).Text + ': ' + OnOff[(Sender as TTMSFNCCheckBox).Checked]);
end;

end.
