inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Memo'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Code editor'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Syntax highlighting, code completion and breakpoints in TTMSFNCMemo'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object FindCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 12
      Width = 232
      Height = 20
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Find and replace</b>'
    end
    object FindLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Find'
    end
    object FindEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 56
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Button'
    end
    object ReplaceLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 94
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Replace with'
    end
    object ReplaceEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 114
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'TTMSFNCButton'
    end
    object FindButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 148
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Find next'
      OnClick = FindButtonClick
    end
    object ReplaceButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 188
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Replace next'
      OnClick = ReplaceButtonClick
    end
    object LookCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 234
      Width = 232
      Height = 20
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Look</b>'
    end
    object ThemeCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 258
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Visual Studio - Light'
        'Visual Studio - Dark'
        'High contrast - Dark')
      ItemIndex = 0
      OnChange = LookChange
    end
    object FontCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 294
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Consolas'
        'Courier New'
        'Segoe UI')
      ItemIndex = 0
      OnChange = LookChange
    end
    object FontSizeCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 330
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        '10'
        '12'
        '14'
        '16'
        '18')
      ItemIndex = 2
      OnChange = LookChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DebugBar: TTMSFNCPanel
      Align = alTop
      Left = 16
      Top = 8
      Width = 752
      Height = 32
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object StartButton: TTMSFNCButton
        Align = alLeft
        Left = 0
        Top = 0
        Width = 72
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Text = 'Start'
        OnClick = StartButtonClick
      end
      object StepBackButton: TTMSFNCButton
        Align = alLeft
        Left = 78
        Top = 0
        Width = 72
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Text = 'Back'
        OnClick = StepBackButtonClick
      end
      object StepButton: TTMSFNCButton
        Align = alLeft
        Left = 156
        Top = 0
        Width = 72
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Text = 'Step'
        OnClick = StepButtonClick
      end
      object NextBreakpointButton: TTMSFNCButton
        Align = alLeft
        Left = 234
        Top = 0
        Width = 120
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Text = 'Next breakpoint'
        OnClick = NextBreakpointButtonClick
      end
      object StopButton: TTMSFNCButton
        Align = alLeft
        Left = 360
        Top = 0
        Width = 72
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        Text = 'Stop'
        OnClick = StopButtonClick
      end
    end
    object GutterHint: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 44
      Width = 752
      Height = 20
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Click the gutter for a breakpoint, right-click it for a bookmark; type for code completion'
    end
    object Editor: TTMSFNCMemo
      Align = alClient
      Left = 16
      Top = 68
      Width = 752
      Height = 516
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 16
      Lines.Strings = (
        'unit Main;'
        ''
        'interface'
        ''
        'uses'
        
          '  System.SysUtils, System.Types, System.UITypes, System.Classes,' +
          ' System.Variants,'
        '  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,'
        
          '  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSF' +
          'NCGraphicsTypes,'
        
          '  FMX.TMSFNCCustomControl, FMX.TMSFNCWebBrowser, FMX.TMSFNCCusto' +
          'mWEBControl,'
        
          '  FMX.TMSFNCMemo, FMX.TMSFNCToolBar, FMX.TMSFNCPageControl, FMX.' +
          'TMSFNCTabSet,'
        '  FMX.Controls.Presentation, FMX.Edit, FMX.TMSFNCComboBox,'
        '  FMX.TMSFNCCustomPicker, FMX.TMSFNCFontSizePicker;'
        ''
        'type'
        '  TForm2 = class(TForm)'
        '    DemoPages: TTMSFNCPageControl;'
        '    TMSFNCPageControl1Page0: TTMSFNCPageControlContainer;'
        '    TMSFNCPageControl1Page1: TTMSFNCPageControlContainer;'
        '    TMSFNCPageControl1Page2: TTMSFNCPageControlContainer;'
        '    TMSFNCToolBar1: TTMSFNCToolBar;'
        '    BasicMemo: TTMSFNCMemo;'
        '    OpenFile: TTMSFNCToolBarButton;'
        '    SaveFile: TTMSFNCToolBarButton;'
        '    Search: TTMSFNCToolBarButton;'
        '    OpenDialog1: TOpenDialog;'
        '    FIndEdit: TEdit;'
        '    Replace: TTMSFNCToolBarButton;'
        '    ReplaceEdit: TEdit;'
        '    TMSFNCToolBarFontNamePicker1: TTMSFNCToolBarFontNamePicker;'
        '    TMSFNCFontSizePicker1: TTMSFNCFontSizePicker;'
        '    ThemeComboBox: TTMSFNCComboBox;'
        '    CodeCompletionMemo: TTMSFNCMemo;'
        '    BreakpointsMemo: TTMSFNCMemo;'
        '    TMSFNCToolBar2: TTMSFNCToolBar;'
        '    StartDebug: TTMSFNCToolBarButton;'
        '    StepPrevious: TTMSFNCToolBarButton;'
        '    StepNext: TTMSFNCToolBarButton;'
        '    SkipToBreakPoint: TTMSFNCToolBarButton;'
        '    StopDebugging: TTMSFNCToolBarButton;'
        '    procedure OpenFileClick(Sender: TObject);'
        '    procedure SaveFileClick(Sender: TObject);'
        '    procedure SearchClick(Sender: TObject);'
        '    procedure ReplaceClick(Sender: TObject);'
        
          '    procedure TMSFNCToolBarFontNamePicker1FontNameSelected(Sende' +
          'r: TObject;'
        '      AFontName: string);'
        
          '    procedure TMSFNCFontSizePicker1FontSizeSelected(Sender: TObj' +
          'ect;'
        '      AFontSize: Single);'
        
          '    procedure ThemeComboBoxItemSelected(Sender: TObject; AText: ' +
          'string;'
        '      AItemIndex: Integer);'
        '    procedure FormCreate(Sender: TObject);'
        
          '    procedure CodeCompletionMemoGetCodeCompletion(Sender: TObjec' +
          't; Token: string;'
        '      CustomCompletionList: TTMSFNCMemoCodeCompletion;'
        '      Position: TTMSFNCMemoCaretPosition);'
        
          '    procedure BreakpointsMemoGutterClick(Sender: TObject; LineNu' +
          'mber: Integer);'
        
          '    procedure BreakpointsMemoGutterRightClick(Sender: TObject; L' +
          'ineNumber: Integer);'
        '    procedure StartDebugClick(Sender: TObject);'
        '    procedure StepPreviousClick(Sender: TObject);'
        '    procedure StepNextClick(Sender: TObject);'
        '    procedure SkipToBreakPointClick(Sender: TObject);'
        '    procedure StopDebuggingClick(Sender: TObject);'
        '  private'
        '    { Private declarations }'
        '    FActiveLine: Integer;'
        '  public'
        '    { Public declarations }'
        '  end;'
        ''
        'var'
        '  Form2: TForm2;'
        ''
        'implementation'
        ''
        '{$R *.fmx}'
        ''
        'procedure TForm2.FormCreate(Sender: TObject);'
        'begin'
        
          '  TMSFNCToolBarFontNamePicker1.SelectedFontName := BasicMemo.Fon' +
          't.Name;'
        '  TMSFNCFontSizePicker1.SelectedFontSize := BasicMemo.Font.Size;'
        'end;'
        ''
        
          'procedure TForm2.ThemeComboBoxItemSelected(Sender: TObject; ATex' +
          't: string;'
        '  AItemIndex: Integer);'
        'begin'
        '  case AITemIndex of'
        '    0: BasicMemo.Theme := TTMSFNCMemoTheme.mtVisualStudio;'
        '    1: BasicMemo.Theme := TTMSFNCMemoTheme.mtVisualStudioDark;'
        '    2: BasicMemo.Theme := TTMSFNCMemoTheme.mtHighContrastDark;'
        '  end;'
        'end;'
        ''
        
          'procedure TForm2.TMSFNCFontSizePicker1FontSizeSelected(Sender: T' +
          'Object;'
        '  AFontSize: Single);'
        'begin'
        '  BasicMemo.Font.Size := AFontSize;'
        'end;'
        ''
        
          'procedure TForm2.CodeCompletionMemoGetCodeCompletion(Sender: TOb' +
          'ject; Token: string;'
        '  CustomCompletionList: TTMSFNCMemoCodeCompletion;'
        '  Position: TTMSFNCMemoCaretPosition);'
        'begin'
        '  CustomCompletionList.Add('#39'console.log'#39');'
        '  CustomCompletionList.Add('#39'IntToStr('#39');'
        '  CustomCompletionList.Add('#39'StrToInt('#39');'
        'end;'
        ''
        
          'procedure TForm2.BreakpointsMemoGutterClick(Sender: TObject; Lin' +
          'eNumber: Integer);'
        'begin'
        
          '  BreakPointsMemo.BreakPoints[LineNumber] := not BreakPointsMemo' +
          '.BreakPoints[LineNumber];'
        'end;'
        ''
        
          'procedure TForm2.BreakpointsMemoGutterRightClick(Sender: TObject' +
          ';'
        '  LineNumber: Integer);'
        'begin'
        
          '  BreakPointsMemo.BookMarks[LineNumber] := not BreakPointsMemo.B' +
          'ookMarks[LineNumber];'
        'end;'
        ''
        'procedure TForm2.OpenFileClick(Sender: TObject);'
        'begin'
        '  if OpenDialog1.Execute then'
        '    BasicMemo.Lines.LoadFromFile(OpenDialog1.Files[0]);'
        'end;'
        ''
        'procedure TForm2.SaveFileClick(Sender: TObject);'
        'begin'
        '  if OpenDialog1.Files.Count > 0 then'
        '    BasicMemo.Lines.SaveToFile(OpenDialog1.Files[0])'
        '  else'
        '  begin'
        '    if OpenDialog1.Execute then'
        '      BasicMemo.Lines.SaveToFile(OpenDialog1.Files[0]);'
        '  end;'
        'end;'
        ''
        'procedure TForm2.SearchClick(Sender: TObject);'
        'begin'
        '  BasicMemo.FindNext(FindEdit.Text);'
        'end;'
        ''
        'procedure TForm2.ReplaceClick(Sender: TObject);'
        'begin'
        '  BasicMemo.ReplaceNext(FindEdit.Text, ReplaceEdit.Text);'
        'end;'
        ''
        'procedure TForm2.StartDebugClick(Sender: TObject);'
        'var'
        '  i: Integer;'
        'begin'
        '  for i := 0 to BreakPointsMemo.Lines.Count -1 do'
        '  begin'
        '    if BreakPointsMemo.BreakPoints[i] = true then'
        '    begin'
        '      FActiveLine := i;'
        '      BreakPointsMemo.LineHighlight[i] := true;'
        '      exit;'
        '    end;'
        '  end;'
        ''
        '  TTMSFNCUtils.Message('#39'no breakpoints found'#39');'
        'end;'
        ''
        'procedure TForm2.StepPreviousClick(Sender: TObject);'
        'begin'
        '  BreakPointsMemo.LineHighlight[FActiveLine] := false;'
        ''
        '  if FActiveLine = 0 then'
        '    FActiveLine := BreakPointsMemo.Lines.Count -1'
        '  else'
        '    dec(FActiveLIne);'
        '  BreakPointsMemo.LineHighlight[FActiveLine] := true;'
        'end;'
        ''
        'procedure TForm2.StepNextClick(Sender: TObject);'
        'begin'
        '  BreakPointsMemo.LineHighlight[FActiveLine] := false;'
        ''
        '  if FActiveLine = BreakPointsMemo.Lines.Count -1 then'
        '    FActiveLine := 0'
        '  else'
        '    inc(FActiveLIne);'
        ''
        '  BreakPointsMemo.LineHighlight[FActiveLine] := true;'
        'end;'
        ''
        'procedure TForm2.SkipToBreakPointClick(Sender: TObject);'
        'var'
        '  i: Integer;'
        'begin'
        '  BreakPointsMemo.LineHighlight[FActiveLine] := false;'
        '  inc(FActiveLine);'
        '  for i := FActiveLine to BreakPointsMemo.Lines.Count -1 do'
        '  begin'
        '    if BreakPointsMemo.BreakPoints[i] = true then'
        '    begin'
        '      FActiveLine := i;'
        '      BreakPointsMemo.LineHighlight[i] := true;'
        '      exit;'
        '    end;'
        '  end;'
        ''
        
          '  i := TTMSFNCUtils.Message('#39'no breakpoints found! Go to beginni' +
          'ng of file?'#39', TMsgDlgType.mtInformation, mbYesNo, 0 );'
        ''
        '  if i = 6 then'
        '  begin'
        '    StartDebugClick(Self);'
        '  end;'
        ''
        'end;'
        ''
        'procedure TForm2.StopDebuggingClick(Sender: TObject);'
        'begin'
        '  BreakPointsMemo.LineHighlight[FActiveLine] := false;'
        'end;'
        ''
        
          'procedure TForm2.TMSFNCToolBarFontNamePicker1FontNameSelected(Se' +
          'nder: TObject;'
        '  AFontName: string);'
        'begin'
        '  BasicMemo.Font.Name := AFontName;'
        'end;'
        ''
        'end.')
      Options.GlyphMargin = True
      OnGetCodeCompletion = EditorGetCodeCompletion
      OnGutterClick = EditorGutterClick
      OnGutterRightClick = EditorGutterRightClick
    end
  end
end
