inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - RichEditor'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Rich text editor'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Edit formatted text, load a sample, find and replace, save as HTML or RTF, export to PDF or print'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SampleCaption: TTMSFNCHTMLText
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
      Text = '<b>Sample</b>'
    end
    object SampleCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Text file'
        'Indent'
        'Bullets'
        'Alignment'
        'Format'
        'Many lines'
        'Images'
        'Empty')
      ItemIndex = 0
      OnChange = SampleComboChange
    end
    object FindCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 80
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
      Text = '<b>Find and replace</b>'
    end
    object FindButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 104
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Find...'
      OnClick = FindButtonClick
    end
    object ReplaceButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 144
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Replace...'
      OnClick = ReplaceButtonClick
    end
    object SaveCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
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
      Text = '<b>Save and export</b>'
    end
    object HtmlButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save as HTML'
      OnClick = HtmlButtonClick
    end
    object RtfButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 254
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save as RTF'
      OnClick = RtfButtonClick
    end
    object PdfButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 294
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to PDF'
      OnClick = PdfButtonClick
    end
    object PrintButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 334
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print...'
      OnClick = PrintButtonClick
    end
    object OpenCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 366
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open the file after saving'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SaveNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 398
      Width = 232
      Height = 58
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The files go to the temporary folder; select text for the formatting tool bar.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ToolBars: TTMSFNCPanel
      Align = alTop
      Width = 929
      Height = 80
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabOrder = 0
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object EditToolBar: TTMSFNCRichEditorEditToolBar
        Left = 8
        Top = 6
        Width = 210
        Height = 30
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Appearance.Fill.Kind = gfkGradient
        CompactBitmaps = <>
        CompactAppearance.NormalFill.Kind = gfkGradient
        CompactAppearance.HoverFill.Kind = gfkGradient
        CompactAppearance.DownFill.Kind = gfkGradient
        QuickMenuButtonAppearance.NormalFill.Kind = gfkGradient
        QuickMenuButtonAppearance.HoverFill.Kind = gfkGradient
        QuickMenuButtonAppearance.DownFill.Kind = gfkGradient
        Text = ''
        OptionsMenu.ShowButton = False
        RichEditor = Editor
      end
      object FormatToolBar: TTMSFNCRichEditorFormatToolBar
        Left = 8
        Top = 42
        Width = 692
        Height = 30
        TabOrder = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Appearance.Fill.Kind = gfkGradient
        CompactBitmaps = <>
        CompactAppearance.NormalFill.Kind = gfkGradient
        CompactAppearance.HoverFill.Kind = gfkGradient
        CompactAppearance.DownFill.Kind = gfkGradient
        QuickMenuButtonAppearance.NormalFill.Kind = gfkGradient
        QuickMenuButtonAppearance.HoverFill.Kind = gfkGradient
        QuickMenuButtonAppearance.DownFill.Kind = gfkGradient
        Text = ''
        OptionsMenu.ShowButton = False
        RichEditor = Editor
      end
    end
    object Ruler: TTMSFNCRichEditorHorizontalRuler
      Align = alTop
      Top = 100
      Width = 696
      Height = 31
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabOrder = 1
      Appearance.Font.Charset = DEFAULT_CHARSET
      Appearance.Font.Height = -11
      Appearance.Font.Name = 'Tahoma'
      Appearance.Font.Style = []
      Layout.AutoPosition = True
      Layout.AutoWidth = True
      Layout.RightMargin = 40
      RichEditor = Editor
      Stroke.Kind = gskNone
      Tabs = <>
    end
    object Editor: TTMSFNCRichEditor
      Top = 140
      Width = 688
      Height = 533
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 16
      TabOrder = 0
      Align = alClient
      Cursor = crIBeam
      HorzScrollBar.Tracking = True
      VertScrollBar.Range = 6
      VertScrollBar.Tracking = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      TabStop = True
      ParentFont = False
      Version = '1.8.5.3'
    end
  end
  object PDFExport: TTMSFNCRichEditorPDFIO
    Left = 192
    Top = 240
    Width = 26
    Height = 26
    Visible = True
    RichEditor = Editor
    Options.DefaultFont.Name = 'Arial'
    Options.Header = 'TMS PDF Header'
    Options.Footer = 'TMS PDF Footer'
    Options.Margins.Left = 20.000000000000000000
    Options.Margins.Top = 50.000000000000000000
    Options.Margins.Right = 20.000000000000000000
    Options.Margins.Bottom = 50.000000000000000000
    Options.HeaderFont.Name = 'Arial'
    Options.FooterFont.Name = 'Arial'
    Options.HeaderMargins.Left = 5.000000000000000000
    Options.HeaderMargins.Top = 5.000000000000000000
    Options.HeaderMargins.Right = 5.000000000000000000
    Options.HeaderMargins.Bottom = 5.000000000000000000
    Options.FooterMargins.Left = 5.000000000000000000
    Options.FooterMargins.Top = 5.000000000000000000
    Options.FooterMargins.Right = 5.000000000000000000
    Options.FooterMargins.Bottom = 5.000000000000000000
    Options.PageNumberMargins.Left = 10.000000000000000000
    Options.PageNumberMargins.Top = 5.000000000000000000
    Options.PageNumberMargins.Right = 10.000000000000000000
    Options.PageNumberMargins.Bottom = 5.000000000000000000
    Options.PageNumberFont.Name = 'Arial'
    OnGetFooter = PDFExportGetFooter
  end
  object PrintExport: TTMSFNCRichEditorPrintIO
    Left = 192
    Top = 280
    Width = 26
    Height = 26
    Visible = True
    Options.DefaultFont.Charset = DEFAULT_CHARSET
    Options.DefaultFont.Height = -11
    Options.DefaultFont.Name = 'Tahoma'
    Options.DefaultFont.Style = []
    Options.FooterFont.Charset = DEFAULT_CHARSET
    Options.FooterFont.Height = -11
    Options.FooterFont.Name = 'Tahoma'
    Options.FooterFont.Style = []
    Options.FooterMargins.Left = 20.000000000000000000
    Options.FooterMargins.Top = 10.000000000000000000
    Options.FooterMargins.Right = 20.000000000000000000
    Options.FooterMargins.Bottom = 10.000000000000000000
    Options.HeaderFont.Charset = DEFAULT_CHARSET
    Options.HeaderFont.Height = -11
    Options.HeaderFont.Name = 'Tahoma'
    Options.HeaderFont.Style = []
    Options.HeaderMargins.Left = 20.000000000000000000
    Options.HeaderMargins.Top = 10.000000000000000000
    Options.HeaderMargins.Right = 20.000000000000000000
    Options.HeaderMargins.Bottom = 10.000000000000000000
    Options.Margins.Left = 20.000000000000000000
    Options.Margins.Top = 50.000000000000000000
    Options.Margins.Right = 20.000000000000000000
    Options.Margins.Bottom = 50.000000000000000000
    Options.PageNumber = pnNone
    Options.PageNumberFont.Charset = DEFAULT_CHARSET
    Options.PageNumberFont.Height = -11
    Options.PageNumberFont.Name = 'Tahoma'
    Options.PageNumberFont.Style = []
    Options.PageNumberFormat = '%d'
    Options.PageNumberMargins.Left = 20.000000000000000000
    Options.PageNumberMargins.Top = 10.000000000000000000
    Options.PageNumberMargins.Right = 20.000000000000000000
    Options.PageNumberMargins.Bottom = 10.000000000000000000
    RichEditor = Editor
  end
end
