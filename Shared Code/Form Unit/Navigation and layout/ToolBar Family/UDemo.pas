unit UDemo;

{ TMS FNC UI Pack - ToolBar Family

  Tool bars in a dock panel above a rich editor: the ready-made font, paragraph, clipboard, insert and file
  tool bars that drive the editor by themselves, and a tool bar with buttons, separators and the item, colour,
  font name, font size and bitmap pickers. A tool bar pop-up shows a floating row of buttons next to a control
  on request. Drag a tool bar by its grip to another place in the dock. The rich editor is not available on
  WEB: this demo is FMX and VCL. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Controls, Vcl.Forms,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCLooks,
  VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox, VCL.TMSFNCRadioButton,
  VCL.TMSFNCToolBar, VCL.TMSFNCToolBars, VCL.TMSFNCToolBarPopup, VCL.TMSFNCRichEditorBase, VCL.TMSFNCRichEditor,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCLooks,
  FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox, FMX.TMSFNCRadioButton,
  FMX.TMSFNCToolBar, FMX.TMSFNCToolBars, FMX.TMSFNCToolBarPopup, FMX.TMSFNCRichEditorBase, FMX.TMSFNCRichEditor,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    LookCaption: TTMSFNCHTMLText;
    ClassicRadio: TTMSFNCRadioButton;
    ModernRadio: TTMSFNCRadioButton;
    BarsCaption: TTMSFNCHTMLText;
    FontCheck: TTMSFNCCheckBox;
    ParagraphCheck: TTMSFNCCheckBox;
    ClipboardCheck: TTMSFNCCheckBox;
    InsertCheck: TTMSFNCCheckBox;
    FileCheck: TTMSFNCCheckBox;
    ButtonsCaption: TTMSFNCHTMLText;
    TextCheck: TTMSFNCCheckBox;
    DockNote: TTMSFNCHTMLText;
    PopupBar: TTMSFNCPanel;
    PopupTarget: TTMSFNCButton;
    ToolDock: TTMSFNCDockPanel;
    FontBar: TTMSFNCFontToolBar;
    ParagraphBar: TTMSFNCParagraphToolBar;
    ClipboardBar: TTMSFNCClipboardToolBar;
    InsertBar: TTMSFNCInsertToolBar;
    FileBar: TTMSFNCFileIOToolBar;
    CustomBar: TTMSFNCToolBar;
    ZoomInButton: TTMSFNCToolBarButton;
    ZoomOutButton: TTMSFNCToolBarButton;
    FirstSeparator: TTMSFNCToolBarSeparator;
    ZoomPicker: TTMSFNCToolBarItemPicker;
    SecondSeparator: TTMSFNCToolBarSeparator;
    NamePicker: TTMSFNCToolBarFontNamePicker;
    SizePicker: TTMSFNCToolBarFontSizePicker;
    ThirdSeparator: TTMSFNCToolBarSeparator;
    HighlightPicker: TTMSFNCToolBarColorPicker;
    PicturePicker: TTMSFNCToolBarBitmapPicker;
    EditorBox: TTMSFNCRichEditor;
    ReplyPopup: TTMSFNCToolBarPopup;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ButtonClick(Sender: TObject);
    procedure ZoomChanged(Sender: TObject; AItemIndex: Integer);
    procedure ColorChanged(Sender: TObject; AColor: TTMSFNCGraphicsColor);
    procedure PopupTargetClick(Sender: TObject);
    procedure PopupButtonClick(Sender: TObject; AButton: TTMSFNCToolBarPopupButton);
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
  { the font pickers take their selection after the form is loaded: it is not set in the form file }
  NamePicker.SelectedFontName := 'Segoe UI';
  SizePicker.SelectedFontSize := 11;
  { the editor keeps its content in a form of its own: the sample text is set here }
  EditorBox.Text := 'The tool bars above belong to this editor. Select a word and make it bold, change its font ' +
    'or colour, align the paragraph or paste from the clipboard: each tool bar reflects the selection.' +
    #13#10#13#10 + 'The last tool bar has buttons, separators and every picker: a zoom picker, a highlight ' +
    'colour and a bitmap picker report to the Last action line on the left.';
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  Look: TTMSFNCControlLook;
begin
  if csLoading in ComponentState then
    Exit;
  if ModernRadio.Checked then
    Look := lkModern
  else
    Look := lkClassic;
  ToolDock.BeginUpdate;
  FontBar.Look := Look;
  ParagraphBar.Look := Look;
  ClipboardBar.Look := Look;
  InsertBar.Look := Look;
  FileBar.Look := Look;
  CustomBar.Look := Look;
  if TextCheck.Checked then
    CustomBar.Text := 'View'
  else
    CustomBar.Text := '';
  FontBar.Visible := FontCheck.Checked;
  ParagraphBar.Visible := ParagraphCheck.Checked;
  ClipboardBar.Visible := ClipboardCheck.Checked;
  InsertBar.Visible := InsertCheck.Checked;
  FileBar.Visible := FileCheck.Checked;
  ToolDock.EndUpdate;
end;

procedure TForm1.ButtonClick(Sender: TObject);
begin
  ShowLastAction('Button ' + TTMSFNCToolBarButton(Sender).Text + ' clicked');
end;

procedure TForm1.ZoomChanged(Sender: TObject; AItemIndex: Integer);
begin
  if AItemIndex >= 0 then
    ShowLastAction('Zoom ' + ZoomPicker.Items[AItemIndex] + ' picked');
end;

procedure TForm1.ColorChanged(Sender: TObject; AColor: TTMSFNCGraphicsColor);
begin
  ShowLastAction('Highlight colour ' + TTMSFNCGraphics.ColorToHTML(AColor) + ' picked');
end;

procedure TForm1.PopupTargetClick(Sender: TObject);
begin
  ReplyPopup.Activate;
end;

procedure TForm1.PopupButtonClick(Sender: TObject; AButton: TTMSFNCToolBarPopupButton);
begin
  ShowLastAction('Pop-up button ' + AButton.Text + ' clicked');
end;

end.
