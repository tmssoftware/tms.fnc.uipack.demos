inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Filtering'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Filtering'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Filtering'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Filter from code while you type, or with the filter buttons in the column headers'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object CodeCaption: TTMSFNCHTMLText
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
      Text = '<b>Filter in code</b>'
    end
    object BrandLabel: TTMSFNCHTMLText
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
      Text = 'Brand starts with'
    end
    object BrandEdit: TTMSFNCEdit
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
      Text = ''
      OnChange = BrandEditChange
    end
    object PriceLabel: TTMSFNCHTMLText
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
      Text = 'Price starts with'
    end
    object PriceEdit: TTMSFNCEdit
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
      Text = ''
      OnChange = PriceEditChange
    end
    object AButton: TTMSFNCButton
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
      Text = 'Brands starting with A'
      OnClick = AButtonClick
    end
    object ClearButton: TTMSFNCButton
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
      Text = 'Clear the filter'
      OnClick = ClearButtonClick
    end
    object HeaderCaption: TTMSFNCHTMLText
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
      Text = '<b>Filter in the grid</b>'
    end
    object HeaderNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 258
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
      Text = 'A filter button in a column header lists the values of that column.'
    end
    object FilterButtonsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 298
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Filter buttons in the headers'
      WordWrapping = True
      OnChange = SettingChange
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
      Options.Filtering.Enabled = True
      Options.IO.StartColumn = 1
      Options.IO.StartRow = 1
      OnGetCellProperties = GridGetCellProperties
    end
  end
end
