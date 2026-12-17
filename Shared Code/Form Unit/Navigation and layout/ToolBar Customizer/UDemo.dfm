inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ToolBar Customizer'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ToolBar Customizer'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Users hide and reorder the buttons of a tool bar and get the same tool bar the next time'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object CustomizerCaption: TTMSFNCHTMLText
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
      Text = '<b>Customizer</b>'
    end
    object HideCheck: TTMSFNCCheckBox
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
      Text = 'Users can hide buttons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReorderCheck: TTMSFNCCheckBox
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
      Text = 'Users can change the order'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OpensCaption: TTMSFNCHTMLText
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
      Text = '<b>Opens as</b>'
    end
    object PopoverRadio: TTMSFNCRadioButton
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
      GroupName = 'Opens'
      Text = 'Popover under the tool bar'
      WordWrapping = True
      OnChange = SettingChange
    end
    object WindowRadio: TTMSFNCRadioButton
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
      GroupName = 'Opens'
      Text = 'Window'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CustomizeButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 198
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Customize the tool bar...'
      OnClick = CustomizeClick
    end
    object LayoutCaption: TTMSFNCHTMLText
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
      Text = '<b>Layout</b>'
    end
    object KeepCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Keep the layout between sessions'
      WordWrapping = True
      OnChange = KeepChange
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reset to the default'
      OnClick = ResetClick
    end
    object CustomizeNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 366
      Width = 232
      Height = 100
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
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
      Text = 'Uncheck Print and drag Find after Insert table: the tool bar follows every change. Close the demo and start it again to get the same tool bar.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object EditorToolBar: TTMSFNCToolBar
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 40
      Look = lkModern
      object NewButton: TTMSFNCToolBarButton
        Left = 4
        Top = 4
        Width = 52
        Height = 32
        Text = 'New'
        OnClick = BarButtonClick
      end
      object OpenButton: TTMSFNCToolBarButton
        Left = 58
        Top = 4
        Width = 56
        Height = 32
        Text = 'Open'
        OnClick = BarButtonClick
      end
      object SaveButton: TTMSFNCToolBarButton
        Left = 116
        Top = 4
        Width = 54
        Height = 32
        Text = 'Save'
        OnClick = BarButtonClick
      end
      object PrintButton: TTMSFNCToolBarButton
        Left = 172
        Top = 4
        Width = 54
        Height = 32
        Text = 'Print'
        OnClick = BarButtonClick
      end
      object FileSeparator: TTMSFNCToolBarSeparator
        Left = 228
        Top = 4
        Width = 8
        Height = 32
      end
      object TableButton: TTMSFNCToolBarButton
        Left = 238
        Top = 4
        Width = 96
        Height = 32
        Text = 'Insert table'
        OnClick = BarButtonClick
      end
      object FindButton: TTMSFNCToolBarButton
        Left = 336
        Top = 4
        Width = 52
        Height = 32
        Text = 'Find'
        OnClick = BarButtonClick
      end
      object ImageButton: TTMSFNCToolBarButton
        Left = 390
        Top = 4
        Width = 66
        Height = 32
        Text = 'Picture'
        OnClick = BarButtonClick
      end
      object EditSeparator: TTMSFNCToolBarSeparator
        Left = 458
        Top = 4
        Width = 8
        Height = 32
      end
      object CustomizeBarButton: TTMSFNCToolBarButton
        Left = 468
        Top = 4
        Width = 96
        Height = 32
        Text = 'Customize...'
        OnClick = CustomizeClick
      end
    end
    object NotesEditor: TTMSFNCRichEditor
      Align = alClient
      Left = 0
      Top = 48
      Width = 804
      Height = 568
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
    end
  end
  object BarCustomizer: TTMSFNCToolBarCustomizer
    Left = 760
    Top = 560
    ToolBar = EditorToolBar
    OnGetControl = CustomizerGetControl
    OnClose = CustomizerClose
  end
end
