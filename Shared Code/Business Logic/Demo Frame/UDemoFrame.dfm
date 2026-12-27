object DemoFrameForm: TDemoFrameForm
  Left = 0
  Top = 0
  Caption = 'TMS FNC UI Pack'
  ClientHeight = 720
  ClientWidth = 1100
  Position = poScreenCenter
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  PixelsPerInch = 96
  TextHeight = 13
  object DemoHeader: TTMSFNCPanel
    Align = alTop
    Width = 1100
    Height = 92
    TabOrder = 0
    Header.Visible = False
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    object ThemeModeSelector: TTMSFNCThemeSelector
      Align = alRight
      Left = 748
      Top = 30
      Width = 196
      Height = 32
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 30
      Margins.Right = 0
      Margins.Bottom = 30
      TabOrder = 2
      Kind = tskModes
      ThemeManager = ThemeManager
    end
    object ThemeFamilyButton: TTMSFNCButton
      Align = alRight
      Left = 952
      Top = 30
      Width = 132
      Height = 32
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 30
      Margins.Right = 16
      Margins.Bottom = 30
      TabOrder = 1
      Text = 'Fluent'
      Hint = 'Theme family'
      ShowHint = True
      OnClick = ThemeFamilyButtonClick
    end
    object AboutButton: TTMSFNCButton
      Align = alRight
      Left = 604
      Top = 30
      Width = 136
      Height = 32
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 30
      Margins.Right = 0
      Margins.Bottom = 30
      TabOrder = 0
      Text = 'About this demo'
      OnClick = AboutButtonClick
    end
    object DemoTexts: TTMSFNCPanel
      Align = alClient
      Left = 24
      Top = 0
      Width = 564
      Height = 92
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      TabOrder = 3
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object DemoCrumb: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 12
        Width = 564
        Height = 18
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        TabOrder = 0
        TabStop = False
        TextRole = gtrSecondary
        AutoOpenURL = False
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'UI Pack'
        OnAnchorClick = LinkClick
      end
      object DemoTitle: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 32
        Width = 564
        Height = 27
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 2
        Margins.Right = 0
        Margins.Bottom = 0
        TabOrder = 1
        TabStop = False
        Font.Height = -20
        Font.Name = 'Segoe UI Semibold'
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Demo'
      end
      object DemoDescription: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 62
        Width = 564
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        TabOrder = 2
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'What the demo shows, in one line'
      end
    end
  end
  object SettingsPanel: TTMSFNCPanel
    Align = alLeft
    Left = 12
    Top = 92
    Width = 260
    Height = 616
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 12
    TabOrder = 1
    Header.Visible = False
    object LastActionPanel: TTMSFNCPanel
      Align = alBottom
      Left = 14
      Top = 542
      Width = 232
      Height = 64
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 10
      TabOrder = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object LastActionLine: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 0
        Width = 232
        Height = 1
        TabOrder = 0
        TabStop = False
        Header.Visible = False
      end
      object LastActionCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 232
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 7
        Margins.Right = 0
        Margins.Bottom = 0
        TabOrder = 1
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Last action</b>'
      end
      object LastActionText: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 28
        Width = 232
        Height = 36
        TabOrder = 2
        TabStop = False
        TextRole = gtrSecondary
        AutoSize = True
        AutoWidth = False
        AutoHeight = True
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Nothing yet'
      end
    end
  end
  object DemoContent: TTMSFNCPanel
    Align = alClient
    Left = 284
    Top = 92
    Width = 804
    Height = 616
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    TabOrder = 2
    Header.Visible = False
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    object CodeCard: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 488
      Width = 804
      Height = 128
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      Header.Visible = False
      TabOrder = 0
      TabStop = False
      Visible = False
      object CodeCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 12
        Top = 8
        Width = 780
        Height = 20
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        TabOrder = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>The code</b>'
      end
      object CodeBox: TTMSFNCPanel
        Align = alClient
        Left = 12
        Top = 32
        Width = 780
        Height = 84
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 12
        Header.Visible = False
        TabOrder = 1
        TabStop = False
        object CodeText: TTMSFNCHTMLText
          Align = alClient
          Left = 12
          Top = 6
          Width = 756
          Height = 70
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 6
          Margins.Right = 12
          Margins.Bottom = 6
          TabOrder = 0
          TabStop = False
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaCenter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = ''
        end
      end
    end
  end
  object AboutPane: TTMSFNCPanel
    Anchors = [akTop, akRight, akBottom]
    Left = 748
    Top = 92
    Width = 340
    Height = 616
    Visible = False
    TabOrder = 3
    Header.Visible = False
    object AboutHeader: TTMSFNCPanel
      Align = alTop
      Left = 16
      Top = 8
      Width = 316
      Height = 44
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 8
      Margins.Bottom = 0
      TabOrder = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object AboutCloseButton: TTMSFNCButton
        Align = alRight
        Left = 244
        Top = 6
        Width = 72
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 6
        TabOrder = 0
        Text = 'Close'
        OnClick = AboutCloseButtonClick
      end
      object AboutTitle: TTMSFNCHTMLText
        Align = alClient
        Left = 0
        Top = 0
        Width = 244
        Height = 44
        TabOrder = 1
        TabStop = False
        Font.Height = -16
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>About this demo</b>'
      end
    end
    object AboutScroll: TTMSFNCScrollBox
      Align = alClient
      Left = 16
      Top = 56
      Width = 308
      Height = 544
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 8
      Margins.Bottom = 16
      TabOrder = 1
      TabStop = False
      Appearance.Fill.Kind = gfkNone
      Appearance.Stroke.Kind = gskNone
      object AboutText: TTMSFNCHTMLText
        Left = 0
        Top = 0
        Width = 284
        Height = 544
        TabOrder = 0
        TabStop = False
        AutoOpenURL = False
        AutoSize = True
        AutoWidth = False
        AutoHeight = True
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
        OnAnchorClick = LinkClick
      end
    end
  end
  object ThemePanel: TTMSFNCCardPanel
    Left = 676
    Top = 528
    Width = 412
    Height = 148
    TabOrder = 4
    Header.Text = 'Theme'
    Header.Description = 'Applies at once, to the whole demo'
    object ThemePanelContent: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 412
      Height = 148
      TabOrder = 0
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ThemeFamilySegmented: TTMSFNCSegmentedControl
        Left = 0
        Top = 8
        Width = 348
        Height = 32
        TabOrder = 0
        Items = <
          item
            Text = 'Glass'
          end
          item
            Text = 'Fluent'
            Selected = True
          end
          item
            Text = 'Microsoft 365'
          end
          item
            Text = 'Material 3'
          end>
        OnChange = ThemeFamilySegmentedChange
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    FollowSystem = True
    Left = 24
    Top = 648
  end
  object ThemePopup: TTMSFNCPopup
    PlacementControl = ThemeFamilyButton
    Placement = ppBottom
    ContentControl = ThemePanel
    OnPopup = ThemePopupPopup
    Left = 104
    Top = 648
  end
end
