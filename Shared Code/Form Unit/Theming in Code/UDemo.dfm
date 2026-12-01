object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC UI Pack - Theming in Code'
  ClientHeight = 720
  ClientWidth = 1200
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 15
  object DemoHeader: TTMSFNCPanel
    Left = 0
    Top = 0
    Width = 1200
    Height = 72
    Align = alTop
    TabOrder = 0
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    Header.Visible = False
    object SwitchButton: TTMSFNCButton
      AlignWithMargins = True
      Left = 1008
      Top = 18
      Width = 168
      Height = 36
      Margins.Left = 0
      Margins.Top = 18
      Margins.Right = 24
      Margins.Bottom = 18
      Align = alRight
      TabOrder = 0
      Text = 'Switch to Acme'
      OnClick = SwitchButtonClick
    end
    object DemoTitle: TTMSFNCHTMLText
      Anchors = [akLeft, akTop, akRight]
      Left = 24
      Top = 12
      Width = 968
      Height = 30
      TabOrder = 1
      Font.Height = -20
      Font.Name = 'Segoe UI Semibold'
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Theming in Code'
    end
    object DemoDescription: TTMSFNCHTMLText
      TextRole = htrSecondary
      Anchors = [akLeft, akTop, akRight]
      Left = 24
      Top = 42
      Width = 968
      Height = 20
      TabOrder = 2
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Acme Light and Acme Dark are registered in code; the theme manager, set up in the Object Inspector, gives them to the FNC controls and to Delphi''s own controls.'
    end
  end
  object SettingsPanel: TTMSFNCPanel
    AlignWithMargins = True
    Left = 16
    Top = 72
    Width = 260
    Height = 632
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 16
    Align = alLeft
    TabOrder = 1
    Header.Visible = False
    object StandardCaption: TTMSFNCHTMLText
      AlignWithMargins = True
      Left = 16
      Top = 16
      Width = 228
      Height = 24
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 0
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Standard controls'
    end
    object StandardNote: TTMSFNCHTMLText
      TextRole = htrSecondary
      AlignWithMargins = True
      Left = 16
      Top = 48
      Width = 228
      Height = 80
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 1
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'TButton, TCheckBox, TEdit and TListBox are Delphi''s own controls: SyncPlatformStyle with PlatformStyleMatch psmAllThemes recolors the platform style to the theme in effect.'
    end
    object SaveButton: TButton
      AlignWithMargins = True
      Left = 16
      Top = 144
      Width = 228
      Height = 32
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 2
      Caption = 'Save changes'
    end
    object NotifyCheck: TCheckBox
      AlignWithMargins = True
      Left = 16
      Top = 184
      Width = 228
      Height = 24
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Caption = 'Notify the team'
      Checked = True
      State = cbChecked
      TabOrder = 3
    end
    object CompanyEdit: TEdit
      AlignWithMargins = True
      Left = 16
      Top = 216
      Width = 228
      Height = 23
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 4
      Text = 'Acme Corporation'
    end
    object FoldersList: TListBox
      AlignWithMargins = True
      Left = 16
      Top = 256
      Width = 228
      Height = 360
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 16
      Align = alClient
      TabOrder = 5
      ItemHeight = 15
      Items.Strings = (
        'Inbox'
        'Projects'
        'Customers'
        'Invoices'
        'Reports')
    end
  end
  object ProjectsGrid: TTMSFNCDataGrid
    AlignWithMargins = True
    Left = 292
    Top = 472
    Width = 892
    Height = 232
    Margins.Left = 16
    Margins.Top = 16
    Margins.Right = 16
    Margins.Bottom = 16
    Align = alBottom
    TabOrder = 2
    DataSource = ProjectsSource
  end
  object FilesTree: TTMSFNCTreeView
    AlignWithMargins = True
    Left = 292
    Top = 72
    Width = 340
    Height = 384
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 0
    Align = alLeft
    TabOrder = 3
    Columns = <
      item
        Text = 'Name'
        Width = 170.000000000000000000
      end
      item
        Text = 'Size'
        Width = 70.000000000000000000
      end
      item
        Text = 'Modified'
        Width = 90.000000000000000000
      end>
    Nodes = <
      item
        Values = <
          item
            Text = 'Documents'
          end
          item
            Text = ''
          end
          item
            Text = '2026-11-02'
          end>
        Nodes = <
          item
            Values = <
              item
                Text = 'Budget 2026.xlsx'
              end
              item
                Text = '48 KB'
              end
              item
                Text = '2026-10-28'
              end>
          end
          item
            Values = <
              item
                Text = 'Roadmap.docx'
              end
              item
                Text = '212 KB'
              end
              item
                Text = '2026-11-05'
              end>
          end>
      end
      item
        Values = <
          item
            Text = 'Images'
          end
          item
            Text = ''
          end
          item
            Text = '2026-10-14'
          end>
        Nodes = <
          item
            Values = <
              item
                Text = 'Logo.png'
              end
              item
                Text = '126 KB'
              end
              item
                Text = '2026-10-14'
              end>
          end
          item
            Values = <
              item
                Text = 'Banner.png'
              end
              item
                Text = '340 KB'
              end
              item
                Text = '2026-10-21'
              end>
          end>
      end
      item
        Values = <
          item
            Text = 'Notes.txt'
          end
          item
            Text = '2 KB'
          end
          item
            Text = '2026-11-06'
          end>
      end>
  end
  object WeekPlanner: TTMSFNCPlanner
    AlignWithMargins = True
    Left = 648
    Top = 72
    Width = 536
    Height = 384
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 0
    Align = alClient
    TabOrder = 4
    Items = <
      item
        Text = 'Team room 2.14'
        Title = 'Sprint planning'
        StartTime = 46363.375000000000000000
        EndTime = 46363.437500000000000000
      end
      item
        Text = 'Fabrikam'
        Title = 'Customer call'
        StartTime = 46364.458333333335758653
        EndTime = 46364.500000000000000000
      end
      item
        Text = 'Website redesign'
        Title = 'Design review'
        StartTime = 46365.416666666664241347
        EndTime = 46365.500000000000000000
      end
      item
        Text = 'Board room'
        Title = 'Quarterly review'
        StartTime = 46366.541666666664241347
        EndTime = 46366.604166666664241347
      end
      item
        Text = 'Cafeteria'
        Title = 'Lunch and learn'
        StartTime = 46367.500000000000000000
        EndTime = 46367.541666666664241347
      end
      item
        Text = ''
        Title = '1:1 Olivia'
        StartTime = 46364.583333333335758653
        EndTime = 46364.604166666664241347
      end>
    Mode = pmMultiDay
    ModeSettings.StartTime = 46363.000000000000000000
    Positions.Count = 5
    TimeLine.DisplayStart = 16
    TimeLine.DisplayEnd = 35
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    FollowSystem = True
    SyncPlatformStyle = True
    PlatformStyleMatch = psmAllThemes
    Left = 96
    Top = 640
  end
  object Projects: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'Project'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'Owner'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'Status'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'Budget'
        DataType = ftCurrency
        Precision = 19
      end
      item
        Name = 'Due'
        DataType = ftDate
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvPersistent, rvSilentMode]
    ResourceOptions.Persistent = True
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Content = {
      4144425310000000BD040000FF00010001FF02FF03040010000000500072006F
      006A006500630074007300050010000000500072006F006A0065006300740073
      00060000000000070000080032000000090000FF0AFF0B04000E000000500072
      006F006A0065006300740005000E000000500072006F006A006500630074000C
      00010000000E000D000F00280000001000011100011200011300011400011500
      0116000E000000500072006F006A00650063007400170028000000FEFF0B0400
      0A0000004F0077006E006500720005000A0000004F0077006E00650072000C00
      020000000E000D000F001E000000100001110001120001130001140001150001
      16000A0000004F0077006E006500720017001E000000FEFF0B04000C00000053
      007400610074007500730005000C0000005300740061007400750073000C0003
      0000000E000D000F001400000010000111000112000113000114000115000116
      000C000000530074006100740075007300170014000000FEFF0B04000C000000
      42007500640067006500740005000C0000004200750064006700650074000C00
      040000000E0018001900130000001A0004000000100001110001120001130001
      14000115000116000C0000004200750064006700650074001B00130000001C00
      04000000FEFF0B0400060000004400750065000500060000004400750065000C
      00050000000E001D001000011100011200011300011400011500011600060000
      00440075006500FEFEFF1EFEFF1FFEFF20FF21220000000000FF230000100000
      005765627369746520726564657369676E01000D0000004F6C69766961204D61
      7274696E02000B000000496E2070726F6772657373030000389C1C0000000004
      00804A0B00FEFEFF21220001000000FF2300000E0000004D6F62696C65206170
      7020322E300100090000004C69616D204368656E020007000000506C616E6E65
      640300008C8647000000000400E74A0B00FEFEFF21220002000000FF2300000E
      000000446174612077617265686F75736501000D000000456D6D61204A616E73
      73656E7302000B000000496E2070726F6772657373030040DA8E330000000004
      00AA4A0B00FEFEFF21220003000000FF2300000F000000437573746F6D657220
      706F7274616C01000C0000004E6F616820506565746572730200060000005265
      76696577030020E63316000000000400794A0B00FEFEFF21220004000000FF23
      00000E000000536563757269747920617564697401000A0000004D6961204475
      626F6973020004000000446F6E65030080E36A09000000000400644A0B00FEFE
      FF21220005000000FF2300000D00000043524D206D6967726174696F6E01000A
      0000004C75636173204D616573020007000000506C616E6E6564030000A02526
      000000000400C64A0B00FEFEFF21220006000000FF2300000F00000053757070
      6F72742063686174626F7401000D000000536F6669612057696C6C656D730200
      0B000000496E2070726F67726573730300C060D2110000000004009C4A0B00FE
      FEFF21220007000000FF2300000B0000004F6666696365206D6F766501000C00
      000041727468757220436C616573020004000000446F6E65030000F8590D0000
      000004004F4A0B00FEFEFEFEFEFF24FEFF25260008000000FF27FEFEFE0E004D
      0061006E0061006700650072001E005500700064006100740065007300520065
      0067006900730074007200790012005400610062006C0065004C006900730074
      000A005400610062006C00650008004E0061006D006500140053006F00750072
      00630065004E0061006D0065000A0054006100620049004400240045006E0066
      006F0072006300650043006F006E00730074007200610069006E00740073001E
      004D0069006E0069006D0075006D004300610070006100630069007400790018
      0043006800650063006B004E006F0074004E0075006C006C00140043006F006C
      0075006D006E004C006900730074000C0043006F006C0075006D006E00100053
      006F0075007200630065004900440018006400740041006E0073006900530074
      00720069006E0067001000440061007400610054007900700065000800530069
      007A0065001400530065006100720063006800610062006C006500120041006C
      006C006F0077004E0075006C006C000800420061007300650014004F0041006C
      006C006F0077004E0075006C006C0012004F0049006E00550070006400610074
      00650010004F0049006E00570068006500720065001A004F0072006900670069
      006E0043006F006C004E0061006D006500140053006F00750072006300650053
      0069007A006500140064007400430075007200720065006E0063007900120050
      007200650063006900730069006F006E000A005300630061006C0065001E0053
      006F00750072006300650050007200650063006900730069006F006E00160053
      006F0075007200630065005300630061006C0065000C00640074004400610074
      0065001C0043006F006E00730074007200610069006E0074004C006900730074
      00100056006900650077004C006900730074000E0052006F0077004C00690073
      007400060052006F0077000A0052006F0077004900440010004F007200690067
      0069006E0061006C001800520065006C006100740069006F006E004C00690073
      0074001C0055007000640061007400650073004A006F00750072006E0061006C
      001200530061007600650050006F0069006E0074000E004300680061006E0067
      0065007300}
    Left = 168
    Top = 640
  end
  object ProjectsSource: TDataSource
    DataSet = Projects
    Left = 240
    Top = 640
  end
end
