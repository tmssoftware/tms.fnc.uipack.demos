inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid AutoFill'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'AutoFill'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Select cells with seed values (rows 1-2), then drag the fill handle at the selection corner to fill a series'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object FillCaption: TTMSFNCHTMLText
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
      Text = '<b>Fill handle</b>'
    end
    object FillNote: TTMSFNCHTMLText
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
      Text = 'Select seed cells in rows 1 and 2 and drag the handle at the corner of the selection down.'
    end
    object HandleCheck: TTMSFNCCheckBox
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
      Text = 'Fill handle on the selection'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CodeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 136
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
      Text = '<b>Fill in code</b>'
    end
    object FillNumbersButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 160
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Fill the numbers'
      OnClick = FillNumbersButtonClick
    end
    object FillDatesButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 200
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Fill the dates'
      OnClick = FillDatesButtonClick
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 240
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reset the data'
      OnClick = ResetButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      ColumnCount = 9
      FixedColumnCount = 0
      FixedRowCount = 1
      RowCount = 20
      DefaultColumnWidth = 110
      Options.Column.Stretching.Enabled = True
      Options.Selection.AutoFill = True
      Options.Selection.Mode = gsmCellRange
      OnAutoFillGetCustomList = GridAutoFillGetCustomList
      OnAutoFillCalculateValue = GridAutoFillCalculateValue
    end
  end
end
