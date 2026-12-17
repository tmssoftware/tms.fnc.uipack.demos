unit UDemo;

{ TMS FNC UI Pack - ToolBar Customizer

  A release-notes editor with a tool bar the user arranges: TTMSFNCToolBarCustomizer (ToolBar = EditorToolBar) opens
  as a popover under the tool bar when a theme is in effect (Presentation rprAuto) or as a window (rprWindow), and
  the tool bar shows every change at once. AllowHide and AllowReorder come from the settings; OnGetControl keeps the
  Customize button itself out of the list. The layout (SaveLayout) is written to a file in the user's application
  data when the customizer closes and read back (LoadLayout) at the next start, so the tool bar looks the same the
  next time; Reset to the default gives the order of the form file back. FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.IOUtils, System.UITypes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton,
  VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton, VCL.TMSFNCToolBar, VCL.TMSFNCRichEditorBase, VCL.TMSFNCRichEditor,
  VCL.TMSFNCRuntimeEditors, VCL.TMSFNCToolBarCustomizer,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.IOUtils, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton,
  FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton, FMX.TMSFNCToolBar, FMX.TMSFNCRichEditorBase, FMX.TMSFNCRichEditor,
  FMX.TMSFNCRuntimeEditors, FMX.TMSFNCToolBarCustomizer,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    CustomizerCaption: TTMSFNCHTMLText;
    HideCheck: TTMSFNCCheckBox;
    ReorderCheck: TTMSFNCCheckBox;
    OpensCaption: TTMSFNCHTMLText;
    PopoverRadio: TTMSFNCRadioButton;
    WindowRadio: TTMSFNCRadioButton;
    CustomizeButton: TTMSFNCButton;
    LayoutCaption: TTMSFNCHTMLText;
    KeepCheck: TTMSFNCCheckBox;
    ResetButton: TTMSFNCButton;
    CustomizeNote: TTMSFNCHTMLText;
    EditorToolBar: TTMSFNCToolBar;
    NewButton: TTMSFNCToolBarButton;
    OpenButton: TTMSFNCToolBarButton;
    SaveButton: TTMSFNCToolBarButton;
    PrintButton: TTMSFNCToolBarButton;
    FileSeparator: TTMSFNCToolBarSeparator;
    TableButton: TTMSFNCToolBarButton;
    FindButton: TTMSFNCToolBarButton;
    ImageButton: TTMSFNCToolBarButton;
    EditSeparator: TTMSFNCToolBarSeparator;
    CustomizeBarButton: TTMSFNCToolBarButton;
    NotesEditor: TTMSFNCRichEditor;
    BarCustomizer: TTMSFNCToolBarCustomizer;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure KeepChange(Sender: TObject);
    procedure CustomizeClick(Sender: TObject);
    procedure ResetClick(Sender: TObject);
    procedure BarButtonClick(Sender: TObject);
    procedure CustomizerGetControl(Sender: TObject; AControl: TControl; var AText: string; var AAllow: Boolean);
    procedure CustomizerClose(Sender: TObject; AResult: TModalResult);
  private
    FDefaultLayout: string;
    function LayoutFile: string;
    procedure KeepLayout;
    function LayoutText: string;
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
  LayoutFolder = 'TMS FNC UI Pack Demos';
  LayoutName = 'ToolBar Customizer.txt';

procedure TForm1.FormCreate(Sender: TObject);
begin
  { the rich editor keeps its content in a form of its own: the release notes are set here }
  NotesEditor.Text := 'Release notes 8.0' + #13#10#13#10 +
    'New: the view editor of the DataGrid, the AI companion, MasterDetailLink and the tool bar customizer.' +
    #13#10#13#10 + 'Improved: every control follows the theme, light or dark, while the application runs.' +
    #13#10#13#10 + 'Fixed: a pop-up opened at the edge of the screen stays on the screen.';
  FDefaultLayout := BarCustomizer.SaveLayout;
  if TFile.Exists(LayoutFile) then
  begin
    BarCustomizer.LoadLayout(TFile.ReadAllText(LayoutFile, TEncoding.UTF8));
    ShowLastAction('Layout of the last session: ' + LayoutText);
  end;
end;

function TForm1.LayoutFile: string;
begin
  Result := TPath.Combine(TPath.Combine(TPath.GetHomePath, LayoutFolder), LayoutName);
end;

{ the layout is kept while Keep the layout between sessions is on, else the file goes }
procedure TForm1.KeepLayout;
begin
  if KeepCheck.Checked then
  begin
    TDirectory.CreateDirectory(ExtractFilePath(LayoutFile));
    TFile.WriteAllText(LayoutFile, BarCustomizer.SaveLayout, TEncoding.UTF8);
  end
  else if TFile.Exists(LayoutFile) then
    TFile.Delete(LayoutFile);
end;

{ the buttons in the order of the tool bar, the hidden ones after them; a layout line is "<name>=<visible>" }
function TForm1.LayoutText: string;
var
  sl: TStringList;
  shown, hidden: string;
  I: Integer;
  c: TComponent;
begin
  shown := '';
  hidden := '';
  sl := TStringList.Create;
  try
    sl.Text := BarCustomizer.SaveLayout;
    for I := 0 to sl.Count - 1 do
    begin
      c := FindComponent(sl.Names[I]);
      if not (c is TTMSFNCToolBarButton) or (c = CustomizeBarButton) then
        Continue;
      if SameText(sl.ValueFromIndex[I], 'False') then
        hidden := hidden + ', ' + TTMSFNCToolBarButton(c).Text
      else
        shown := shown + ', ' + TTMSFNCToolBarButton(c).Text;
    end;
  finally
    sl.Free;
  end;
  Result := Copy(shown, 3, MaxInt);
  if hidden <> '' then
    Result := Result + ' (hidden: ' + Copy(hidden, 3, MaxInt) + ')';
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  BarCustomizer.AllowHide := HideCheck.Checked;
  BarCustomizer.AllowReorder := ReorderCheck.Checked;
  if WindowRadio.Checked then
    BarCustomizer.Presentation := rprWindow
  else
    BarCustomizer.Presentation := rprAuto;
end;

procedure TForm1.KeepChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  KeepLayout;
  if KeepCheck.Checked then
    ShowLastAction('The layout is kept for the next session')
  else
    ShowLastAction('The next session starts with the default layout');
end;

procedure TForm1.CustomizeClick(Sender: TObject);
begin
  BarCustomizer.Open;
end;

procedure TForm1.ResetClick(Sender: TObject);
begin
  BarCustomizer.LoadLayout(FDefaultLayout);
  KeepLayout;
  ShowLastAction('Default layout: ' + LayoutText);
end;

procedure TForm1.BarButtonClick(Sender: TObject);
begin
  ShowLastAction((Sender as TTMSFNCToolBarButton).Text + ' clicked');
end;

{ the button that opens the customizer stays where it is }
procedure TForm1.CustomizerGetControl(Sender: TObject; AControl: TControl; var AText: string; var AAllow: Boolean);
begin
  AAllow := AControl <> CustomizeBarButton;
end;

procedure TForm1.CustomizerClose(Sender: TObject; AResult: TModalResult);
begin
  KeepLayout;
  ShowLastAction('Tool bar: ' + LayoutText);
end;

end.
