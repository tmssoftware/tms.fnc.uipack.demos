inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Mobile Field Service'
  OnCreate = FormCreate
  OnResize = FormResize
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Data binding and forms'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Mobile Field Service'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A technician''s phone app in a device frame: jobs, customers and parts, 44 px touch rows'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object DeviceCaption: TTMSFNCHTMLText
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
      Text = '<b>Device</b>'
    end
    object PhoneRadio: TTMSFNCRadioButton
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
      GroupName = 'device'
      Text = 'Phone (390 px)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TabletRadio: TTMSFNCRadioButton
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
      GroupName = 'device'
      Text = 'Tablet (768 px)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FullRadio: TTMSFNCRadioButton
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
      GroupName = 'device'
      Text = 'Full width'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TouchCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 134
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
      Text = '<b>Touch</b>'
    end
    object PresetCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Mobile preset: 44 px rows'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HideCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Hide columns that do not fit'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DrillCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Open a job in place on a phone'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HelpText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 256
      Width = 232
      Height = 160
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
      Text = 'Make the device narrow: the address, technician and work columns leave the grid, the job and status columns follow. On a phone a job opens in place of the list (tap it twice); the breadcrumb leads back. Switch the preset off to compare with desktop rows.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DeviceFrame: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 390
      Height = 616
      Header.Visible = False
      object AppBar: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 0
        Width = 390
        Height = 96
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object AppTitle: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 8
          Width = 358
          Height = 44
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          WordWrapping = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Today</b><br><font color="var(--text-secondary)">Friday 14 November, 9 jobs</font>'
        end
        object Pages: TTMSFNCSegmentedControl
          Align = alTop
          Left = 12
          Top = 56
          Width = 366
          Height = 36
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 4
          Items = <
            item
              Text = 'Jobs'
            end
            item
              Text = 'Customers'
            end
            item
              Text = 'Parts'
            end>
          ItemIndex = 0
          OnChange = PageChange
        end
      end
      object JobsPage: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 96
        Width = 390
        Height = 520
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object JobsGrid: TTMSFNCDataGrid
          Align = alClient
          Left = 0
          Top = 0
          Width = 390
          Height = 520
          FixedColumnCount = 0
          Options.Editing.Enabled = False
          MasterDetail.Template = mdtGrid
          MasterDetail.DrillDown.RootText = 'Jobs'
          MasterDetail.MultipleExpand = False
          OnGetDetailData = GetJobTasks
          OnCellDblClick = JobDblClick
        end
      end
      object CustomersPage: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 96
        Width = 390
        Height = 520
        TabStop = False
        Visible = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object Path: TTMSFNCBreadcrumb
          Align = alTop
          Left = 8
          Top = 4
          Width = 374
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 4
          Margins.Right = 8
          Margins.Bottom = 4
          OnItemClick = PathClick
        end
        object Tree: TTMSFNCTreeView
          Align = alClient
          Left = 0
          Top = 44
          Width = 390
          Height = 476
          Columns = <
            item
              Text = 'Customer'
            end>
          ColumnsAppearance.Stretch = True
          ColumnsAppearance.TopSize = 0
          OnAfterSelectNode = TreeSelect
        end
      end
      object PartsPage: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 96
        Width = 390
        Height = 520
        TabStop = False
        Visible = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object Search: TTMSFNCEdit
          Align = alTop
          Left = 12
          Top = 4
          Width = 366
          Height = 40
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 8
          OnChange = SearchChange
        end
        object PartsList: TTMSFNCListBox
          Align = alClient
          Left = 0
          Top = 52
          Width = 390
          Height = 468
          Header.Visible = False
          Look = lkModern
        end
      end
    end
  end
  object PathTimer: TTimer
    Left = 24
    Top = 24
    Enabled = False
    Interval = 1
    OnTimer = PathTimerTimer
  end
end
