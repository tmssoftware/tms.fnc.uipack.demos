inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Master-Detail Explorer'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Master-detail'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Master-Detail Explorer'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Customers with their orders and lines: detail templates, placements, peek, summary and a tree grid'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object PageCaption: TTMSFNCHTMLText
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
      Text = '<b>Page</b>'
    end
    object DatabaseRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'page'
      Text = 'Customers, orders, lines (datasets)'
      WordWrapping = True
      OnChange = PageChange
    end
    object PlainRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 80
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'page'
      Text = 'Without a database'
      WordWrapping = True
      OnChange = PageChange
    end
    object TreeRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 108
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'page'
      Text = 'Tree grid'
      WordWrapping = True
      OnChange = PageChange
    end
    object DetailCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 150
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
    object ToolBarCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 174
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Tool bar: search, Add, count'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PeekCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 202
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Peek: rest the mouse on a row'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NestedCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 230
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Order lines under an order'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LineCardsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 258
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Order lines as cards'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditingCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 286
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
    object MasterCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 328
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
      Text = '<b>Master rows</b>'
    end
    object SummaryCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 352
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Summary of the detail'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StickyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 380
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Sticky while scrolling'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MultipleCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 408
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Several details open'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AnimateCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 436
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Animate'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HintText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 472
      Width = 232
      Height = 60
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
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
    object BarPanel: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 40
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object TemplateSeg: TTMSFNCSegmentedControl
        Align = alLeft
        Left = 0
        Top = 4
        Width = 240
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 4
        Items = <
          item
            Text = 'Grid'
          end
          item
            Text = 'Form'
          end
          item
            Text = 'Tabs'
          end
          item
            Text = 'Cards'
          end>
        ItemIndex = 0
        AutoSize = True
        OnChange = SettingChange
      end
      object PlacementSeg: TTMSFNCSegmentedControl
        Align = alLeft
        Left = 252
        Top = 4
        Width = 300
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 4
        Items = <
          item
            Text = 'Inline'
          end
          item
            Text = 'Detail view'
          end
          item
            Text = 'Drill-down'
          end>
        ItemIndex = 0
        AutoSize = True
        OnChange = SettingChange
      end
      object ExpandBar: TTMSFNCPanel
        Align = alRight
        Left = 592
        Top = 0
        Width = 212
        Height = 40
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object CollapseButton: TTMSFNCButton
          Align = alRight
          Left = 112
          Top = 6
          Width = 100
          Height = 30
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 4
          Text = 'Collapse all'
          OnClick = CollapseAllClick
        end
        object ExpandButton: TTMSFNCButton
          Align = alRight
          Left = 12
          Top = 6
          Width = 100
          Height = 30
          AlignWithMargins = True
          Margins.Left = 4
          Margins.Top = 6
          Margins.Right = 0
          Margins.Bottom = 4
          Text = 'Expand all'
          OnClick = ExpandAllClick
        end
      end
    end
    object TreeBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 52
      Width = 804
      Height = 40
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object LazyCheck: TTMSFNCCheckBox
        Align = alLeft
        Left = 8
        Top = 4
        Width = 220
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 4
        Text = 'Load children on expand'
        OnChange = TreeSettingChange
      end
      object AggregateCheck: TTMSFNCCheckBox
        Align = alLeft
        Left = 248
        Top = 4
        Width = 220
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 4
        Checked = True
        Text = 'Sum the hours per node'
        OnChange = TreeSettingChange
      end
      object TreeCollapseButton: TTMSFNCButton
        Align = alRight
        Left = 704
        Top = 6
        Width = 100
        Height = 30
        AlignWithMargins = True
        Margins.Left = 4
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 4
        Text = 'Collapse all'
        OnClick = CollapseAllClick
      end
      object TreeExpandButton: TTMSFNCButton
        Align = alRight
        Left = 600
        Top = 6
        Width = 100
        Height = 30
        AlignWithMargins = True
        Margins.Left = 4
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 4
        Text = 'Expand all'
        OnClick = ExpandAllClick
      end
    end
    object DetailView: TTMSFNCDetailView
      Align = alRight
      Left = 384
      Top = 104
      Width = 420
      Height = 512
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      EmptyText = 'Select a customer to see its orders here'
      Visible = False
    end
    object DataGrid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 104
      Width = 368
      Height = 512
      FixedColumnCount = 0
      Options.Selection.Mode = gsmSingleRow
      MasterDetail.DetailHeight = 360
    end
    object PlainGrid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 104
      Width = 368
      Height = 512
      FixedColumnCount = 0
      Options.Selection.Mode = gsmSingleRow
      MasterDetail.DetailHeight = 360
      Visible = False
    end
    object TreeGrid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 104
      Width = 368
      Height = 512
      FixedColumnCount = 0
      Options.Selection.Mode = gsmSingleRow
      MasterDetail.DetailHeight = 360
      Visible = False
      OnGetTreeChildren = GetTreeChildren
    end
  end
end
