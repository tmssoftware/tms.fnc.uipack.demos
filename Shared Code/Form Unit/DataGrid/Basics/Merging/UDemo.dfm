inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Merging'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Merging'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Select a range of cells and merge it into one cell, or split a merged cell again'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object MergeCaption: TTMSFNCHTMLText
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
      Text = '<b>Merge</b>'
    end
    object MergeNote: TTMSFNCHTMLText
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
      Text = 'Drag over cells to select a range. A click on a merged cell selects all of it.'
    end
    object MergeButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 102
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Merge the selection'
      OnClick = MergeButtonClick
    end
    object SplitButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 142
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Split the selected cell'
      OnClick = SplitButtonClick
    end
    object SplitAllButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 182
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Split every cell'
      OnClick = SplitAllButtonClick
    end
    object GridCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 228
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
      Text = '<b>Grid</b>'
    end
    object SortCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 252
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Sort on a click on a header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FixedCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Fixed first column'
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
      Options.IO.StartColumn = 1
      Options.IO.StartRow = 1
      Options.Selection.Mode = gsmCellRange
      Options.Sorting.Enabled = True
    end
  end
end
