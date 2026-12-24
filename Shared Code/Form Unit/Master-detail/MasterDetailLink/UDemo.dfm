inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - MasterDetailLink'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Master-detail'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'MasterDetailLink'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Two links in the designer: customers drive their orders, the selected order drives its form'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object Link1Caption: TTMSFNCHTMLText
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
      Text = '<b>MasterDetailLink1</b>'
    end
    object Link1Note: TTMSFNCHTMLText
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
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Master CustomersGrid, Target OrdersGrid, Template Grid'
    end
    object Link2Caption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 94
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
      Text = '<b>MasterDetailLink2</b>'
    end
    object Link2Note: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 118
      Width = 232
      Height = 64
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
      Text = 'Master OrderListSource (a TDataSource, no control), Target OrderForm, Template Form'
    end
    object PlacementCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 196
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
      Text = '<b>Placement of the orders</b>'
    end
    object TargetRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 220
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Placement'
      Text = 'In the target next to the customers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DrillRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 264
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Placement'
      Text = 'Drill down: in place of the customers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BehaviourCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 322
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
      Text = '<b>Behaviour</b>'
    end
    object HideCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 346
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Hide the form without a current order'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 390
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Edit the order in the form'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object CustomersPanel: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 300
      Height = 616
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 12
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object CustomersCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 300
        Height = 24
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Customers</b>'
      end
      object CustomersGrid: TTMSFNCDataGrid
        Align = alClient
        Left = 0
        Top = 28
        Width = 300
        Height = 588
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        DataSource = ShowcaseData.CustomersSource
        DataOptions.AllowDelete = False
        DataOptions.AllowInsert = False
        DataOptions.NewRowLine = False
        DataOptions.LoadMode = gdslmAllRecords
        Options.Selection.Mode = gsmSingleRow
        Options.Sorting.Enabled = True
      end
    end
    object OrdersPanel: TTMSFNCPanel
      Align = alClient
      Left = 312
      Top = 0
      Width = 492
      Height = 616
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object OrdersCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 492
        Height = 24
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Orders of the customer</b>'
      end
      object OrdersGrid: TTMSFNCDataGrid
        Align = alTop
        Left = 0
        Top = 28
        Width = 492
        Height = 236
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        DataOptions.AllowDelete = False
        DataOptions.AllowInsert = False
        DataOptions.NewRowLine = False
        DataOptions.LoadMode = gdslmAllRecords
        Options.Selection.Mode = gsmSingleRow
        Options.Sorting.Enabled = True
      end
      object OrderCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 280
        Width = 492
        Height = 24
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>The selected order</b>'
      end
      object OrderForm: TTMSFNCDetailView
        Align = alClient
        Left = 0
        Top = 308
        Width = 492
        Height = 308
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
  end
  object MasterDetailLink1: TTMSFNCMasterDetailLink
    Left = 760
    Top = 560
    Master = CustomersGrid
    MasterDetail.Enabled = True
    MasterDetail.DataSource = ShowcaseData.OrderListSource
    MasterDetail.MasterFields = 'Name'
    MasterDetail.DetailFields = 'Customer'
    MasterDetail.Placement = mdpTarget
    MasterDetail.Target = OrdersGrid
    TextField = 'Name'
    OnChange = LinkChange
  end
  object MasterDetailLink2: TTMSFNCMasterDetailLink
    Left = 860
    Top = 560
    Master = ShowcaseData.OrderListSource
    MasterDetail.Enabled = True
    MasterDetail.DataSource = ShowcaseData.OrdersSource
    MasterDetail.MasterFields = 'Id'
    MasterDetail.DetailFields = 'Id'
    MasterDetail.Template = mdtForm
    MasterDetail.Placement = mdpTarget
    MasterDetail.Target = OrderForm
    MasterDetail.HideTarget = True
    TextField = 'Id'
    OnChange = LinkChange
  end
end
