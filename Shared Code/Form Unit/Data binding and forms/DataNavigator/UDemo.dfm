inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataNavigator'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Data binding and forms'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'DataNavigator'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A data navigator and a grid on one data source: the buttons follow the state of the dataset'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ButtonsCaption: TTMSFNCHTMLText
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
      Text = '<b>Buttons</b>'
    end
    object FirstCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'First'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PriorCheck: TTMSFNCCheckBox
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
      Text = 'Prior'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NextCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Next'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LastCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Last'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InsertCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 148
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Insert'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DeleteCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 176
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Delete'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 204
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Edit'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PostCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 232
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Post'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CancelCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 260
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Cancel'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RefreshCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 288
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Refresh'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 330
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
    object HorizontalRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 354
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Orientation'
      Text = 'Horizontal above the grid'
      WordWrapping = True
      OnChange = SettingChange
    end
    object VerticalRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 382
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Orientation'
      Text = 'Vertical next to the grid'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ConfirmCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 410
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Confirm before deleting'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AppendCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 438
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Insert appends at the end'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DatasetCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 480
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
      Text = '<b>Dataset</b>'
    end
    object DatasetText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 504
      Width = 232
      Height = 24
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
      Text = ''
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object NavHolder: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 44
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object Navigator: TTMSFNCDataNavigator
        Align = alClient
        Left = 0
        Top = 0
        Width = 796
        Height = 36
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 8
        OnButtonClick = NavigatorButtonClick
      end
    end
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 44
      Width = 804
      Height = 572
    end
  end
end
