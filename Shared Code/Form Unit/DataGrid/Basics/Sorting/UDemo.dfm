inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Sorting'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Sorting'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Click a column header to sort the grid, click again to reverse the order'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SortingCaption: TTMSFNCHTMLText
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
      Text = '<b>Sorting</b>'
    end
    object SortingNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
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
      Text = 'Text, numbers and prices are each compared as what they are.'
    end
    object SortCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 76
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Sort on a click on a header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CaseCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 104
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Case sensitive'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CodeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 146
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
      Text = '<b>Sort in code</b>'
    end
    object BrandButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 170
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Brand, A to Z'
      OnClick = BrandButtonClick
    end
    object PriceButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 210
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Price, highest first'
      OnClick = PriceButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      Options.IO.StartColumn = 1
      Options.IO.StartRow = 1
      Options.Sorting.Enabled = True
      OnAfterSortColumn = GridAfterSortColumn
    end
  end
end
