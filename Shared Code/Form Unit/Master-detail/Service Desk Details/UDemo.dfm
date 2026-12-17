inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Service Desk Details'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Master-detail'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Service Desk Details'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One detail view beside a tree, a grid, a ticket board and a list, with sections, badges and editing'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object MasterCaption: TTMSFNCHTMLText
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
      Text = '<b>Master</b>'
    end
    object CustomersRadio: TTMSFNCRadioButton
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
      GroupName = 'master'
      Text = 'Customers and their tickets'
      WordWrapping = True
      OnChange = MasterChange
    end
    object GridRadio: TTMSFNCRadioButton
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
      GroupName = 'master'
      Text = 'Customer grid'
      WordWrapping = True
      OnChange = MasterChange
    end
    object BoardRadio: TTMSFNCRadioButton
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
      GroupName = 'master'
      Text = 'Ticket board'
      WordWrapping = True
      OnChange = MasterChange
    end
    object AgentsRadio: TTMSFNCRadioButton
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
      GroupName = 'master'
      Text = 'Agents (no database)'
      WordWrapping = True
      OnChange = MasterChange
    end
    object TemplateCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 162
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
      Text = '<b>Show the records as</b>'
    end
    object GridTplRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'template'
      Text = 'Grid of the detail records'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FormTplRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'template'
      Text = 'Form of one record'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CardsTplRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'template'
      Text = 'Cards'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TabsTplRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 270
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'template'
      Text = 'Tabs'
      WordWrapping = True
      OnChange = SettingChange
    end
    object WhereCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 312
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
      Text = '<b>Where</b>'
    end
    object WhereSeg: TTMSFNCSegmentedControl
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
      Items = <
        item
          Text = 'Right'
        end
        item
          Text = 'Below'
        end
        item
          Text = 'Replace'
        end
        item
          Text = 'Rows'
        end>
      SegmentAppearance.HorizontalPadding = 2
      ItemIndex = 0
      OnChange = SettingChange
    end
    object DetailCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 382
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
      Text = '<b>Detail</b>'
    end
    object BarModeSeg: TTMSFNCSegmentedControl
      Align = alTop
      Left = 14
      Top = 406
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Text = 'No sections'
        end
        item
          Text = 'Tabs'
        end
        item
          Text = 'Stack'
        end
        item
          Text = 'List'
        end>
      SegmentAppearance.HorizontalPadding = 2
      ItemIndex = 1
      OnChange = SettingChange
    end
    object ToolBarCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 446
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Tool bar: search, Add, count'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditingCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 474
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Edit in the detail'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object BottomHost: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 336
      Width = 804
      Height = 280
      TabStop = False
      Visible = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
    end
    object BottomSplitter: TTMSFNCSplitter
      Align = alBottom
      Left = 0
      Top = 328
      Width = 804
      Height = 8
      Visible = False
    end
    object RightHost: TTMSFNCPanel
      Align = alRight
      Left = 324
      Top = 0
      Width = 480
      Height = 328
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object DetailView: TTMSFNCDetailView
        Align = alClient
        Left = 0
        Top = 0
        Width = 480
        Height = 328
        OnGetDetailData = ViewGetDetailData
        OnAddRecord = ViewAddRecord
      end
    end
    object RightSplitter: TTMSFNCSplitter
      Align = alRight
      Left = 316
      Top = 0
      Width = 8
      Height = 328
    end
    object MasterHost: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 316
      Height = 328
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object Tree: TTMSFNCTreeView
        Align = alClient
        Left = 0
        Top = 0
        Width = 316
        Height = 328
      end
      object Board: TTMSFNCKanbanBoard
        Align = alClient
        Left = 0
        Top = 0
        Width = 316
        Height = 328
        Visible = False
      end
      object AgentList: TTMSFNCListBox
        Align = alClient
        Left = 0
        Top = 0
        Width = 316
        Height = 328
        Visible = False
      end
      object CustomerGrid: TTMSFNCDataGrid
        Align = alClient
        Left = 0
        Top = 0
        Width = 316
        Height = 328
        Visible = False
      end
    end
  end
end
