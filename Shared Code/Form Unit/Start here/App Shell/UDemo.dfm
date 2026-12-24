inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - App Shell'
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
        Text = 'The 8.0 controls in one application: rail, menu, breadcrumb, cards, lists and toasts'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object GroupsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 12
      Width = 228
      Height = 24
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 4
      TabOrder = 0
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Groups'
    end
    object GroupsText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 4
      Width = 1002
      Height = 21
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 4
      TabOrder = 3
      AutoSize = True
      AutoWidth = False
      AutoSizeSpacing = 2.000000000000000000
      HorizontalTextAlign = gtaLeading
      TextRole = gtrSecondary
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Open one group and the others close: the expanders are an accordion. Hover an avatar for the name; the dot is the presence.'
      VerticalTextAlign = gtaLeading
      WordWrapping = True
    end
    object RailCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 41
      Width = 228
      Height = 24
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 4
      TabOrder = 0
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Rail'
    end
    object CompactCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 16
      Top = 69
      Width = 228
      Height = 48
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 1
      Checked = True
      WordWrapping = True
      Text = 'Compact rail of icons when closed'
      OnChange = RailOptionChanged
    end
    object OverlayCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 16
      Top = 117
      Width = 228
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 2
      WordWrapping = True
      Text = 'Overlay over the pages'
      OnChange = RailOptionChanged
    end
    object AccentCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 165
      Width = 228
      Height = 24
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 4
      TabOrder = 3
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Accent'
    end
    object Accent: TTMSFNCAccentSelector
      Align = alTop
      Left = 16
      Top = 193
      Width = 228
      Height = 40
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 4
      ThemeManager = ThemeManager
    end
    object AccentText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 237
      Width = 228
      Height = 53
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 4
      TabOrder = 5
      AutoSize = True
      AutoWidth = False
      AutoSizeSpacing = 2.000000000000000000
      HorizontalTextAlign = gtaLeading
      TextRole = gtrSecondary
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The accent colours the rail selection, the badges, the stepper and the primary button; Light and Dark are in the header.'
      VerticalTextAlign = gtaLeading
      WordWrapping = True
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Shell: TTMSFNCPanel
      Align = alClient
      Width = 1068
      Height = 612
      TabOrder = 1
      Header.Visible = False
      object TopBar: TTMSFNCPanel
        Align = alTop
        Left = 1
        Top = 1
        Width = 1066
        Height = 36
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        TabOrder = 0
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Header.Visible = False
        object Logo: TTMSFNCThemeLogo
          Align = alLeft
          Left = 8
          Top = 2
          Width = 180
          Height = 32
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 2
          Margins.Right = 8
          Margins.Bottom = 2
          TabOrder = 0
        end
        object MenuBar: TTMSFNCMenuBar
          Align = alClient
          Width = 870
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 2
          TabOrder = 1
          Items = <
            item
              Text = '&File'
            end
            item
              Text = '&View'
            end
            item
              Text = '&Help'
            end>
        end
      end
      object ShellBody: TTMSFNCPanel
        Align = alClient
        Width = 1066
        Height = 574
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        TabOrder = 1
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Header.Visible = False
        object PageArea: TTMSFNCPanel
          Align = alClient
          Width = 866
          Height = 574
          TabOrder = 0
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Header.Visible = False
          object Breadcrumb: TTMSFNCBreadcrumb
            Align = alTop
            Left = 16
            Top = 8
            Width = 834
            Height = 36
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 0
            TabOrder = 0
            Items = <
              item
                Text = 'Home'
              end
              item
                Text = 'Dashboard'
              end>
            OnItemClick = BreadcrumbClick
          end
          object DashboardPage: TTMSFNCPanel
            Align = alClient
            Width = 834
            Height = 506
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            TabOrder = 1
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object Dashboard: TTMSFNCScrollBox
              Align = alClient
              Width = 834
              Height = 506
              TabOrder = 0
              object DashboardStack: TTMSFNCStackPanel
                Width = 552
                Height = 600
                TabOrder = 0
                SizeToContent = True
                object ThisWeekDivider: TTMSFNCDivider
                  Width = 552
                  Height = 28
                  TabOrder = 0
                  Text = 'This week'
                  TextPosition = dtpStart
                end
                object CardFlow: TTMSFNCFlowPanel
                  Top = 36
                  Width = 552
                  Height = 272
                  TabOrder = 1
                  SizeToContent = True
                  HorizontalGap = 12.000000000000000000
                  VerticalGap = 12.000000000000000000
                  object OrdersCard: TTMSFNCCardPanel
                    Left = 0
                    Top = 0
                    Width = 270
                    Height = 130
                    TabOrder = 0
                    Header.Text = 'Open orders'
                    Footer.Text = '14 due today'
                    OnPartClick = CardClick
                    object OrdersValue: TTMSFNCHTMLText
                      Align = alLeft
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      TabOrder = 0
                      Font.Height = -22
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '128'
                    end
                    object AttentionBadge: TTMSFNCBadge
                      Align = alLeft
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      AlignWithMargins = True
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      TabOrder = 1
                      Text = 'Attention'
                      BadgeKind = tskWarning
                      ShowDot = True
                    end
                  end
                  object RevenueCard: TTMSFNCCardPanel
                    Left = 282
                    Top = 0
                    Width = 270
                    Height = 130
                    TabOrder = 1
                    Header.Text = 'Revenue'
                    Footer.Text = 'plus 5.1% on last quarter'
                    OnPartClick = CardClick
                    object RevenueValue: TTMSFNCHTMLText
                      Align = alLeft
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      TabOrder = 0
                      Font.Height = -22
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '348,300'
                    end
                    object OnTrackBadge: TTMSFNCBadge
                      Align = alLeft
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      AlignWithMargins = True
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      TabOrder = 1
                      Text = 'On track'
                      BadgeKind = tskSuccess
                      ShowDot = True
                    end
                  end
                  object CasesCard: TTMSFNCCardPanel
                    Left = 0
                    Top = 142
                    Width = 270
                    Height = 130
                    TabOrder = 2
                    Header.Text = 'Support cases'
                    Footer.Text = '2 waiting for an answer'
                    OnPartClick = CardClick
                    object CasesValue: TTMSFNCHTMLText
                      Align = alLeft
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      TabOrder = 0
                      Font.Height = -22
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '7'
                    end
                    object OverdueBadge: TTMSFNCBadge
                      Align = alLeft
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      AlignWithMargins = True
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      TabOrder = 1
                      Text = 'Overdue'
                      BadgeKind = tskError
                      ShowDot = True
                    end
                  end
                  object BuildsCard: TTMSFNCCardPanel
                    Left = 282
                    Top = 142
                    Width = 270
                    Height = 130
                    TabOrder = 3
                    Header.Text = 'Builds'
                    Footer.Text = 'all green since Monday'
                    OnPartClick = CardClick
                    object BuildsValue: TTMSFNCHTMLText
                      Align = alLeft
                      Left = 19
                      Top = 54
                      Width = 110
                      Height = 56
                      TabOrder = 0
                      Font.Height = -22
                      HorizontalTextAlign = gtaLeading
                      Fill.Kind = gfkNone
                      Stroke.Kind = gskNone
                      Text = '42'
                    end
                    object StableBadge: TTMSFNCBadge
                      Align = alLeft
                      Left = 133
                      Top = 66
                      Width = 80
                      Height = 32
                      AlignWithMargins = True
                      Margins.Left = 4
                      Margins.Top = 12
                      Margins.Right = 0
                      Margins.Bottom = 12
                      TabOrder = 1
                      Text = 'Stable'
                      BadgeKind = tskInfo
                      ShowDot = True
                    end
                  end
                end
                object TeamActivityDivider: TTMSFNCDivider
                  Top = 316
                  Width = 552
                  Height = 28
                  TabOrder = 2
                  Text = 'Team activity'
                  TextPosition = dtpStart
                end
                object Team: TTMSFNCRepeater
                  Top = 352
                  Width = 552
                  Height = 248
                  TabOrder = 3
                  Appearance.ItemStroke.Kind = gskSolid
                  Appearance.ItemRounding = 8.000000000000000000
                  Appearance.ItemMargin = 4.000000000000000000
                  ItemHeight = 60.000000000000000000
                  OnBeforeDrawItem = TeamDraw
                  OnItemClick = TeamClick
                  object TeamAvatar: TTMSFNCAvatar
                    Left = 14
                    Top = 14
                    AvatarSize = avzSmall
                    TabOrder = 0
                    Visible = False
                    Text = 'Lucas Novak'
                  end
                  object TeamName: TTMSFNCHTMLText
                    Left = 62
                    Top = 9
                    Width = 260
                    Height = 22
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
                    Width = 370
                    Height = 20
                    TabOrder = 2
                    Visible = False
                    HorizontalTextAlign = gtaLeading
                    TextRole = gtrSecondary
                    Fill.Kind = gfkNone
                    Stroke.Kind = gskNone
                    Text = 'Mobile app 2.0: Beta release, 0% done'
                  end
                  object TeamBadge: TTMSFNCBadge
                    Left = 440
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
              Align = alClient
              Width = 834
              Height = 506
              TabOrder = 1
              Visible = False
              Preset = skpList
              Active = False
            end
          end
          object ProjectsPage: TTMSFNCPanel
            Align = alClient
            Width = 1034
            Height = 506
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            TabOrder = 2
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object ProjectHeader: TTMSFNCHeaderControl
              Align = alTop
              Width = 1034
              Height = 34
              TabOrder = 0
              Sections = <
                item
                  Text = 'Task'
                  Width = 230.000000000000000000
                end
                item
                  Text = 'Owner'
                  Width = 120.000000000000000000
                end
                item
                  Text = 'Status'
                  Width = 110.000000000000000000
                end
                item
                  Text = 'Progress'
                  Width = 90.000000000000000000
                  Alignment = gtaTrailing
                end>
              StretchLastSection = True
              OnSectionResized = HeaderResized
              OnSortChanged = ProjectSorted
            end
            object Projects: TTMSFNCListView
              Align = alClient
              Width = 1034
              Height = 472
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
            Align = alClient
            Width = 1034
            Height = 506
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            TabOrder = 3
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object DesignGroupBox: TTMSFNCGroupBox
              Align = alTop
              Width = 1034
              Height = 150
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              TabOrder = 0
              Text = 'Design'
              Description = 'Three people, two open positions'
              Collapsible = True
              OnAfterExpand = GroupToggled
              object DesignRow: TTMSFNCStackPanel
                Align = alClient
                Width = 1010
                Height = 87
                TabOrder = 0
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object OliviaBennettAvatar: TTMSFNCAvatar
                  Hint = 'Olivia Bennett'
                  ShowHint = True
                  Top = 13
                  AvatarSize = avzLarge
                  TabOrder = 0
                  Text = 'Olivia Bennett'
                  Status = avstOnline
                end
                object LiamCarterAvatar: TTMSFNCAvatar
                  Hint = 'Liam Carter'
                  ShowHint = True
                  Left = 76
                  Top = 13
                  AvatarSize = avzLarge
                  TabOrder = 1
                  Text = 'Liam Carter'
                  Status = avstAway
                end
                object SofiaMartinsAvatar: TTMSFNCAvatar
                  Hint = 'Sofia Martins'
                  ShowHint = True
                  Left = 152
                  Top = 13
                  AvatarSize = avzLarge
                  TabOrder = 2
                  Text = 'Sofia Martins'
                  Status = avstBusy
                end
              end
            end
            object MobileGroupBox: TTMSFNCGroupBox
              Align = alTop
              Top = 162
              Width = 1034
              Height = 51
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              TabOrder = 1
              Text = 'Mobile'
              Description = 'Four people'
              Collapsible = True
              Collapsed = True
              ExpandedHeight = 150.000000000000000000
              OnAfterExpand = GroupToggled
              object MobileRow: TTMSFNCStackPanel
                Align = alClient
                TabOrder = 0
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object EmmaLaurentAvatar: TTMSFNCAvatar
                  Hint = 'Emma Laurent'
                  ShowHint = True
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 0
                  Text = 'Emma Laurent'
                  Status = avstAway
                end
                object LucasNovakAvatar: TTMSFNCAvatar
                  Hint = 'Lucas Novak'
                  ShowHint = True
                  Left = 76
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 1
                  Text = 'Lucas Novak'
                  Status = avstBusy
                end
                object AvaThompsonAvatar: TTMSFNCAvatar
                  Hint = 'Ava Thompson'
                  ShowHint = True
                  Left = 152
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 2
                  Text = 'Ava Thompson'
                  Status = avstDoNotDisturb
                end
                object MateoRossiAvatar: TTMSFNCAvatar
                  Hint = 'Mateo Rossi'
                  ShowHint = True
                  Left = 228
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 3
                  Text = 'Mateo Rossi'
                  Status = avstOffline
                end
              end
            end
            object PlatformGroupBox: TTMSFNCGroupBox
              Align = alTop
              Top = 225
              Width = 1034
              Height = 51
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 12
              TabOrder = 2
              Text = 'Platform'
              Description = 'Five people'
              Collapsible = True
              Collapsed = True
              ExpandedHeight = 150.000000000000000000
              OnAfterExpand = GroupToggled
              object PlatformRow: TTMSFNCStackPanel
                Align = alClient
                TabOrder = 0
                Orientation = spnoHorizontal
                Gap = 16.000000000000000000
                Alignment = lpaCenter
                object OliviaBennettAvatar2: TTMSFNCAvatar
                  Hint = 'Olivia Bennett'
                  ShowHint = True
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 0
                  Text = 'Olivia Bennett'
                  Status = avstBusy
                end
                object LiamCarterAvatar2: TTMSFNCAvatar
                  Hint = 'Liam Carter'
                  ShowHint = True
                  Left = 76
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 1
                  Text = 'Liam Carter'
                  Status = avstDoNotDisturb
                end
                object SofiaMartinsAvatar2: TTMSFNCAvatar
                  Hint = 'Sofia Martins'
                  ShowHint = True
                  Left = 152
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 2
                  Text = 'Sofia Martins'
                  Status = avstOffline
                end
                object NoahFischerAvatar: TTMSFNCAvatar
                  Hint = 'Noah Fischer'
                  ShowHint = True
                  Left = 228
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 3
                  Text = 'Noah Fischer'
                  Status = avstOnline
                end
                object EmmaLaurentAvatar2: TTMSFNCAvatar
                  Hint = 'Emma Laurent'
                  ShowHint = True
                  Left = 304
                  Top = 70
                  AvatarSize = avzLarge
                  TabOrder = 4
                  Text = 'Emma Laurent'
                  Status = avstAway
                end
              end
            end
          end
          object SettingsPage: TTMSFNCPanel
            Align = alClient
            Width = 1034
            Height = 506
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 16
            TabOrder = 4
            Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object Stepper: TTMSFNCStepper
              Align = alTop
              Width = 1034
              Height = 84
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 8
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
              Align = alBottom
              Top = 458
              Width = 1034
              Height = 48
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 8
              Margins.Right = 0
              Margins.Bottom = 0
              TabOrder = 2
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Header.Visible = False
              object NextButton: TTMSFNCButton
                Default = True
                Left = 914
                Top = 8
                Width = 120
                Height = 32
                AlignWithMargins = True
                Margins.Left = 8
                Margins.Top = 8
                Margins.Right = 0
                Margins.Bottom = 8
                Align = alRight
                TabOrder = 0
                Text = 'Next'
                OnClick = NextClick
              end
              object BackButton: TTMSFNCButton
                Left = 786
                Top = 8
                Width = 120
                Height = 32
                AlignWithMargins = True
                Margins.Left = 8
                Margins.Top = 8
                Margins.Right = 0
                Margins.Bottom = 8
                Align = alRight
                TabOrder = 1
                Text = 'Back'
                OnClick = BackClick
              end
            end
            object StepText: TTMSFNCHTMLText
              Align = alClient
              Width = 758
              Height = 358
              TabOrder = 3
              HorizontalTextAlign = gtaLeading
              Text = '<b>Welcome</b><br><br>Tell the workspace who you are: the name on the avatar and the e-mail the toasts mention.'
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
  object Toast: TTMSFNCToast
    Host = Shell
    Left = 280
    Top = 24
  end
  object LoadTimer: TTimer
    Enabled = False
    Interval = 1500
    OnTimer = LoadTimerTimer
    Left = 344
    Top = 24
  end
end
