inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Printing'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Printing'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Print a grid as a graphic or print the data grid itself, with footer and page numbers'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object PrintCaption: TTMSFNCHTMLText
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
      Text = '<b>Print</b>'
    end
    object GraphicsPrintButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print as a graphic...'
      OnClick = GraphicsPrintButtonClick
    end
    object GraphicsPrintNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 72
      Width = 232
      Height = 40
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
      Text = 'TTMSFNCGraphicsPrintIO prints the grid as it is drawn, on one page.'
    end
    object GridPrintButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print the data grid...'
      OnClick = GridPrintButtonClick
    end
    object GridPrintNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 156
      Width = 232
      Height = 40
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
      Text = 'TTMSFNCDataGridPrintIO prints all rows over as many pages as needed.'
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 210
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
      Text = '<b>Options</b>'
    end
    object AsOnScreenCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 234
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print as on screen (also in a dark theme)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OptionsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 266
      Width = 232
      Height = 76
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
      Text = 'Both print a header with the page number and a footer. A dark theme prints in its light counterpart unless printed as on screen.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 16
      Top = 8
      Width = 752
      Height = 576
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 16
      ColumnCount = 6
      OnGetCellLayout = GridGetCellLayout
    end
  end
  object GraphicsPrint: TTMSFNCGraphicsPrintIO
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    Options.Footer = 'TMS FNC UI Pack - Printing'
    Options.PageNumber = pnHeader
    Options.PageNumberFormat = 'Page %d'
    Options.Margins.Left = 20
    Options.Margins.Top = 50
    Options.Margins.Right = 20
    Options.Margins.Bottom = 50
  end
  object GridPrint: TTMSFNCDataGridPrintIO
    Left = 384
    Top = 648
    Width = 26
    Height = 26
    DataGrid = Grid
    Options.Footer = 'TMS FNC UI Pack - Printing'
    Options.PageNumber = pnHeader
    Options.PageNumberFormat = 'Page %d'
    Options.Margins.Left = 20
    Options.Margins.Top = 50
    Options.Margins.Right = 20
    Options.Margins.Bottom = 50
  end
end
