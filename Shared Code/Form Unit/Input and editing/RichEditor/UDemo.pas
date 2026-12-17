unit UDemo;

{ TMS FNC UI Pack - RichEditor

  A rich text editor with its edit and format tool bars, a ruler and a formatting tool bar that pops up at a
  selection. The settings load a sample (a text file, indents, bullets, alignment, formatting, many lines, images),
  open the find and replace dialogs, save the text as HTML or RTF, export it to PDF and print it. The files go to the
  temporary folder and open only when the setting asks for it. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.IOUtils, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCPanel, VCL.TMSFNCHTMLText, VCL.TMSFNCButton, VCL.TMSFNCCheckBox,
  VCL.TMSFNCComboBox, VCL.TMSFNCToolBar, VCL.TMSFNCScrollControl, VCL.TMSFNCRichEditorBase, VCL.TMSFNCRichEditor,
  VCL.TMSFNCRichEditorToolBar, VCL.TMSFNCRichEditorRuler, VCL.TMSFNCRichEditorToolBarPopup, VCL.TMSFNCRichEditorIO,
  VCL.TMSFNCPDFIO, VCL.TMSFNCRichEditorPDFIO, VCL.TMSFNCPrintIO, VCL.TMSFNCRichEditorPrintIO, VCL.TMSFNCFindDialog,
  VCL.TMSFNCReplaceDialog,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.IOUtils, FMX.Types, FMX.Controls, FMX.Forms, FMX.Printer, FMX.Dialogs,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCPanel, FMX.TMSFNCHTMLText, FMX.TMSFNCButton, FMX.TMSFNCCheckBox,
  FMX.TMSFNCComboBox, FMX.TMSFNCToolBar, FMX.TMSFNCScrollControl, FMX.TMSFNCRichEditorBase, FMX.TMSFNCRichEditor,
  FMX.TMSFNCRichEditorToolBar, FMX.TMSFNCRichEditorRuler, FMX.TMSFNCRichEditorToolBarPopup, FMX.TMSFNCRichEditorIO,
  FMX.TMSFNCPDFIO, FMX.TMSFNCRichEditorPDFIO, FMX.TMSFNCPrintIO, FMX.TMSFNCRichEditorPrintIO, FMX.TMSFNCFindDialog,
  FMX.TMSFNCReplaceDialog,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SampleCaption: TTMSFNCHTMLText;
    SampleCombo: TTMSFNCComboBox;
    FindCaption: TTMSFNCHTMLText;
    FindButton: TTMSFNCButton;
    ReplaceButton: TTMSFNCButton;
    SaveCaption: TTMSFNCHTMLText;
    HtmlButton: TTMSFNCButton;
    RtfButton: TTMSFNCButton;
    PdfButton: TTMSFNCButton;
    PrintButton: TTMSFNCButton;
    OpenCheck: TTMSFNCCheckBox;
    SaveNote: TTMSFNCHTMLText;
    ToolBars: TTMSFNCPanel;
    EditToolBar: TTMSFNCRichEditorEditToolBar;
    FormatToolBar: TTMSFNCRichEditorFormatToolBar;
    Ruler: TTMSFNCRichEditorHorizontalRuler;
    Editor: TTMSFNCRichEditor;
    PDFExport: TTMSFNCRichEditorPDFIO;
    PrintExport: TTMSFNCRichEditorPrintIO;
    procedure FormCreate(Sender: TObject);
    procedure SampleComboChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure FindButtonClick(Sender: TObject);
    procedure ReplaceButtonClick(Sender: TObject);
    procedure HtmlButtonClick(Sender: TObject);
    procedure RtfButtonClick(Sender: TObject);
    procedure PdfButtonClick(Sender: TObject);
    procedure PrintButtonClick(Sender: TObject);
    procedure PDFExportGetFooter(Sender, AExportObject: TObject; APageIndex: Integer; var AFooter: string);
  private
    FHTMLIO: TTMSFNCRichEditorHTMLIO;
    FRTFIO: TTMSFNCRichEditorRTFIO;
    FToolBarPopup: TTMSFNCRichEditorToolBarPopup;
    FFindDialog: TTMSFNCFindDialog;
    FReplaceDialog: TTMSFNCReplaceDialog;
    function ExportFile(const AExtension: string): string;
    procedure Saved(const AFileName: string);
    procedure AddLine(const AText: string);
    procedure SampleIndent;
    procedure SampleBullets;
    procedure SampleAlignment;
    procedure SampleFormat;
    procedure SampleManyLines;
    procedure SampleImages;
    procedure DoFind(Sender: TObject; AFindText: string; var AFound: Boolean);
    procedure DoFindNext(Sender: TObject; AFindText: string; var AFound: Boolean);
    procedure DoReplaceFind(Sender: TObject; AFindText: string);
    procedure DoReplace(Sender: TObject; AFindText, AReplaceText: string);
    procedure DoReplaceAll(Sender: TObject; AFindText, AReplaceText: string);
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
  PDFExport.Options.Header := 'TMS FNC RichEditor PDF Export';
  PrintExport.Options.PageNumber := pnHeader;

  { HTML and RTF files, find and replace, and a formatting tool bar that pops up at a selection }
  FHTMLIO := TTMSFNCRichEditorHTMLIO.Create(Self);
  FHTMLIO.RichEditor := Editor;
  FRTFIO := TTMSFNCRichEditorRTFIO.Create(Self);
  FRTFIO.RichEditor := Editor;
  FToolBarPopup := TTMSFNCRichEditorToolBarPopup.Create(Self);
  FToolBarPopup.RichEditor := Editor;
  FFindDialog := TTMSFNCFindDialog.Create(Self);
  FFindDialog.OnFind := DoFind;
  FFindDialog.OnFindNext := DoFindNext;
  FReplaceDialog := TTMSFNCReplaceDialog.Create(Self);
  FReplaceDialog.OnFind := DoReplaceFind;
  FReplaceDialog.OnFindNext := DoReplaceFind;
  FReplaceDialog.OnReplace := DoReplace;
  FReplaceDialog.OnReplaceAll := DoReplaceAll;
  SampleComboChange(Self);
end;

procedure TForm1.SampleComboChange(Sender: TObject);
begin
  Editor.Clear;
  case SampleCombo.ItemIndex of
    0: Editor.LoadFromTextFile('bellogallico.txt');
    1: SampleIndent;
    2: SampleBullets;
    3: SampleAlignment;
    4: SampleFormat;
    5: SampleManyLines;
    6: SampleImages;
  end;
  Editor.ClearSelection;
  Editor.ClearCaret;
  ShowLastAction('Sample: ' + SampleCombo.Text);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if OpenCheck.Checked then
    ShowLastAction('Saved files open in their application')
  else
    ShowLastAction('Saved files stay in the temporary folder');
end;

procedure TForm1.AddLine(const AText: string);
begin
  Editor.AddText(AText);
  Editor.AddLineBreak;
end;

procedure TForm1.SampleIndent;
begin
  AddLine('First indent');
  AddLine('First indent');
  Editor.SelectText(0, 24);
  Editor.SetSelectionIndent(50);
  Editor.AddText('Second larger indent');
  Editor.SelectText(26, 20);
  Editor.SetSelectionIndent(150);
end;

procedure TForm1.SampleBullets;
begin
  AddLine('First bullet type:');
  AddLine('Item 1');
  AddLine('Item 2');
  Editor.SelectText(20, 16);
  Editor.SetSelectionBullets(btCircle);
  Editor.AddLineBreak;
  AddLine('Second bullet type:');
  AddLine('Item 1');
  AddLine('Item 2');
  Editor.SelectText(60, 16);
  Editor.SetSelectionBullets(btStar);
end;

{ one line per alignment; a line and its line break take its length + 2 }
procedure TForm1.SampleAlignment;
const
  Lines: array[0..2] of string = ('Left justified line', 'Centered line', 'Right justified line');
  Alignments: array[0..2] of TAlignment = (taLeftJustify, taCenter, taRightJustify);
var
  i, start: Integer;
begin
  start := 0;
  for i := 0 to High(Lines) do
  begin
    AddLine(Lines[i]);
    Editor.SelectText(start, start + Length(Lines[i]));
    Editor.SetSelectionAttribute(Alignments[i]);
    start := start + Length(Lines[i]) + 2;
  end;
end;

procedure TForm1.SampleFormat;
begin
  Editor.AddText('This is sample formatted text with bold, italic, underline, strikethrough');
  Editor.SelectText(35, 4);
  Editor.SetSelectionBold(True);
  Editor.SelectText(41, 6);
  Editor.SetSelectionItalic(True);
  Editor.SelectText(49, 9);
  Editor.SetSelectionUnderline(True);
  Editor.SelectText(60, 13);
  Editor.SetSelectionStrikeOut(True);
  Editor.SelectText(15, 9);
  Editor.SetSelectionColor(gcGreen);
  Editor.SelectText(25, 4);
  Editor.SetSelectionColor(gcRed);
  Editor.SetSelectionBkColor(gcYellow);
end;

procedure TForm1.SampleManyLines;
var
  i: Integer;
begin
  Editor.BeginUpdate;
  for i := 0 to 400 do
    AddLine('This is line nr. ' + IntToStr(i) + ' in the rich text editor');
  Editor.EndUpdate;
end;

procedure TForm1.SampleImages;
const
  Captions: array[0..4] of string = ('Car (PNG)', 'Grammophone (ICO)', 'Toothpaste (BMP)', 'Beach (JPEG)', 'GIFImage (GIF)');
  Files: array[0..4] of string = ('car.png', 'grammo.ico', 'toothpaste.bmp', 'beach.jpg', 'gifimage.gif');
var
  i: Integer;
begin
  for i := 0 to High(Files) do
  begin
    AddLine(Captions[i]);
    Editor.AddImage(Files[i]);
    Editor.AddLineBreak;
  end;
end;

function TForm1.ExportFile(const AExtension: string): string;
begin
  Result := TPath.Combine(TPath.GetTempPath, 'richeditorexport' + AExtension);
end;

procedure TForm1.Saved(const AFileName: string);
begin
  ShowLastAction('Saved ' + AFileName);
  if OpenCheck.Checked then
    TTMSFNCUtils.OpenFile(AFileName);
end;

procedure TForm1.HtmlButtonClick(Sender: TObject);
begin
  FHTMLIO.Save(ExportFile('.html'));
  Saved(ExportFile('.html'));
end;

procedure TForm1.RtfButtonClick(Sender: TObject);
begin
  FRTFIO.Save(ExportFile('.rtf'));
  Saved(ExportFile('.rtf'));
end;

procedure TForm1.PdfButtonClick(Sender: TObject);
begin
  PDFExport.Options.OpenInPDFReader := False;
  PDFExport.Save(ExportFile('.pdf'));
  Saved(ExportFile('.pdf'));
end;

procedure TForm1.PrintButtonClick(Sender: TObject);
var
  dialog: TPrintDialog;
begin
  dialog := TPrintDialog.Create(nil);
  try
    if dialog.Execute then
      PrintExport.Print;
  finally
    dialog.Free;
  end;
end;

procedure TForm1.PDFExportGetFooter(Sender, AExportObject: TObject; APageIndex: Integer; var AFooter: string);
begin
  AFooter := 'Page ' + IntToStr(APageIndex + 1);
end;

procedure TForm1.FindButtonClick(Sender: TObject);
begin
  FFindDialog.Execute(False);
end;

procedure TForm1.ReplaceButtonClick(Sender: TObject);
begin
  FReplaceDialog.Execute(False);
end;

procedure TForm1.DoFind(Sender: TObject; AFindText: string; var AFound: Boolean);
begin
  AFound := Editor.FindFirst(AFindText);
end;

procedure TForm1.DoFindNext(Sender: TObject; AFindText: string; var AFound: Boolean);
begin
  AFound := Editor.FindNext;
end;

procedure TForm1.DoReplaceFind(Sender: TObject; AFindText: string);
begin
  Editor.Find(AFindText);
end;

procedure TForm1.DoReplace(Sender: TObject; AFindText, AReplaceText: string);
begin
  Editor.Replace(AFindText, AReplaceText);
end;

procedure TForm1.DoReplaceAll(Sender: TObject; AFindText, AReplaceText: string);
begin
  Editor.ReplaceAll(AFindText, AReplaceText);
end;

end.
