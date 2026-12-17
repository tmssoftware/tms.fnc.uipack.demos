inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Conditional Formatting'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Conditional Formatting'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Colour scales, data bars, icon sets and text rules driven by the cell values'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object RulesCaption: TTMSFNCHTMLText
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
      Text = '<b>Rules</b>'
    end
    object RulesNote: TTMSFNCHTMLText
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
      Text = 'The formatting reads the cell values only; edit a value and it follows.'
    end
    object ScaleCheck: TTMSFNCCheckBox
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
      Text = 'Colour scale on the sales'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TopCheck: TTMSFNCCheckBox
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
      Text = 'Top 5 sales: the whole row'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BarsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 132
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Data bars: quota, pipeline, win rate'
      WordWrapping = True
      OnChange = SettingChange
    end
    object IconsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 160
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Icon sets: deals, growth, CSAT'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ValuesCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 188
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Red and green values'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StatusCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 216
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Status text rules'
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
      ColumnCount = 11
      FixedColumnCount = 0
    end
  end
end
