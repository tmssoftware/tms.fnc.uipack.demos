object ShowcaseForm: TShowcaseForm
  Left = 0
  Top = 0
  Caption = 'TMS FNC UI Pack - FNC Showcase'
  ClientHeight = 820
  ClientWidth = 1280
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  TextHeight = 15
  object TitleBar: TTMSFNCPanel
    Left = 0
    Top = 0
    Width = 1280
    Height = 56
    Align = alTop
    TabOrder = 0
    Header.Visible = False
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    object TitleActions: TTMSFNCPanel
      Left = 920
      Top = 0
      Width = 360
      Height = 56
      Align = alRight
      TabOrder = 0
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ThemesButton: TTMSFNCButton
        Left = 234
        Top = 12
        Width = 110
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 12
        Margins.Right = 16
        Margins.Bottom = 12
        Align = alRight
        TabOrder = 0
        Text = 'Themes'
        OnClick = ThemesButtonClick
      end
      object TitleModeSelector: TTMSFNCThemeSelector
        Left = 6
        Top = 12
        Width = 220
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 12
        Align = alRight
        TabOrder = 1
        Kind = tskModes
        ThemeManager = ThemeManager
      end
    end
    object AppTitle: TTMSFNCHTMLText
      Left = 20
      Top = 0
      Width = 200
      Height = 56
      AlignWithMargins = True
      Margins.Left = 20
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alLeft
      TabOrder = 1
      TabStop = False
      Font.Height = -16
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>FNC Showcase</b>'
    end
    object AskEdit: TTMSFNCEdit
      Left = 244
      Top = 12
      Width = 652
      Height = 32
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 12
      Margins.Right = 24
      Margins.Bottom = 12
      Align = alClient
      TabOrder = 2
      ShowClearButton = True
      TextHint = 'Ask, search or jump to a stop   (Ctrl+K)'
    end
  end
  object StatusBar: TTMSFNCStatusBar
    Left = 0
    Top = 792
    Width = 1280
    Height = 28
    Align = alBottom
    TabOrder = 1
    TabStop = False
    Panels = <
      item
        Text = 'Theme: '
        Style = spsThemeName
        Width = 240
      end
      item
        Text = '200 orders, 20 customers, 16 cards'
        Style = spsText
        Width = 300
      end
      item
        Style = spsText
        Width = 500
        Stretch = True
      end>
  end
  object Navigation: TTMSFNCSplitView
    Left = 0
    Top = 56
    Width = 220
    Height = 736
    Align = alLeft
    TabOrder = 2
    Items = <
      item
        Text = 'Tour'
        IconName = 'Navigation'
        DataInteger = 0
      end
      item
        Text = 'Stops'
        Kind = svikHeader
      end
      item
        Text = 'Themes and glass'
        IconName = 'PaintBucket'
        DataInteger = 1
      end
      item
        Text = 'Master-detail'
        IconName = 'SplitHorizontal'
        DataInteger = 2
      end
      item
        Text = 'Kanban'
        IconName = 'SquareMultiple'
        DataInteger = 3
      end
      item
        Text = 'Ask the grid'
        IconName = 'Sparkle'
        DataInteger = 4
      end
      item
        Text = 'Ask AI in the IDE'
        IconName = 'Wand'
        DataInteger = 5
      end
      item
        Text = '100,000 rows'
        IconName = 'TextBulletList'
        DataInteger = 6
      end
      item
        Text = 'Settings'
        IconName = 'Settings'
        DataInteger = 7
        InFooter = True
      end>
    ItemIndex = 0
    OpenedWidth = 220.000000000000000000
    OnItemIndexChanged = NavigationItemIndexChanged
  end
  object Content: TTMSFNCPanel
    Left = 220
    Top = 56
    Width = 1060
    Height = 736
    Align = alClient
    TabOrder = 3
    Header.Visible = False
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    object TourPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      TabOrder = 0
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object TourHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object TourActions: TTMSFNCPanel
          Left = 882
          Top = 0
          Width = 130
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object NextStopButton: TTMSFNCButton
            Left = 10
            Top = 16
            Width = 120
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alRight
            TabOrder = 0
            Default = True
            Text = 'Next stop'
            OnClick = NextStopButtonClick
          end
        end
        object TourTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 882
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object TourTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 882
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Take the tour</b>'
          end
          object TourSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 882
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Six stops, about ten minutes. Every stop is a real form you can open in the IDE. Press Ctrl+K anywhere to ask or to jump to a stop.'
          end
        end
      end
      object TourStepper: TTMSFNCStepper
        Left = 24
        Top = 96
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 1
        Steps = <
          item
            Text = 'Themes and glass'
          end
          item
            Text = 'Master-detail'
          end
          item
            Text = 'Kanban'
          end
          item
            Text = 'Ask the grid'
          end
          item
            Text = 'Ask AI in the IDE'
          end
          item
            Text = '100,000 rows'
          end>
        ClickMode = stcmAll
        OnStepClick = TourStepperStepClick
      end
      object TourRow1: TTMSFNCPanel
        Left = 24
        Top = 176
        Width = 1012
        Height = 220
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 2
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        ChildLayout = pclEqualColumns
        object ThemesTile: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 330
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 0
          Header.Text = 'Themes and glass'
          Header.Description = 'Stop 1'
          Footer.Visible = True
          Footer.Text = 'Open stop 1'
          AllowClick = True
          Tag = 1
          OnClick = TileClick
          object ThemesTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 322
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Switch between the Glass, Fluent, Microsoft 365 and Material 3 themes while the app runs.'
          end
        end
        object MasterDetailTile: TTMSFNCCardPanel
          Left = 346
          Top = 0
          Width = 330
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 1
          Header.Text = 'Master-detail in the grid'
          Header.Description = 'Stop 2'
          Footer.Visible = True
          Footer.Text = 'Open stop 2'
          AllowClick = True
          Tag = 2
          OnClick = TileClick
          object MasterDetailTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 322
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Open a customer into its orders in place; the order you pick shows as a card.'
          end
        end
        object KanbanTile: TTMSFNCCardPanel
          Left = 692
          Top = 0
          Width = 320
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alClient
          TabOrder = 2
          Header.Text = 'Kanban with limits'
          Header.Description = 'Stop 3'
          Footer.Visible = True
          Footer.Text = 'Open stop 3'
          AllowClick = True
          Tag = 3
          OnClick = TileClick
          object KanbanTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 312
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Swimlanes and work-in-progress limits the board enforces. Add a thousand cards: it stays fast.'
          end
        end
      end
      object TourRow2: TTMSFNCPanel
        Left = 24
        Top = 412
        Width = 1012
        Height = 220
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 3
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        ChildLayout = pclEqualColumns
        object AskTile: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 330
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 0
          Header.Text = 'Ask the grid in words'
          Header.Description = 'Stop 4'
          Footer.Visible = True
          Footer.Text = 'Open stop 4'
          AllowClick = True
          Tag = 4
          OnClick = TileClick
          object AskTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 322
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'A sentence becomes a filter you accept or undo; a question gets an answer from the rows.'
          end
        end
        object IdeTile: TTMSFNCCardPanel
          Left = 346
          Top = 0
          Width = 330
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 1
          Header.Text = 'Ask AI in the IDE'
          Header.Description = 'Stop 5'
          Footer.Visible = True
          Footer.Text = 'Open stop 5'
          AllowClick = True
          Tag = 5
          OnClick = TileClick
          object IdeTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 322
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Describe the form in the designer and get a plan that says why for every step.'
          end
        end
        object RowsTile: TTMSFNCCardPanel
          Left = 692
          Top = 0
          Width = 320
          Height = 220
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alClient
          TabOrder = 2
          Header.Text = '100,000 rows'
          Header.Description = 'Stop 6'
          Footer.Visible = True
          Footer.Text = 'Open stop 6'
          AllowClick = True
          Tag = 6
          OnClick = TileClick
          object RowsTileText: TTMSFNCHTMLText
            Left = 4
            Top = 4
            Width = 312
            Height = 212
            AlignWithMargins = True
            Margins.Left = 4
            Margins.Top = 4
            Margins.Right = 4
            Margins.Bottom = 4
            Align = alClient
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Scroll, sort and filter a large data set, and switch the theme while it scrolls.'
          end
        end
      end
    end
    object ThemesPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 1
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ThemesHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object ThemesActions: TTMSFNCPanel
          Left = 872
          Top = 0
          Width = 140
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ThemePanelButton: TTMSFNCButton
            Left = 10
            Top = 16
            Width = 130
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alRight
            TabOrder = 0
            Default = True
            Text = 'Theme panel'
            OnClick = ThemesButtonClick
          end
        end
        object ThemesTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 872
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ThemesTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 872
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Themes and glass</b>'
          end
          object ThemesSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 872
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Every control here follows the theme. The theme panel switches the Glass and Fluent themes, light and dark, the backdrop and the glass.'
          end
        end
      end
      object GalleryRow: TTMSFNCPanel
        Left = 24
        Top = 96
        Width = 1012
        Height = 440
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object OrderCard: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 470
          Height = 440
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 0
          Header.Text = 'Order 10425'
          Header.Description = 'Lumenfold Group, packing'
          object OrderCardContent: TTMSFNCPanel
            Left = 0
            Top = 0
            Width = 470
            Height = 440
            Align = alClient
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object CustomerCaption: TTMSFNCHTMLText
              Left = 0
              Top = 0
              Width = 102
              Height = 32
              TabOrder = 0
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Customer'
            end
            object CustomerEdit: TTMSFNCEdit
              Left = 110
              Top = 0
              Width = 328
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 1
              Text = 'Lumenfold Group'
            end
            object StatusCaption: TTMSFNCHTMLText
              Left = 0
              Top = 40
              Width = 102
              Height = 32
              TabOrder = 2
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Status'
            end
            object StatusCombo: TTMSFNCComboBox
              Left = 110
              Top = 40
              Width = 328
              Height = 30
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 3
              Items.Strings = (
                'Open'
                'Packing'
                'Shipped'
                'Late')
              ItemIndex = 1
              Style = csDropDownList
            end
            object FulfilmentCaption: TTMSFNCHTMLText
              Left = 0
              Top = 80
              Width = 102
              Height = 32
              TabOrder = 4
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Fulfilment'
            end
            object FulfilmentTrack: TTMSFNCTrackBar
              Left = 110
              Top = 80
              Width = 264
              Height = 30
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 5
              Value = 68.000000000000000000
              OnValueChange = FulfilmentTrackValueChange
            end
            object FulfilmentValue: TTMSFNCHTMLText
              Left = 382
              Top = 80
              Width = 56
              Height = 32
              Anchors = [akTop, akRight]
              TabOrder = 6
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = '68 %'
            end
            object ExpressCaption: TTMSFNCHTMLText
              Left = 0
              Top = 120
              Width = 102
              Height = 32
              TabOrder = 7
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Express'
            end
            object ExpressSwitch: TTMSFNCSwitch
              Left = 110
              Top = 120
              Width = 52
              Height = 30
              TabOrder = 8
              State = ssOn
            end
            object ExpressText: TTMSFNCHTMLText
              Left = 174
              Top = 120
              Width = 200
              Height = 32
              TabOrder = 9
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Express delivery'
            end
            object ConfirmCaption: TTMSFNCHTMLText
              Left = 0
              Top = 160
              Width = 102
              Height = 32
              TabOrder = 10
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Confirmation'
            end
            object ConfirmCheck: TTMSFNCCheckBox
              Left = 110
              Top = 160
              Width = 328
              Height = 30
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 11
              Checked = True
              Text = 'Send to Nina Vogel'
            end
            object CarrierCaption: TTMSFNCHTMLText
              Left = 0
              Top = 200
              Width = 102
              Height = 32
              TabOrder = 12
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Carrier'
            end
            object RoadRadio: TTMSFNCRadioButton
              Left = 110
              Top = 200
              Width = 80
              Height = 32
              TabOrder = 13
              Checked = True
              GroupName = 'Carrier'
              Text = 'Road'
            end
            object AirRadio: TTMSFNCRadioButton
              Left = 194
              Top = 200
              Width = 80
              Height = 32
              TabOrder = 14
              GroupName = 'Carrier'
              Text = 'Air'
            end
            object SeaRadio: TTMSFNCRadioButton
              Left = 278
              Top = 200
              Width = 80
              Height = 32
              TabOrder = 15
              GroupName = 'Carrier'
              Text = 'Sea'
            end
            object PeriodSegmented: TTMSFNCSegmentedControl
              Left = 110
              Top = 244
              Width = 240
              Height = 32
              TabOrder = 16
              Items = <
                item
                  Text = 'Day'
                end
                item
                  Text = 'Week'
                  Selected = True
                end
                item
                  Text = 'Month'
                end>
            end
            object PeriodCaption: TTMSFNCHTMLText
              Left = 0
              Top = 244
              Width = 102
              Height = 32
              TabOrder = 17
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Period'
            end
            object SaveOrderButton: TTMSFNCButton
              Left = 0
              Top = 296
              Width = 120
              Height = 32
              TabOrder = 18
              Default = True
              Text = 'Save order'
            end
            object CancelOrderButton: TTMSFNCButton
              Left = 128
              Top = 296
              Width = 100
              Height = 32
              TabOrder = 19
              Text = 'Cancel'
            end
            object DiscardOrderButton: TTMSFNCButton
              Left = 236
              Top = 296
              Width = 130
              Height = 32
              TabOrder = 20
              Text = 'Discard draft'
            end
          end
        end
        object GalleryCard: TTMSFNCCardPanel
          Left = 486
          Top = 0
          Width = 526
          Height = 440
          Align = alClient
          TabOrder = 1
          Header.Text = 'Status colours, tabs and inputs'
          Header.Description = 'The colours come from the theme'
          object GalleryCardContent: TTMSFNCPanel
            Left = 0
            Top = 0
            Width = 526
            Height = 440
            Align = alClient
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object BadgesCaption: TTMSFNCHTMLText
              Left = 0
              Top = 0
              Width = 300
              Height = 24
              TabOrder = 0
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Status colours'
            end
            object OpenBadge: TTMSFNCBadge
              Left = 0
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 1
              Visible = True
              Text = 'Open'
              BadgeKind = tskInfo
              Shape = bshPill
            end
            object PackingBadge: TTMSFNCBadge
              Left = 78
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 2
              Visible = True
              Text = 'Packing'
              BadgeKind = tskWarning
              Shape = bshPill
            end
            object ShippedBadge: TTMSFNCBadge
              Left = 156
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 3
              Visible = True
              Text = 'Shipped'
              BadgeKind = tskSuccess
              Shape = bshPill
            end
            object LateBadge: TTMSFNCBadge
              Left = 234
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 4
              Visible = True
              Text = 'Late'
              BadgeKind = tskError
              Shape = bshPill
            end
            object PlannedBadge: TTMSFNCBadge
              Left = 312
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 5
              Visible = True
              Text = 'Planned'
              BadgeKind = tskNeutral
              Shape = bshPill
            end
            object AIBadge: TTMSFNCBadge
              Left = 390
              Top = 32
              Width = 70
              Height = 24
              TabOrder = 6
              Visible = True
              Text = 'AI'
              BadgeKind = tskAccent
              Shape = bshPill
            end
            object TabsCaption: TTMSFNCHTMLText
              Left = 0
              Top = 80
              Width = 300
              Height = 24
              TabOrder = 7
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Tabs'
            end
            object DetailTabs: TTMSFNCTabSet
              Left = 0
              Top = 112
              Width = 420
              Height = 36
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 8
              Tabs = <
                item
                  Text = 'Details'
                  CloseButton = False
                end
                item
                  Text = 'Lines'
                  CloseButton = False
                end
                item
                  Text = 'History'
                  CloseButton = False
                end>
            end
            object InputsCaption: TTMSFNCHTMLText
              Left = 0
              Top = 164
              Width = 300
              Height = 24
              TabOrder = 9
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Inputs'
            end
            object GallerySearch: TTMSFNCEdit
              Left = 0
              Top = 192
              Width = 200
              Height = 32
              TabOrder = 10
              ShowClearButton = True
              TextHint = 'Search orders'
            end
            object DisabledEdit: TTMSFNCEdit
              Left = 212
              Top = 192
              Width = 200
              Height = 32
              TabOrder = 11
              Text = 'Disabled'
              Enabled = False
            end
            object ProgressCaption: TTMSFNCHTMLText
              Left = 0
              Top = 240
              Width = 300
              Height = 24
              TabOrder = 12
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Progress'
            end
            object GalleryProgress: TTMSFNCProgressBar
              Left = 0
              Top = 268
              Width = 412
              Height = 16
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 13
              Maximum = 100.000000000000000000
              Minimum = 0.000000000000000000
              Value = 68.000000000000000000
              Layout.ShowValue = False
            end
          end
        end
      end
    end
    object MasterDetailPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 2
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object MasterDetailHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object MasterDetailActions: TTMSFNCPanel
          Left = 702
          Top = 0
          Width = 310
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object CustomerFilter: TTMSFNCSegmentedControl
            Left = 10
            Top = 16
            Width = 300
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alRight
            TabOrder = 0
            Items = <
              item
                Text = 'All customers'
                Selected = True
              end
              item
                Text = 'With late orders'
              end>
            OnChange = CustomerFilterChange
          end
        end
        object MasterDetailTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 702
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object MasterDetailTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 702
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Master-detail</b>'
          end
          object MasterDetailSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 702
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Customers and their orders in one grid; open a customer and pick an order.'
          end
        end
      end
      object MasterDetailBody: TTMSFNCPanel
        Left = 24
        Top = 96
        Width = 1012
        Height = 616
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 24
        Align = alClient
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object RecordCard: TTMSFNCCardPanel
          Left = 712
          Top = 0
          Width = 300
          Height = 616
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alRight
          TabOrder = 0
          Header.Text = 'Order'
          Header.Description = 'Select an order'
          object RecordEmpty: TTMSFNCHTMLText
            Left = 8
            Top = 8
            Width = 284
            Height = 64
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Open a customer with the arrow in front of its name and select one of its orders.'
          end
          object RecordBody: TTMSFNCPanel
            Left = 0
            Top = 72
            Width = 300
            Height = 544
            Align = alClient
            Visible = False
            TabOrder = 1
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object RecordStatus: TTMSFNCBadge
              Left = 8
              Top = 8
              Width = 80
              Height = 24
              TabOrder = 0
              Visible = True
              Text = 'Open'
              BadgeKind = tskInfo
              Shape = bshPill
            end
            object RecordCustomerCaption: TTMSFNCHTMLText
              Left = 8
              Top = 44
              Width = 90
              Height = 28
              TabOrder = 1
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Customer'
            end
            object RecordCustomer: TTMSFNCHTMLText
              Left = 100
              Top = 44
              Width = 168
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 2
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object RecordContactCaption: TTMSFNCHTMLText
              Left = 8
              Top = 74
              Width = 90
              Height = 28
              TabOrder = 3
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Contact'
            end
            object RecordContact: TTMSFNCHTMLText
              Left = 100
              Top = 74
              Width = 168
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 4
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object RecordDateCaption: TTMSFNCHTMLText
              Left = 8
              Top = 104
              Width = 90
              Height = 28
              TabOrder = 5
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Date'
            end
            object RecordDate: TTMSFNCHTMLText
              Left = 100
              Top = 104
              Width = 168
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 6
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object RecordAmountCaption: TTMSFNCHTMLText
              Left = 8
              Top = 134
              Width = 90
              Height = 28
              TabOrder = 7
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Amount'
            end
            object RecordAmount: TTMSFNCHTMLText
              Left = 100
              Top = 134
              Width = 168
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 8
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object RecordFulfilmentCaption: TTMSFNCHTMLText
              Left = 8
              Top = 164
              Width = 90
              Height = 28
              TabOrder = 9
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Fulfilment'
            end
            object RecordFulfilment: TTMSFNCHTMLText
              Left = 100
              Top = 164
              Width = 168
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 10
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object RecordProgress: TTMSFNCProgressBar
              Left = 8
              Top = 198
              Width = 260
              Height = 8
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 11
              Maximum = 100.000000000000000000
              Minimum = 0.000000000000000000
              Value = 0.000000000000000000
              Layout.ShowValue = False
            end
            object RecordExpress: TTMSFNCHTMLText
              Left = 8
              Top = 214
              Width = 260
              Height = 28
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 12
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object ShipButton: TTMSFNCButton
              Left = 8
              Top = 254
              Width = 150
              Height = 32
              TabOrder = 13
              Default = True
              Text = 'Mark as shipped'
              OnClick = ShipButtonClick
            end
          end
        end
        object CustomersGrid: TTMSFNCDataGrid
          Left = 0
          Top = 0
          Width = 696
          Height = 616
          Align = alClient
          TabOrder = 1
          DataSource = ShowcaseData.CustomersSource
          DataOptions.AllowDelete = False
          DataOptions.AllowInsert = False
          DataOptions.NewRowLine = False
          Options.Selection.Mode = gsmSingleRow
          Options.Sorting.Enabled = True
          MasterDetail.Enabled = True
          MasterDetail.Summary = '%count:order|orders% '#183' %sum:Amount%'
          MasterDetail.DetailHeight = 240
          MasterDetail.AllowEdit = False
          OnDetailCreated = CustomersGridDetailCreated
        end
      end
    end
    object KanbanPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 3
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object KanbanHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object KanbanActions: TTMSFNCPanel
          Left = 612
          Top = 0
          Width = 400
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object KanbanInfo: TTMSFNCHTMLText
            Left = 0
            Top = 16
            Width = 400
            Height = 32
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alClient
            TabOrder = 0
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = ''
            HorizontalTextAlign = gtaTrailing
          end
        end
        object KanbanTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 612
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object KanbanTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 612
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Sprint board</b>'
          end
          object KanbanSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 612
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Checkout and payments. Drag a card onto a full column: the board enforces its limits.'
          end
        end
      end
      object KanbanBar: TTMSFNCPanel
        Left = 24
        Top = 92
        Width = 1012
        Height = 36
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object CardFilter: TTMSFNCEdit
          Left = 0
          Top = 0
          Width = 220
          Height = 36
          Align = alLeft
          TabOrder = 0
          ShowClearButton = True
          OnChange = CardFilterChange
          TextHint = 'Filter cards'
        end
        object LanesCheck: TTMSFNCCheckBox
          Left = 236
          Top = 0
          Width = 110
          Height = 36
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 1
          Checked = True
          Text = 'Swimlanes'
          OnChange = LanesCheckChange
        end
        object LimitCheck: TTMSFNCCheckBox
          Left = 354
          Top = 0
          Width = 190
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 2
          Checked = True
          Text = 'Limit work in progress'
          OnChange = LimitCheckChange
        end
        object ArchiveCheck: TTMSFNCCheckBox
          Left = 552
          Top = 0
          Width = 230
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 3
          Text = 'Add 1,000 archived cards'
          OnChange = ArchiveCheckChange
        end
        object NewCardButton: TTMSFNCButton
          Left = 902
          Top = 0
          Width = 110
          Height = 36
          Align = alRight
          TabOrder = 4
          Text = 'New card'
          OnClick = NewCardButtonClick
        end
      end
      object KanbanBody: TTMSFNCPanel
        Left = 24
        Top = 140
        Width = 1012
        Height = 572
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 24
        Align = alClient
        TabOrder = 2
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object CardDetails: TTMSFNCCardPanel
          Left = 708
          Top = 0
          Width = 304
          Height = 572
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alRight
          TabOrder = 0
          Header.Text = 'Card'
          Header.Description = 'Select a card to edit it'
          object CardEmpty: TTMSFNCHTMLText
            Left = 8
            Top = 8
            Width = 288
            Height = 80
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Select a card on the board to see and change its details here.'
          end
          object CardFields: TTMSFNCPanel
            Left = 0
            Top = 88
            Width = 304
            Height = 484
            Align = alClient
            Visible = False
            TabOrder = 1
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object CardTitleCaption: TTMSFNCHTMLText
              Left = 0
              Top = 8
              Width = 212
              Height = 24
              TabOrder = 0
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Title'
            end
            object CardTitleEdit: TTMSFNCEdit
              Left = 0
              Top = 32
              Width = 304
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 1
              Text = ''
              OnChange = CardFieldChange
            end
            object CardOwnerCaption: TTMSFNCHTMLText
              Left = 0
              Top = 72
              Width = 212
              Height = 24
              TabOrder = 2
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Owner'
            end
            object CardOwnerCombo: TTMSFNCComboBox
              Left = 0
              Top = 96
              Width = 304
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 3
              Style = csDropDownList
              OnItemSelected = CardOwnerComboItemSelected
            end
            object CardPriorityCaption: TTMSFNCHTMLText
              Left = 0
              Top = 136
              Width = 212
              Height = 24
              TabOrder = 4
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Priority'
            end
            object CardPriority: TTMSFNCSegmentedControl
              Left = 0
              Top = 160
              Width = 304
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 5
              Items = <
                item
                  Text = 'Low'
                end
                item
                  Text = 'Normal'
                end
                item
                  Text = 'High'
                end
                item
                  Text = 'Blocker'
                end>
              OnChange = CardFieldChange
            end
            object CardPointsCaption: TTMSFNCHTMLText
              Left = 0
              Top = 200
              Width = 212
              Height = 24
              TabOrder = 6
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Story points and due date'
            end
            object CardPoints: TTMSFNCNumberBox
              Left = 0
              Top = 224
              Width = 104
              Height = 32
              TabOrder = 7
              Decimals = 0
              MaxValue = 21.000000000000000000
              OnChange = CardFieldChange
            end
            object CardDue: TTMSFNCDatePicker
              Left = 112
              Top = 224
              Width = 192
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 8
              OnDateSelected = CardDueDateSelected
            end
            object CardNotesCaption: TTMSFNCHTMLText
              Left = 0
              Top = 264
              Width = 212
              Height = 24
              TabOrder = 9
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Notes'
            end
            object CardNotes: TTMSFNCHTMLText
              Left = 0
              Top = 288
              Width = 304
              Height = 64
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 10
              TabStop = False
              HorizontalTextAlign = gtaLeading
              VerticalTextAlign = gtaLeading
              WordWrapping = True
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object MoveCardButton: TTMSFNCButton
              Left = 0
              Top = 360
              Width = 304
              Height = 32
              Anchors = [akLeft, akTop, akRight]
              TabOrder = 11
              Text = 'Move to next column'
              OnClick = MoveCardButtonClick
            end
          end
        end
        object Board: TTMSFNCKanbanBoard
          Left = 0
          Top = 0
          Width = 692
          Height = 572
          Align = alClient
          TabOrder = 1
          Columns = <
            item
              HeaderText = 'Backlog'
              FooterVisible = True
              Width = 165.000000000000000000
            end
            item
              HeaderText = 'To do'
              FooterVisible = True
              Width = 165.000000000000000000
              WIPLimit = 6
            end
            item
              HeaderText = 'In progress'
              FooterVisible = True
              Width = 165.000000000000000000
              WIPLimit = 3
            end
            item
              HeaderText = 'Review'
              FooterVisible = True
              Width = 165.000000000000000000
              WIPLimit = 2
            end
            item
              HeaderText = 'Done'
              FooterVisible = True
              Width = 165.000000000000000000
              Expandable = True
              Expanded = False
            end>
          Lanes = <
            item
              Text = 'Expedite'
            end
            item
              Text = 'Planned'
            end>
          ColumnsAppearance.Stretch = True
          Interaction.DragDropMode = kbdmMove
          Interaction.EnforceWIPLimit = True
          Interaction.MouseEditMode = kbemDoubleClick
          OnSelectItem = BoardSelectItem
          OnBeforeDropItem = BoardBeforeDropItem
          OnAfterDropItem = BoardAfterDropItem
        end
      end
    end
    object AskPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 4
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object AskHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object AskActions: TTMSFNCPanel
          Left = 592
          Top = 0
          Width = 420
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ViewChips: TTMSFNCSegmentedControl
            Left = 10
            Top = 16
            Width = 340
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alRight
            TabOrder = 0
            AutoSize = True
            Items = <
              item
                Text = 'All orders'
                Selected = True
              end
              item
                Text = 'Late'
              end
              item
                Text = 'Late by customer'
              end>
            Style = scsChips
            OnChange = ViewChipsChange
          end
        end
        object AskTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 592
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object AskTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 662
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Ask the grid</b>'
          end
          object AskSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 662
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'A sentence becomes a filter you accept or undo; a question gets an answer.'
          end
        end
      end
      object SuggestionBar: TTMSFNCPanel
        Left = 24
        Top = 92
        Width = 1012
        Height = 32
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object SuggestionCaption: TTMSFNCHTMLText
          Left = 0
          Top = 0
          Width = 40
          Height = 32
          Align = alLeft
          TabOrder = 0
          TabStop = False
          TextRole = gtrSecondary
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Try'
        end
        object SuggestFilterButton: TTMSFNCButton
          Left = 40
          Top = 0
          Width = 330
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 1
          Text = 'Late orders over 2,000 in Europe, biggest first'
          OnClick = SuggestionClick
        end
        object SuggestQuestionButton: TTMSFNCButton
          Left = 378
          Top = 0
          Width = 300
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 2
          Text = 'Which customer has the most late orders?'
          OnClick = SuggestionClick
        end
        object SuggestGroupButton: TTMSFNCButton
          Left = 686
          Top = 0
          Width = 210
          Height = 32
          Align = alLeft
          TabOrder = 3
          Text = 'Group by status with totals'
          OnClick = SuggestionClick
        end
      end
      object AskBody: TTMSFNCPanel
        Left = 24
        Top = 136
        Width = 1012
        Height = 576
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 12
        Margins.Right = 24
        Margins.Bottom = 24
        Align = alClient
        TabOrder = 2
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object AnswerCard: TTMSFNCCardPanel
          Left = 692
          Top = 0
          Width = 320
          Height = 576
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Align = alRight
          TabOrder = 0
          Header.Text = 'Answer'
          Header.Description = 'What the companion did'
          object AnswerButtons: TTMSFNCPanel
            Left = 8
            Top = 8
            Width = 304
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object UndoRequestButton: TTMSFNCButton
              Left = 0
              Top = 0
              Width = 90
              Height = 32
              Align = alLeft
              TabOrder = 0
              Text = 'Undo'
              OnClick = UndoRequestButtonClick
            end
            object SaveViewButton: TTMSFNCButton
              Left = 98
              Top = 0
              Width = 130
              Height = 32
              AlignWithMargins = True
              Margins.Left = 8
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alLeft
              TabOrder = 1
              Text = 'Save the view'
              OnClick = SaveViewButtonClick
            end
          end
          object AnswerText: TTMSFNCHTMLText
            Left = 8
            Top = 48
            Width = 304
            Height = 180
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 1
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Pick an example next to Try, or ask in your own words: press Ctrl+K on the grid or use the sparkle button at its top right.'
          end
          object ProposalButtons: TTMSFNCPanel
            Left = 8
            Top = 236
            Width = 304
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            Visible = False
            TabOrder = 2
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object AcceptButton: TTMSFNCButton
              Left = 0
              Top = 0
              Width = 100
              Height = 32
              Align = alLeft
              TabOrder = 0
              Default = True
              Text = 'Accept'
              OnClick = AcceptButtonClick
            end
            object SkipButton: TTMSFNCButton
              Left = 108
              Top = 0
              Width = 90
              Height = 32
              AlignWithMargins = True
              Margins.Left = 8
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              Align = alLeft
              TabOrder = 1
              Text = 'Skip'
              OnClick = SkipButtonClick
            end
          end
          object ModelBar: TTMSFNCPanel
            Left = 8
            Top = 448
            Width = 304
            Height = 120
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 8
            Margins.Bottom = 8
            Align = alBottom
            TabOrder = 3
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object ModelText: TTMSFNCHTMLText
              Left = 0
              Top = 0
              Width = 304
              Height = 88
              Align = alClient
              TabOrder = 0
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              VerticalTextAlign = gtaLeading
              WordWrapping = True
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object ModelButtons: TTMSFNCPanel
              Left = 0
              Top = 88
              Width = 304
              Height = 32
              Align = alBottom
              TabOrder = 1
              Header.Visible = False
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              object AISettingsButton: TTMSFNCButton
                Left = 0
                Top = 0
                Width = 130
                Height = 32
                Align = alLeft
                TabOrder = 0
                Text = 'AI settings...'
                OnClick = AISettingsButtonClick
              end
            end
          end
        end
        object OrdersGrid: TTMSFNCDataGrid
          Left = 0
          Top = 0
          Width = 676
          Height = 576
          Align = alClient
          TabOrder = 1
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
    end
    object IdePage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 5
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object IdeHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object IdeTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 1012
          Height = 64
          Align = alClient
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object IdeTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 1012
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Ask AI in the IDE</b>'
          end
          object IdeSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 1012
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Describe the form in the designer: FNC answers with a plan, a reason for each step, and changes nothing until you accept it.'
          end
        end
      end
      object IdeBody: TTMSFNCPanel
        Left = 24
        Top = 96
        Width = 1012
        Height = 616
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 24
        Align = alClient
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object IdeStepsCard: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 380
          Height = 616
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 0
          Header.Text = 'In the IDE'
          Header.Description = 'Four steps, no code'
          object IdeStep1: TTMSFNCHTMLText
            Left = 8
            Top = 8
            Width = 364
            Height = 64
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>1</b>&nbsp;&nbsp;Select an FNC control in the form designer, for example DataGrid1.'
          end
          object IdeStep2: TTMSFNCHTMLText
            Left = 8
            Top = 80
            Width = 364
            Height = 64
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 1
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>2</b>&nbsp;&nbsp;Right-click it and choose <b>Ask AI...</b>'
          end
          object IdeStep3: TTMSFNCHTMLText
            Left = 8
            Top = 152
            Width = 364
            Height = 64
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 2
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>3</b>&nbsp;&nbsp;Describe what the form should do in a sentence, as on the right.'
          end
          object IdeStep4: TTMSFNCHTMLText
            Left = 8
            Top = 224
            Width = 364
            Height = 64
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 3
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>4</b>&nbsp;&nbsp;Read the plan: every step says why. <b>Hold to preview</b> shows it on the form; <b>Accept</b> applies it.'
          end
          object IdeNote: TTMSFNCHTMLText
            Left = 8
            Top = 304
            Width = 364
            Height = 84
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 4
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Ask AI uses the model you choose in AI settings: a cloud service with your own key or a model on your own computer. This page shows a plan it made; nothing here calls a model.'
          end
        end
        object IdePlanCard: TTMSFNCCardPanel
          Left = 396
          Top = 0
          Width = 616
          Height = 616
          Align = alClient
          TabOrder = 1
          Header.Text = 'Ask AI'
          Header.Description = 'Selection: DataGrid1'
          object IdePrompt: TTMSFNCHTMLText
            Left = 8
            Top = 8
            Width = 600
            Height = 48
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 0
            Align = alTop
            TabOrder = 0
            TabStop = False
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<i>Show the customers with their orders below, a total per customer, and let users ask the grid in words.</i>'
          end
          object IdePlanFooter: TTMSFNCHTMLText
            Left = 8
            Top = 568
            Width = 600
            Height = 40
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 8
            Margins.Bottom = 8
            Align = alBottom
            TabOrder = 1
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Nothing on the form changes until you accept a step; the plan stays open while you try it.'
          end
          object IdePlan: TTMSFNCAIPlanView
            Left = 8
            Top = 64
            Width = 600
            Height = 496
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 8
            Margins.Right = 8
            Margins.Bottom = 8
            Align = alClient
            TabOrder = 2
            Actions = []
            ReadOnly = True
          end
        end
      end
    end
    object RowsPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 6
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object RowsHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object RowsActions: TTMSFNCPanel
          Left = 632
          Top = 0
          Width = 380
          Height = 64
          Align = alRight
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object RefillButton: TTMSFNCButton
            Left = 270
            Top = 16
            Width = 110
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 16
            Margins.Right = 0
            Margins.Bottom = 16
            Align = alRight
            TabOrder = 0
            Text = 'Fill again'
            OnClick = RefillButtonClick
          end
          object RowsInfo: TTMSFNCHTMLText
            Left = 0
            Top = 16
            Width = 254
            Height = 32
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 16
            Margins.Right = 8
            Margins.Bottom = 16
            Align = alClient
            TabOrder = 1
            TabStop = False
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = ''
            HorizontalTextAlign = gtaTrailing
          end
        end
        object RowsTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 632
          Height = 64
          Align = alClient
          TabOrder = 1
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object RowsTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 632
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>100,000 rows</b>'
          end
          object RowsSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 632
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Scroll, sort and filter a large data set, and switch the theme while it scrolls.'
          end
        end
      end
      object BigGrid: TTMSFNCDataGrid
        Left = 24
        Top = 96
        Width = 1012
        Height = 616
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 24
        Align = alClient
        TabOrder = 1
        Columns = <
          item
            Header = 'Order'
            Width = 90.000000000000000000
          end
          item
            Header = 'Customer'
            Width = 240.000000000000000000
          end
          item
            Header = 'Region'
            Width = 120.000000000000000000
          end
          item
            Header = 'Date'
            Width = 120.000000000000000000
            Formatting.Type = gdftDate
            Formatting.Format = 'd mmm yyyy'
            Settings = [gcsFormatting]
          end
          item
            Header = 'Amount'
            Width = 120.000000000000000000
            Formatting.Type = gdftFloat
            Formatting.Format = '#,##0.00'
            Settings = [gcsFormatting]
          end
          item
            Header = 'Status'
            Width = 100.000000000000000000
          end
          item
            Header = 'Fulfilment'
            Width = 100.000000000000000000
            Formatting.Type = gdftNumber
            Formatting.Format = '%.0f %%'
            Settings = [gcsFormatting]
          end>
        FixedColumnCount = 0
        Options.Column.Stretching.Enabled = True
        Options.Selection.Mode = gsmSingleRow
        Options.Sorting.Enabled = True
        Options.Filtering.Enabled = True
      end
    end
    object SettingsPage: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 1060
      Height = 736
      Align = alClient
      Visible = False
      TabOrder = 7
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object SettingsHeader: TTMSFNCPanel
        Left = 24
        Top = 16
        Width = 1012
        Height = 64
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 0
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object SettingsTexts: TTMSFNCPanel
          Left = 0
          Top = 0
          Width = 1012
          Height = 64
          Align = alClient
          TabOrder = 0
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object SettingsTitle: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 1012
            Height = 32
            Align = alTop
            TabOrder = 0
            TabStop = False
            Font.Height = -20
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Settings</b>'
          end
          object SettingsSubtitle: TTMSFNCHTMLText
            Left = 0
            Top = 32
            Width = 1012
            Height = 24
            Align = alTop
            TabOrder = 1
            TabStop = False
            Font.Height = -13
            TextRole = gtrSecondary
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'For this run of the app: nothing is written to disk.'
          end
        end
      end
      object SettingsBody: TTMSFNCPanel
        Left = 24
        Top = 96
        Width = 1012
        Height = 420
        AlignWithMargins = True
        Margins.Left = 24
        Margins.Top = 16
        Margins.Right = 24
        Margins.Bottom = 0
        Align = alTop
        TabOrder = 1
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        ChildLayout = pclEqualColumns
        object AppearanceCard: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 320
          Height = 420
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 0
          Header.Text = 'Appearance'
          Header.Description = 'Theme, mode, accent and glass'
          object AppearanceCardContent: TTMSFNCPanel
            Left = 0
            Top = 0
            Width = 320
            Height = 420
            Align = alClient
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object OpenThemePanelButton: TTMSFNCButton
              Left = 0
              Top = 4
              Width = 150
              Height = 32
              TabOrder = 0
              Default = True
              Text = 'Theme panel...'
              OnClick = ThemesButtonClick
            end
            object DensityCaption: TTMSFNCHTMLText
              Left = 0
              Top = 52
              Width = 270
              Height = 24
              TabOrder = 1
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Density'
            end
            object DensitySegmented: TTMSFNCSegmentedControl
              Left = 0
              Top = 76
              Width = 270
              Height = 32
              TabOrder = 2
              Items = <
                item
                  Text = 'Compact'
                end
                item
                  Text = 'Standard'
                  Selected = True
                end
                item
                  Text = 'Roomy'
                end>
              OnChange = DensitySegmentedChange
            end
          end
        end
        object MotionCard: TTMSFNCCardPanel
          Left = 336
          Top = 0
          Width = 320
          Height = 420
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Align = alLeft
          TabOrder = 1
          Header.Text = 'Window and motion'
          Header.Description = 'System preferences, for this app'
          object MotionCardContent: TTMSFNCPanel
            Left = 0
            Top = 0
            Width = 320
            Height = 420
            Align = alClient
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object ReduceTransparencySwitch: TTMSFNCSwitch
              Left = 0
              Top = 4
              Width = 52
              Height = 32
              TabOrder = 0
              OnChange = PreferenceSwitchChange
            end
            object ReduceTransparencyText: TTMSFNCHTMLText
              Left = 60
              Top = 4
              Width = 210
              Height = 32
              TabOrder = 1
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Reduce transparency'
            end
            object ReduceMotionSwitch: TTMSFNCSwitch
              Left = 0
              Top = 44
              Width = 52
              Height = 32
              TabOrder = 2
              OnChange = PreferenceSwitchChange
            end
            object ReduceMotionText: TTMSFNCHTMLText
              Left = 60
              Top = 44
              Width = 210
              Height = 32
              TabOrder = 3
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Reduce motion'
            end
            object MotionNote: TTMSFNCHTMLText
              Left = 0
              Top = 88
              Width = 270
              Height = 64
              TabOrder = 4
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              VerticalTextAlign = gtaLeading
              WordWrapping = True
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Windows can turn both on for every app: glass becomes solid and motion instant.'
            end
          end
        end
        object CompanionCard: TTMSFNCCardPanel
          Left = 672
          Top = 0
          Width = 340
          Height = 420
          Align = alClient
          TabOrder = 2
          Header.Text = 'AI companion'
          Header.Description = 'Ask the grid in words'
          object CompanionCardContent: TTMSFNCPanel
            Left = 0
            Top = 0
            Width = 340
            Height = 420
            Align = alClient
            TabOrder = 0
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object CompanionOnSwitch: TTMSFNCSwitch
              Left = 0
              Top = 4
              Width = 52
              Height = 32
              TabOrder = 0
              State = ssOn
              OnChange = CompanionSwitchChange
            end
            object CompanionOnText: TTMSFNCHTMLText
              Left = 60
              Top = 4
              Width = 210
              Height = 32
              TabOrder = 1
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Ask in words'
            end
            object ProposalSwitch: TTMSFNCSwitch
              Left = 0
              Top = 44
              Width = 52
              Height = 32
              TabOrder = 2
              State = ssOn
              OnChange = CompanionSwitchChange
            end
            object ProposalText: TTMSFNCHTMLText
              Left = 60
              Top = 44
              Width = 210
              Height = 32
              TabOrder = 3
              TabStop = False
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Propose before a change'
            end
            object PrivacyNote: TTMSFNCHTMLText
              Left = 0
              Top = 88
              Width = 270
              Height = 84
              TabOrder = 4
              TabStop = False
              TextRole = gtrSecondary
              HorizontalTextAlign = gtaLeading
              VerticalTextAlign = gtaLeading
              WordWrapping = True
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'A request changes the view only: filter, sort, group and totals. The model sees the column names and a few sample values.'
            end
            object SettingsModelText: TTMSFNCHTMLText
              Left = 0
              Top = 176
              Width = 270
              Height = 84
              TabOrder = 5
              TabStop = False
              HorizontalTextAlign = gtaLeading
              VerticalTextAlign = gtaLeading
              WordWrapping = True
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = ''
            end
            object SettingsAIButton: TTMSFNCButton
              Left = 0
              Top = 268
              Width = 130
              Height = 32
              TabOrder = 6
              Text = 'AI settings...'
              OnClick = AISettingsButtonClick
            end
          end
        end
      end
    end
  end
  object ThemePanel: TTMSFNCCardPanel
    Left = 600
    Top = 60
    Width = 412
    Height = 592
    TabOrder = 4
    Header.Text = 'Theme'
    Header.Description = 'Applies at once, to the whole app'
    object ThemePanelContent: TTMSFNCPanel
      Left = 0
      Top = 0
      Width = 412
      Height = 592
      Align = alClient
      TabOrder = 0
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ThemeCaption: TTMSFNCHTMLText
        Left = 0
        Top = 4
        Width = 348
        Height = 24
        TabOrder = 0
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Theme</b>'
      end
      object FamilySegmented: TTMSFNCSegmentedControl
        Left = 0
        Top = 32
        Width = 348
        Height = 32
        TabOrder = 1
        Items = <
          item
            Text = 'Glass'
            Selected = True
          end
          item
            Text = 'Fluent'
          end
          item
            Text = 'Microsoft 365'
          end
          item
            Text = 'Material 3'
          end>
        OnChange = FamilySegmentedChange
      end
      object ModeSelector: TTMSFNCThemeSelector
        Left = 0
        Top = 72
        Width = 348
        Height = 32
        TabOrder = 2
        Kind = tskModes
        ThemeManager = ThemeManager
      end
      object BackdropCaption: TTMSFNCHTMLText
        Left = 0
        Top = 120
        Width = 348
        Height = 24
        TabOrder = 3
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Window backdrop</b>'
      end
      object BackdropSegmented: TTMSFNCSegmentedControl
        Left = 0
        Top = 148
        Width = 348
        Height = 32
        TabOrder = 4
        Items = <
          item
            Text = 'Auto'
            Selected = True
          end
          item
            Text = 'Mica'
          end
          item
            Text = 'Acrylic'
          end
          item
            Text = 'Glass'
          end
          item
            Text = 'None'
          end>
        OnChange = BackdropSegmentedChange
      end
      object WindowGlassCaption: TTMSFNCHTMLText
        Left = 0
        Top = 196
        Width = 348
        Height = 24
        TabOrder = 5
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Window glass</b>'
      end
      object GlassSegmented: TTMSFNCSegmentedControl
        Left = 0
        Top = 224
        Width = 348
        Height = 32
        TabOrder = 6
        Items = <
          item
            Text = 'Subtle'
          end
          item
            Text = 'Standard'
            Selected = True
          end
          item
            Text = 'Clear'
          end>
        OnChange = GlassSegmentedChange
      end
      object GlassCaption: TTMSFNCHTMLText
        Left = 0
        Top = 268
        Width = 348
        Height = 24
        TabOrder = 7
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Glass material</b> (Glass themes only)'
      end
      object BlurCaption: TTMSFNCHTMLText
        Left = 0
        Top = 296
        Width = 60
        Height = 32
        TabOrder = 8
        TabStop = False
        TextRole = gtrSecondary
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Blur'
      end
      object BlurTrack: TTMSFNCTrackBar
        Left = 64
        Top = 296
        Width = 220
        Height = 32
        TabOrder = 9
        Max = 40.000000000000000000
        OnValueChanged = GlassTrackValueChanged
      end
      object BlurValue: TTMSFNCHTMLText
        Left = 288
        Top = 296
        Width = 60
        Height = 32
        TabOrder = 10
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object TintCaption: TTMSFNCHTMLText
        Left = 0
        Top = 332
        Width = 60
        Height = 32
        TabOrder = 11
        TabStop = False
        TextRole = gtrSecondary
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Tint'
      end
      object TintTrack: TTMSFNCTrackBar
        Left = 64
        Top = 332
        Width = 220
        Height = 32
        TabOrder = 12
        Max = 100.000000000000000000
        OnValueChanged = GlassTrackValueChanged
      end
      object TintValue: TTMSFNCHTMLText
        Left = 288
        Top = 332
        Width = 60
        Height = 32
        TabOrder = 13
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object RimCaption: TTMSFNCHTMLText
        Left = 0
        Top = 368
        Width = 60
        Height = 32
        TabOrder = 14
        TabStop = False
        TextRole = gtrSecondary
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Rim'
      end
      object RimTrack: TTMSFNCTrackBar
        Left = 64
        Top = 368
        Width = 220
        Height = 32
        TabOrder = 15
        Max = 30.000000000000000000
        OnValueChanged = GlassTrackValueChanged
      end
      object RimValue: TTMSFNCHTMLText
        Left = 288
        Top = 368
        Width = 60
        Height = 32
        TabOrder = 16
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object AccentCaption: TTMSFNCHTMLText
        Left = 0
        Top = 412
        Width = 348
        Height = 24
        TabOrder = 17
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Accent</b>'
      end
      object AccentSelector: TTMSFNCAccentSelector
        Left = 0
        Top = 440
        Width = 348
        Height = 40
        TabOrder = 18
        ThemeManager = ThemeManager
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Glass Light'
    FollowSystem = True
    WindowBackdrop = wbdAuto
    Left = 40
    Top = 740
  end
  object ThemePopup: TTMSFNCPopup
    PlacementControl = ThemesButton
    Placement = ppBottom
    OnPopup = ThemePopupPopup
    Left = 140
    Top = 740
  end
  object AIService: TTMSFNCAIService
    Active = True
    Profiles = <
      item
        Name = 'Default'
      end>
    Privacy.DataLevel = aspSchemaAndSamples
    Privacy.RequireUserConsent = False
    Memory.Enabled = True
    OnGetAPIKey = AIServiceGetAPIKey
    Left = 240
    Top = 740
  end
  object AICompanion: TTMSFNCAICompanion
    Target = OrdersGrid
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    Surfaces = [asfCommandBox, asfControlText, asfPromptButton]
    ApplyMode = acamPropose
    OnStatusChanged = AICompanionStatusChanged
    Left = 340
    Top = 740
  end
  object BoardToast: TTMSFNCToast
    Host = Board
    Left = 440
    Top = 740
  end
end
