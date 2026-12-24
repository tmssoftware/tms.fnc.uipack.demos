unit UDemo;

{ TMS FNC UI Pack - DataGrid View Editor

  The end user of an application builds a view of the orders: TTMSFNCDataGridViewEditor (DataGrid = OrdersGrid)
  opens as a pane next to the grid when a theme is in effect (Presentation rprAuto) or as a window (rprWindow). Its
  pages are the filter, the sort order, the grouping with totals, the formats, the columns, the named views and
  printing; the settings turn pages (Pages) and parts (Options: the request in words, preview and undo, the view
  picker) on or off. Every change shows in the grid at once and Undo takes it back. A request in words goes to the AI
  companion of the grid (OrdersCompanion), which asks the demo model (UShowcaseModel): it knows "late orders in
  Europe, biggest first" and sends nothing. A saved view is a TTMSFNCDataGridLayout of the editor (OnLayoutSaved,
  OnLayoutLoaded). The data is the order list of the FNC Showcase (UShowcaseData). FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCDataGrid, VCL.TMSFNCRuntimeEditors,
  VCL.TMSFNCDataGridViewEditor, VCL.TMSFNCAIProviders, VCL.TMSFNCAIService, VCL.TMSFNCAICompanion,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCDataGrid, FMX.TMSFNCRuntimeEditors,
  FMX.TMSFNCDataGridViewEditor, FMX.TMSFNCAIProviders, FMX.TMSFNCAIService, FMX.TMSFNCAICompanion,
  {$ENDIF}
  UShowcaseData, UShowcaseModel, UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    EditorCaption: TTMSFNCHTMLText;
    PaneRadio: TTMSFNCRadioButton;
    WindowRadio: TTMSFNCRadioButton;
    PagesCaption: TTMSFNCHTMLText;
    FilterCheck: TTMSFNCCheckBox;
    SortCheck: TTMSFNCCheckBox;
    GroupCheck: TTMSFNCCheckBox;
    FormatsCheck: TTMSFNCCheckBox;
    ColumnsCheck: TTMSFNCCheckBox;
    ViewsCheck: TTMSFNCCheckBox;
    PrintCheck: TTMSFNCCheckBox;
    PartsCaption: TTMSFNCHTMLText;
    PromptCheck: TTMSFNCCheckBox;
    PreviewCheck: TTMSFNCCheckBox;
    PickerCheck: TTMSFNCCheckBox;
    GridBar: TTMSFNCPanel;
    ViewButton: TTMSFNCButton;
    GridTitle: TTMSFNCHTMLText;
    GridHint: TTMSFNCHTMLText;
    OrdersGrid: TTMSFNCDataGrid;
    AIService: TTMSFNCAIService;
    OrdersCompanion: TTMSFNCAICompanion;
    OrdersViewEditor: TTMSFNCDataGridViewEditor;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ViewClick(Sender: TObject);
    procedure ViewSaved(Sender: TObject; ALayout: TTMSFNCDataGridLayout);
    procedure ViewLoaded(Sender: TObject; ALayout: TTMSFNCDataGridLayout);
    procedure EditorClose(Sender: TObject; AResult: TModalResult);
    procedure CompanionStatusChanged(Sender: TObject);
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
  ExampleRequest = 'late orders in Europe, biggest first';
  AnswerView = 'view';
  AnswerOther = 'other';

procedure TForm1.FormCreate(Sender: TObject);
var
  model: TShowcaseModel;
begin
  OrdersCompanion.Today := ShowcaseData.AsOf;
  model := TShowcaseModel.Create(ShowcaseData.ModelAnswer(AnswerOther),
    function: string
    begin
      Result := OrdersCompanion.LastRequest;
    end);
  model.Add(ExampleRequest, ShowcaseData.ModelAnswer(AnswerView));
  UseDemoModel(AIService, model);
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  pages: TTMSFNCDataGridViewEditorPages;
  options: TTMSFNCDataGridViewEditorOptions;
begin
  if csLoading in ComponentState then
    Exit;
  pages := [];
  if FilterCheck.Checked then
    Include(pages, vepFilter);
  if SortCheck.Checked then
    Include(pages, vepSort);
  if GroupCheck.Checked then
    Include(pages, vepGroup);
  if FormatsCheck.Checked then
    Include(pages, vepFormats);
  if ColumnsCheck.Checked then
    Include(pages, vepColumns);
  if ViewsCheck.Checked then
    Include(pages, vepLayouts);
  if PrintCheck.Checked then
    Include(pages, vepPrint);
  options := TMSFNCDataGridViewEditorAllOptions;
  if not PromptCheck.Checked then
    Exclude(options, veoPrompt);
  if not PreviewCheck.Checked then
    options := options - [veoPreview, veoUndo];
  if not PickerCheck.Checked then
    Exclude(options, veoViewPicker);
  OrdersViewEditor.Pages := pages;
  OrdersViewEditor.Options := options;
  if WindowRadio.Checked then
    OrdersViewEditor.Presentation := rprWindow
  else
    OrdersViewEditor.Presentation := rprAuto;
end;

procedure TForm1.ViewClick(Sender: TObject);
begin
  OrdersViewEditor.Open;
end;

procedure TForm1.ViewSaved(Sender: TObject; ALayout: TTMSFNCDataGridLayout);
begin
  ShowLastAction('View saved: ' + ALayout.Name);
end;

procedure TForm1.ViewLoaded(Sender: TObject; ALayout: TTMSFNCDataGridLayout);
begin
  ShowLastAction('View shown: ' + ALayout.Name);
end;

procedure TForm1.EditorClose(Sender: TObject; AResult: TModalResult);
begin
  ShowLastAction(Format('View editor closed: %d orders shown', [ShowcaseData.OrderList.RecordCount]));
end;

procedure TForm1.CompanionStatusChanged(Sender: TObject);
begin
  if OrdersCompanion.StatusText <> '' then
    ShowLastAction(OrdersCompanion.StatusText);
end;

end.
