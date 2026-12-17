inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Grid'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Grids and spreadsheets'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Grid'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'The classic grid under a theme: sorting, filters, editing, a dataset adapter, PDF and print'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object LookCaption: TTMSFNCHTMLText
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
      Text = '<b>Look</b>'
    end
    object ClassicRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Look'
      Text = 'Classic'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ModernRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 64
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Look'
      Text = 'Modern'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InteractionCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 106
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
      Text = '<b>Interaction</b>'
    end
    object SortCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Sort on a header click'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FilterCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Filter drop-down in the header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Edit cells (format pop-up above the cell)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DataCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 244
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
      Text = '<b>Data</b>'
    end
    object BoundCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 268
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Bind to the orders dataset (adapter)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BoundText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 316
      Width = 232
      Height = 44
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
      Text = 'Bound, the adapter makes a column per field and writes edits back.'
    end
    object ExportCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 374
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
      Text = '<b>Export</b>'
    end
    object OnScreenCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 398
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export as on screen (dark stays dark)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PDFButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 450
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save as PDF'
      OnClick = PDFClick
    end
    object PrintButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 490
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print'
      OnClick = PrintClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ResultText: TTMSFNCHTMLText
      Align = alBottom
      Left = 0
      Top = 580
      Width = 804
      Height = 36
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = ''
    end
    object Grid: TTMSFNCGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 572
      Options.Filtering.Rows = frAll
      Options.Filtering.DropDownFixedRow = 0
      Options.Sorting.Row = 0
      Options.ColumnSize.Stretch = True
      Options.ColumnSize.StretchColumn = 2
      OnCellEditDone = CellChanged
    end
  end
end
