inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - App Shell'
  ActiveControl = DemoHeader
  ShowInTaskBar = True
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Start here'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'App Shell'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'The new 8.0 controls together in one application: rail, menu, breadcrumb, cards, lists, accordion, onboarding and toasts'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object GroupsText: TTMSFNCHTMLText
      AlignWithMargins = True
      Top = 4
      Width = 168
      Height = 80
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 4
      Align = alTop
      Color = clBtnFace
      TabOrder = 3
      AutoSize = True
      AutoWidth = False
      AutoSizeSpacing = 2.000000000000000000
      HorizontalTextAlign = gtaLeading
      TextRole = gtrSecondary
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 
        'Open one group and the others close: the expanders are an accord' +
        'ion. Hover an avatar for the name; the dot is the presence.'
      VerticalTextAlign = gtaLeading
      WordWrapping = True
    end
    object RailCaption: TTMSFNCHTMLText
      AlignWithMargins = True
      Top = 100
      Height = 24
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 4
      Align = alTop
      Color = clBtnFace
      Font.Height = -13
      Font.Style = [fsBold]
      TabOrder = 0
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Rail'
    end
    object CompactCheck: TTMSFNCCheckBox
      AlignWithMargins = True
      Top = 128
      Height = 48
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 1
      Checked = True
      WordWrapping = True
      Text = 'Compact rail of icons when closed'
      OnChange = RailOptionChanged
    end
    object OverlayCheck: TTMSFNCCheckBox
      AlignWithMargins = True
      Top = 176
      Height = 32
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 2
      WordWrapping = True
      Text = 'Overlay over the pages'
      OnChange = RailOptionChanged
    end
    object AccentCaption: TTMSFNCHTMLText
      AlignWithMargins = True
      Top = 224
      Height = 24
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 4
      Align = alTop
      Color = clBtnFace
      Font.Height = -13
      Font.Style = [fsBold]
      TabOrder = 3
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Accent'
    end
    object Accent: TTMSFNCAccentSelector
      AlignWithMargins = True
      Top = 252
      Height = 40
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 4
      ThemeManager = ThemeManager
    end
    object AccentText: TTMSFNCHTMLText
      AlignWithMargins = True
      Top = 296
      Width = 228
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 4
      Align = alTop
      Color = clBtnFace
      TabOrder = 5
      AutoSize = True
      AutoWidth = False
      AutoSizeSpacing = 2.000000000000000000
      HorizontalTextAlign = gtaLeading
      TextRole = gtrSecondary
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 
        'The accent colours the rail selection, the badges, the stepper a' +
        'nd the primary button; Light and Dark are in the header.'
      VerticalTextAlign = gtaLeading
      WordWrapping = True
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Shell: TTMSFNCPanel
      Left = 16
      Top = 72
      Width = 1068
      Height = 612
      Align = alClient
      TabOrder = 1
      Header.Visible = False
      object TopBar: TTMSFNCPanel
        AlignWithMargins = True
        Left = 1
        Top = 1
        Width = 1066
        Height = 36
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Align = alTop
        Color = clBtnFace
        TabOrder = 0
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Header.Visible = False
        object Logo: TTMSFNCThemeLogo
          AlignWithMargins = True
          Left = 8
          Top = 2
          Width = 180
          Height = 32
          Margins.Left = 8
          Margins.Top = 2
          Margins.Right = 8
          Margins.Bottom = 2
          Align = alLeft
          TabOrder = 0
        end
        object MenuBar: TTMSFNCMenuBar
          AlignWithMargins = True
          Left = 196
          Top = 2
          Width = 870
          Height = 32
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 2
          Align = alClient
          TabOrder = 1
          Items = <
            item
              Text = '&File'
              Bitmaps = <>
              PopupMenu = FileMenu
            end
            item
              Text = '&View'
              Bitmaps = <>
              PopupMenu = ViewMenu
            end
            item
              Text = '&Help'
              Bitmaps = <>
              PopupMenu = HelpMenu
            end>
        end
      end
      object ShellBody: TTMSFNCPanel
        AlignWithMargins = True
        Left = 1
        Top = 37
        Width = 1066
        Height = 574
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        Align = alClient
        Color = clBtnFace
        TabOrder = 1
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Header.Visible = False
        object PageArea: TTMSFNCPanel
          AlignWithMargins = True
          Left = 200
          Width = 866
          Height = 574
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alClient
          Color = clBtnFace
          TabOrder = 0
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Header.Visible = False
          object Breadcrumb: TTMSFNCBreadcrumb
            AlignWithMargins = True
            Left = 16
            Top = 8
            Width = 834
            Height = 36
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            Items = <
              item
                Text = 'Home'
                Bitmaps = <>
              end
              item
                Text = 'Dashboard'
                Bitmaps = <>
              end>
            OnItemClick = BreadcrumbClick
          end
          object DashboardPage: TTMSFNCPanel
            AlignWithMargins = True
            Left = 16
            Top = 52
            Width = 834
            Height = 506
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            Align = alClient
            Color = clBtnFace
            TabOrder = 1
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object Dashboard: TTMSFNCScrollBox
              AlignWithMargins = True
              Width = 834
              Height = 506
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 0
              object DashboardStack: TTMSFNCStackPanel
                Width = 760
                Height = 600
                TabOrder = 2
                SizeToContent = True
                object ThisWeekDivider: TTMSFNCDivider
                  Width = 760
                  Height = 28
                  TabOrder = 0
                  Text = 'This week'
                  TextPosition = dtpStart
                end
                object CardFlow: TTMSFNCFlowPanel
                  Top = 36
                  Width = 760
                  Height = 272
                  TabOrder = 1
                  SizeToContent = True
                  HorizontalGap = 12.000000000000000000
                  VerticalGap = 12.000000000000000000
                  object OrdersCard: TTMSFNCCardPanel
                    Width = 220
                    Height = 130
                    TabOrder = 0
                    Header.Text = 'Open orders'
                    Footer.Text = '14 due today'
                    OnPartClick = CardClick
                    object OrdersValue: TTMSFNCHTMLText
                      AlignWithMargins = True
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      Margins.Left = 0
                      Margins.Top = 0
                      Margins.Right = 0
                      Margins.Bottom = 0
                      Align = alLeft
                      Color = clBtnFace
                      Font.Height = -22
                      TabOrder = 0
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '128'
                    end
                    object AttentionBadge: TTMSFNCBadge
                      AlignWithMargins = True
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      Align = alLeft
                      TabOrder = 1
                      Text = 'Attention'
                      BadgeKind = tskWarning
                      ShowDot = True
                    end
                  end
                  object RevenueCard: TTMSFNCCardPanel
                    Left = 232
                    Width = 220
                    Height = 130
                    TabOrder = 1
                    Header.Text = 'Revenue'
                    Footer.Text = 'plus 5.1% on last quarter'
                    OnPartClick = CardClick
                    object RevenueValue: TTMSFNCHTMLText
                      AlignWithMargins = True
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      Margins.Left = 0
                      Margins.Top = 0
                      Margins.Right = 0
                      Margins.Bottom = 0
                      Align = alLeft
                      Color = clBtnFace
                      Font.Height = -22
                      TabOrder = 0
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '348,300'
                    end
                    object OnTrackBadge: TTMSFNCBadge
                      AlignWithMargins = True
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      Align = alLeft
                      TabOrder = 1
                      Text = 'On track'
                      BadgeKind = tskSuccess
                      ShowDot = True
                    end
                  end
                  object CasesCard: TTMSFNCCardPanel
                    Left = 464
                    Width = 220
                    Height = 130
                    TabOrder = 2
                    Header.Text = 'Support cases'
                    Footer.Text = '2 waiting for an answer'
                    OnPartClick = CardClick
                    object CasesValue: TTMSFNCHTMLText
                      AlignWithMargins = True
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      Margins.Left = 0
                      Margins.Top = 0
                      Margins.Right = 0
                      Margins.Bottom = 0
                      Align = alLeft
                      Color = clBtnFace
                      Font.Height = -22
                      TabOrder = 0
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '7'
                    end
                    object OverdueBadge: TTMSFNCBadge
                      AlignWithMargins = True
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      Align = alLeft
                      TabOrder = 1
                      Text = 'Overdue'
                      BadgeKind = tskError
                      ShowDot = True
                    end
                  end
                  object BuildsCard: TTMSFNCCardPanel
                    Top = 142
                    Width = 220
                    Height = 130
                    TabOrder = 3
                    Header.Text = 'Builds'
                    Footer.Text = 'all green since Monday'
                    OnPartClick = CardClick
                    object BuildsValue: TTMSFNCHTMLText
                      AlignWithMargins = True
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      Margins.Left = 0
                      Margins.Top = 0
                      Margins.Right = 0
                      Margins.Bottom = 0
                      Align = alLeft
                      Color = clBtnFace
                      Font.Height = -22
                      TabOrder = 0
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '42'
                    end
                    object StableBadge: TTMSFNCBadge
                      AlignWithMargins = True
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      Align = alLeft
                      TabOrder = 1
                      Text = 'Stable'
                      BadgeKind = tskInfo
                      ShowDot = True
                    end
                  end
                end
                object TeamActivityDivider: TTMSFNCDivider
                  Top = 316
                  Width = 760
                  Height = 28
                  TabOrder = 2
                  Text = 'Team activity'
                  TextPosition = dtpStart
                end
                object Team: TTMSFNCRepeater
                  Top = 352
                  Width = 760
                  Height = 248
                  TabOrder = 3
                  Appearance.ItemStroke.Kind = gskSolid
                  Appearance.ItemRounding = 8.000000000000000000
                  Appearance.ItemMargin = 4.000000000000000000
                  ItemCount = 7
                  ItemHeight = 60.000000000000000000
                  OnBeforeDrawItem = TeamDraw
                  OnItemClick = TeamClick
                  object TeamAvatar: TTMSFNCAvatar
                    Left = 14
                    Top = 14
                    Width = 36
                    Height = 36
                    TabOrder = 0
                    Visible = False
                    Text = 'Lucas Novak'
                    Size = avzSmall
                  end
                  object TeamName: TTMSFNCHTMLText
                    Left = 62
                    Top = 9
                    Width = 260
                    Height = 22
                    Color = clBtnFace
                    TabOrder = 1
                    Visible = False
                    HorizontalTextAlign = gtaLeading
                    Fill.Kind = gfkNone
                    Stroke.Kind = gskNone
                    Text = '<b>Lucas Novak</b>'
                  end
                  object TeamTask: TTMSFNCHTMLText
                    Left = 62
                    Top = 30
                    Width = 400
                    Height = 20
                    Color = clBtnFace
                    TabOrder = 2
                    Visible = False
                    HorizontalTextAlign = gtaLeading
                    TextRole = gtrSecondary
                    Fill.Kind = gfkNone
                    Stroke.Kind = gskNone
                    Text = 'Mobile app 2.0: Beta release, 0% done'
                  end
                  object TeamBadge: TTMSFNCBadge
                    Left = 620
                    Top = 18
                    Width = 100
                    Height = 24
                    TabOrder = 3
                    Visible = False
                    Text = 'Not started'
                    BadgeKind = tskNeutral
                    ShowDot = True
                  end
                end
              end
            end
            object Skeleton: TTMSFNCSkeleton
              AlignWithMargins = True
              Width = 834
              Height = 506
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 1
              Visible = False
              Preset = skpList
              Active = False
            end
          end
          object ProjectsPage: TTMSFNCPanel
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            Align = alClient
            Color = clBtnFace
            TabOrder = 2
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object ProjectHeader: TTMSFNCHeaderControl
              AlignWithMargins = True
              Top = 100
              Height = 34
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alTop
              TabOrder = 0
              Sections = <
                item
                  Text = 'Task'
                  Width = 300.000000000000000000
                  Bitmaps = <>
                end
                item
                  Text = 'Owner'
                  Width = 140.000000000000000000
                  Bitmaps = <>
                end
                item
                  Text = 'Status'
                  Bitmaps = <>
                end
                item
                  Text = 'Progress'
                  Width = 100.000000000000000000
                  Alignment = gtaTrailing
                  Bitmaps = <>
                end>
              StretchLastSection = True
              OnSectionResized = HeaderResized
              OnSortChanged = ProjectSorted
            end
            object Projects: TTMSFNCListView
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 1
              Items = <
                item
                  Text = 'Wireframes'
                  SubItems.Strings = (
                    'Olivia Bennett'
                    'Done'
                    '100%')
                  IconName = 'Document'
                  Checked = True
                  Group = 0
                end
                item
                  Text = 'Visual design'
                  SubItems.Strings = (
                    'Sofia Martins'
                    'In progress'
                    '60%')
                  IconName = 'Document'
                  Group = 0
                end
                item
                  Text = 'Content migration'
                  SubItems.Strings = (
                    'Noah Fischer'
                    'Planned'
                    '0%')
                  IconName = 'Document'
                  Group = 0
                end
                item
                  Text = 'API integration'
                  SubItems.Strings = (
                    'Liam Carter'
                    'At risk'
                    '35%')
                  IconName = 'Document'
                  Group = 1
                end
                item
                  Text = 'Beta release'
                  SubItems.Strings = (
                    'Lucas Novak'
                    'Not started'
                    '0%')
                  IconName = 'Document'
                  Group = 1
                end
                item
                  Text = 'Launch webinar'
                  SubItems.Strings = (
                    'Emma Laurent'
                    'In progress'
                    '45%')
                  IconName = 'Document'
                  Group = 2
                end
                item
                  Text = 'Partner newsletter'
                  SubItems.Strings = (
                    'Ava Thompson'
                    'Planned'
                    '10%')
                  IconName = 'Document'
                  Group = 2
                end>
              Columns = <
                item
                  Text = 'Task'
                  Width = 300.000000000000000000
                end
                item
                  Text = 'Owner'
                  Width = 140.000000000000000000
                end
                item
                  Text = 'Status'
                  Width = 120.000000000000000000
                end
                item
                  Text = 'Progress'
                  Width = 100.000000000000000000
                  Alignment = gtaTrailing
                end>
              Groups = <
                item
                  Text = 'Website redesign'
                end
                item
                  Text = 'Mobile app 2.0'
                end
                item
                  Text = 'Q4 marketing campaign'
                end>
              ShowColumnHeaders = False
              OnSelectionChanged = ProjectSelected
            end
          end
          object TeamPage: TTMSFNCPanel
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            Align = alClient
            Color = clBtnFace
            TabOrder = 3
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object DesignGroupBox: TTMSFNCGroupBox
              AlignWithMargins = True
              Top = 100
              Height = 150
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              Align = alTop
              TabOrder = 0
              Text = 'Design'
              Description = 'Three people, two open positions'
              Collapsible = True
              OnAfterExpand = GroupToggled
              object DesignRow: TTMSFNCStackPanel
                AlignWithMargins = True
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alClient
                TabOrder = 0
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object OliviaBennettAvatar: TTMSFNCAvatar
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Olivia Bennett'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 0
                  Text = 'Olivia Bennett'
                  Status = avstOnline
                  Size = avzLarge
                end
                object LiamCarterAvatar: TTMSFNCAvatar
                  Left = 76
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Liam Carter'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 1
                  Text = 'Liam Carter'
                  Status = avstAway
                  Size = avzLarge
                end
                object SofiaMartinsAvatar: TTMSFNCAvatar
                  Left = 152
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Sofia Martins'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 2
                  Text = 'Sofia Martins'
                  Status = avstBusy
                  Size = avzLarge
                end
              end
            end
            object MobileGroupBox: TTMSFNCGroupBox
              AlignWithMargins = True
              Top = 350
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              Align = alTop
              TabOrder = 1
              Text = 'Mobile'
              Description = 'Four people'
              Collapsible = True
              Collapsed = True
              ExpandedHeight = 150.000000000000000000
              OnAfterExpand = GroupToggled
              object MobileRow: TTMSFNCStackPanel
                AlignWithMargins = True
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alClient
                TabOrder = 0
                Visible = False
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object EmmaLaurentAvatar: TTMSFNCAvatar
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Emma Laurent'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 0
                  Text = 'Emma Laurent'
                  Status = avstAway
                  Size = avzLarge
                end
                object LucasNovakAvatar: TTMSFNCAvatar
                  Left = 76
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Lucas Novak'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 1
                  Text = 'Lucas Novak'
                  Status = avstBusy
                  Size = avzLarge
                end
                object AvaThompsonAvatar: TTMSFNCAvatar
                  Left = 152
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Ava Thompson'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 2
                  Text = 'Ava Thompson'
                  Status = avstDoNotDisturb
                  Size = avzLarge
                end
                object MateoRossiAvatar: TTMSFNCAvatar
                  Left = 228
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Mateo Rossi'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 3
                  Text = 'Mateo Rossi'
                  Status = avstOffline
                  Size = avzLarge
                end
              end
            end
            object PlatformGroupBox: TTMSFNCGroupBox
              AlignWithMargins = True
              Top = 505
              Height = 50
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              Align = alTop
              TabOrder = 2
              Text = 'Platform'
              Description = 'Five people'
              Collapsible = True
              Collapsed = True
              ExpandedHeight = 150.000000000000000000
              OnAfterExpand = GroupToggled
              object PlatformRow: TTMSFNCStackPanel
                AlignWithMargins = True
                Margins.Left = 0
                Margins.Top = 0
                Margins.Right = 0
                Margins.Bottom = 0
                Align = alClient
                TabOrder = 0
                Visible = False
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object OliviaBennettAvatar2: TTMSFNCAvatar
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Olivia Bennett'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 0
                  Text = 'Olivia Bennett'
                  Status = avstBusy
                  Size = avzLarge
                end
                object LiamCarterAvatar2: TTMSFNCAvatar
                  Left = 76
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Liam Carter'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 1
                  Text = 'Liam Carter'
                  Status = avstDoNotDisturb
                  Size = avzLarge
                end
                object SofiaMartinsAvatar2: TTMSFNCAvatar
                  Left = 152
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Sofia Martins'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 2
                  Text = 'Sofia Martins'
                  Status = avstOffline
                  Size = avzLarge
                end
                object NoahFischerAvatar: TTMSFNCAvatar
                  Left = 228
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Noah Fischer'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 3
                  Text = 'Noah Fischer'
                  Status = avstOnline
                  Size = avzLarge
                end
                object EmmaLaurentAvatar2: TTMSFNCAvatar
                  Left = 304
                  Top = 70
                  Width = 60
                  Height = 60
                  Hint = 'Emma Laurent'
                  ParentShowHint = False
                  ShowHint = True
                  TabOrder = 4
                  Text = 'Emma Laurent'
                  Status = avstAway
                  Size = avzLarge
                end
              end
            end
          end
          object SettingsPage: TTMSFNCPanel
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            Align = alClient
            Color = clBtnFace
            TabOrder = 4
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object Stepper: TTMSFNCStepper
              AlignWithMargins = True
              Top = 100
              Height = 84
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 8
              Align = alTop
              TabOrder = 1
              Steps = <
                item
                  Text = 'Profile'
                  Description = 'Who you are'
                  IconName = 'People'
                end
                item
                  Text = 'Workspace'
                  Description = 'What you see'
                  IconName = 'Folder'
                end
                item
                  Text = 'Notifications'
                  Description = 'What you hear'
                  IconName = 'Info'
                end
                item
                  Text = 'Done'
                  Description = 'Start working'
                  IconName = 'Checkmark'
                end>
              OnActiveStepChanged = StepChanged
            end
            object StepButtons: TTMSFNCPanel
              AlignWithMargins = True
              Top = 100
              Height = 48
              Margins.Left = 0
              Margins.Top = 8
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alBottom
              Color = clBtnFace
              TabOrder = 2
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Header.Visible = False
              object NextButton: TTMSFNCButton
                AlignWithMargins = True
                Left = -1000
                Width = 120
                Margins.Left = 8
                Margins.Top = 8
                Margins.Right = 0
                Margins.Bottom = 8
                Text = 'Next'
                Align = alRight
                Default = True
                TabOrder = 0
                OnClick = NextClick
              end
              object BackButton: TTMSFNCButton
                AlignWithMargins = True
                Left = -2000
                Width = 120
                Margins.Left = 8
                Margins.Top = 8
                Margins.Right = 0
                Margins.Bottom = 8
                Font.Color = clMedGray
                Text = 'Back'
                Align = alRight
                Enabled = False
                TabOrder = 1
                OnClick = BackClick
                OldFontColor = -16777208
              end
            end
            object StepText: TTMSFNCHTMLText
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alClient
              TabOrder = 3
              HorizontalTextAlign = gtaLeading
              Text = 
                '<b>Welcome</b><br><br>Tell the workspace who you are: the name o' +
                'n the avatar and the e-mail the toasts mention.'
              VerticalTextAlign = gtaLeading
              WordWrapping = True
            end
          end
        end
        object Split: TTMSFNCSplitView
          Width = 200
          Height = 574
          TabOrder = 1
          Items = <
            item
              Text = 'Dashboard'
              IconName = 'Star'
            end
            item
              Text = 'Projects'
              IconName = 'Folder'
              Badge = '3'
            end
            item
              Text = 'Team'
              IconName = 'People'
            end
            item
              Text = 'Recent'
              Kind = svikHeader
            end
            item
              Text = 'Website redesign'
              IconName = 'Document'
            end
            item
              Text = 'Mobile app'
              IconName = 'Document'
            end
            item
              Text = 'Settings'
              IconName = 'Settings'
              InFooter = True
            end>
          OpenedWidth = 200.000000000000000000
          Title = 'Workspace'
          ItemIndex = 0
          OnItemIndexChanged = RailChanged
        end
      end
    end
  end
  object FileMenu: TTMSFNCCustomPopupMenu
    Left = 88
    Top = 24
    object NewProjectMenuItem: TMenuItem
      Caption = '&New project'
      OnClick = MenuItemClick
    end
    object OpenMenuItem: TMenuItem
      Caption = '&Open...'
      OnClick = MenuItemClick
    end
    object FileSeparator: TMenuItem
      Caption = '-'
    end
    object ExitMenuItem: TMenuItem
      Caption = 'E&xit'
      OnClick = MenuItemClick
    end
  end
  object ViewMenu: TTMSFNCCustomPopupMenu
    Left = 152
    Top = 24
    object DashboardMenuItem: TMenuItem
      Caption = '&Dashboard'
      OnClick = MenuItemClick
    end
    object ProjectsMenuItem: TMenuItem
      Caption = '&Projects'
      OnClick = MenuItemClick
    end
    object TeamMenuItem: TMenuItem
      Caption = '&Team'
      OnClick = MenuItemClick
    end
    object SettingsMenuItem: TMenuItem
      Caption = '&Settings'
      OnClick = MenuItemClick
    end
    object ViewSeparator: TMenuItem
      Caption = '-'
    end
    object ReloadMenuItem: TMenuItem
      Caption = '&Reload'
      OnClick = MenuItemClick
    end
  end
  object HelpMenu: TTMSFNCCustomPopupMenu
    Left = 216
    Top = 24
    object DocumentationMenuItem: TMenuItem
      Caption = '&Documentation'
      OnClick = MenuItemClick
    end
    object AboutMenuItem: TMenuItem
      Caption = '&About'
      OnClick = MenuItemClick
    end
  end
  object Toast: TTMSFNCToast
    Host = Shell
  end
  object LoadTimer: TTimer
    Enabled = False
    Interval = 1500
    OnTimer = LoadTimer
    Left = 344
    Top = 24
  end
end
