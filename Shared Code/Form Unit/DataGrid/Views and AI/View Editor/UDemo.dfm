inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - View Editor'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Views and AI'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'View Editor'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'End users filter, sort, group and format the grid by hand or in words, and keep it as a named view'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object EditorCaption: TTMSFNCHTMLText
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
      Text = '<b>Editor</b>'
    end
    object PaneRadio: TTMSFNCRadioButton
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
      GroupName = 'Editor'
      Text = 'Pane next to the grid'
      WordWrapping = True
      OnChange = SettingChange
    end
    object WindowRadio: TTMSFNCRadioButton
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
      GroupName = 'Editor'
      Text = 'Window'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PagesCaption: TTMSFNCHTMLText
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
      Text = '<b>Pages</b>'
    end
    object FilterCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Filter'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SortCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 156
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Sort'
      WordWrapping = True
      OnChange = SettingChange
    end
    object GroupCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 182
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Group and totals'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FormatsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 208
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Formats'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ColumnsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 234
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Columns'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ViewsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 260
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Views'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PrintCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 286
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Print'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PartsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 326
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
      Text = '<b>Parts</b>'
    end
    object PromptCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 350
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Request in words (demo model)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PreviewCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 376
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Preview and Undo'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PickerCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 402
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'View picker'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object GridBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 40
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ViewButton: TTMSFNCButton
        Align = alRight
        Left = 694
        Top = 4
        Width = 110
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        Text = 'View...'
        OnClick = ViewClick
      end
      object GridTitle: TTMSFNCHTMLText
        Align = alClient
        Left = 0
        Top = 8
        Width = 686
        Height = 24
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Orders</b>'
      end
    end
    object GridHint: TTMSFNCHTMLText
      Align = alTop
      Left = 0
      Top = 40
      Width = 804
      Height = 40
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 8
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Try: View..., then type "late orders in Europe, biggest first" or add the conditions Status is Late and Region is Europe by hand; save the result as a view.'
    end
    object OrdersGrid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 88
      Width = 804
      Height = 528
      DataSource = ShowcaseData.OrderListSource
      DataOptions.AllowDelete = False
      DataOptions.AllowInsert = False
      DataOptions.NewRowLine = False
      DataOptions.LoadMode = gdslmAllRecords
      Options.Selection.Mode = gsmSingleRow
      Options.Sorting.Enabled = True
      Options.Filtering.Enabled = True
    end
  end
  object AIService: TTMSFNCAIService
    Left = 660
    Top = 560
    Active = True
    Profiles = <
      item
        Name = 'Default'
      end>
    Privacy.DataLevel = aspSchemaAndSamples
    Privacy.RequireUserConsent = False
  end
  object OrdersCompanion: TTMSFNCAICompanion
    Left = 760
    Top = 560
    Target = OrdersGrid
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    Surfaces = []
    OnStatusChanged = CompanionStatusChanged
  end
  object OrdersViewEditor: TTMSFNCDataGridViewEditor
    Left = 860
    Top = 560
    DataGrid = OrdersGrid
    Service = AIService
    OnLayoutSaved = ViewSaved
    OnLayoutLoaded = ViewLoaded
    OnClose = EditorClose
  end
end
