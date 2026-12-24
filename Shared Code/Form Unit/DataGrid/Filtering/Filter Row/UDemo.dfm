inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Filter Row'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Filtering'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Filter Row'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Type in the filter row under the column headers to filter the data, or filter from code'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object RowCaption: TTMSFNCHTMLText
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
      Text = '<b>Filter row</b>'
    end
    object RowNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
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
      Text = 'Type in the row under the headers; its button chooses how the column compares.'
    end
    object MultiColumnCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 94
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Filter on more columns at once'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HideEmptyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 122
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Hide groups a filter leaves empty'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CodeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 164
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
      Text = '<b>Filter in code</b>'
    end
    object BrandLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 188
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
      Text = 'Brand contains'
    end
    object BrandEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 208
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
      OnChange = BrandEditChange
    end
    object PriceLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 246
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
      Text = 'Price'
    end
    object PriceTypeCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 266
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      OnChange = PriceChange
    end
    object PriceEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 302
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
      OnChange = PriceChange
    end
    object AButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 336
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Brands starting with A'
      OnClick = AButtonClick
    end
    object ClearButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 376
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Clear the filter'
      OnClick = ClearButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      FixedColumnCount = 1
      Options.Column.Stretching.Enabled = True
      Options.Filtering.Controls = [gfcButton, gfcEditor]
      Options.Filtering.Enabled = True
      Options.Filtering.MultiColumn = True
      Options.Filtering.Row = 1
      Options.IO.StartColumn = 1
      Options.IO.StartRow = 1
    end
  end
end
