inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Avatar'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Messages and feedback'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Avatar'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A people directory: avatars with initials, presence dots, a group avatar and a profile pane'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object PresenceCaption: TTMSFNCHTMLText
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
      Text = '<b>Presence</b>'
    end
    object StatusRadio0: TTMSFNCRadioButton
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
      GroupName = 'Status'
      Text = 'Online'
      WordWrapping = True
      Tag = 0
      OnChange = StatusChange
    end
    object StatusRadio1: TTMSFNCRadioButton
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
      GroupName = 'Status'
      Text = 'Away'
      WordWrapping = True
      Tag = 1
      OnChange = StatusChange
    end
    object StatusRadio2: TTMSFNCRadioButton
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
      GroupName = 'Status'
      Text = 'Busy'
      WordWrapping = True
      Tag = 2
      OnChange = StatusChange
    end
    object StatusRadio3: TTMSFNCRadioButton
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
      GroupName = 'Status'
      Text = 'Do not disturb'
      WordWrapping = True
      Tag = 3
      OnChange = StatusChange
    end
    object StatusRadio4: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 148
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Status'
      Text = 'Offline'
      WordWrapping = True
      Tag = 4
      OnChange = StatusChange
    end
    object PresenceNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
      Width = 232
      Height = 80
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
      Text = 'Pick a presence for the person selected in the directory: the dot changes on the card, in the profile pane and in the team group.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object TeamBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 64
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 1
      TabStop = False
      Fill.Kind = gfkSolid
      Stroke.Kind = gskNone
      Header.Visible = False
      object CompanyText: TTMSFNCHTMLText
        Align = alLeft
        Left = 16
        Top = 0
        Width = 180
        Height = 64
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -15
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        VerticalTextAlign = gtaCenter
        Text = '<b>Artisan Labs</b>'
      end
      object TeamAvatar: TTMSFNCAvatar
        Left = 204
        Top = 12
        AvatarSize = avzSmall
        MaxVisible = 5
      end
    end
    object ProfilePanel: TTMSFNCPanel
      Align = alRight
      Left = 572
      Top = 65
      Width = 232
      Height = 551
      TabStop = False
      Stroke.Kind = gskSolid
      Header.Visible = False
      object ProfileAvatar: TTMSFNCAvatar
        Left = 80
        Top = 24
        AvatarSize = avzExtraLarge
      end
      object ProfileName: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 136
        Width = 200
        Height = 32
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 136
        Margins.Right = 16
        Margins.Bottom = 2
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        VerticalTextAlign = gtaCenter
        Text = '<b></b>'
      end
      object ProfileTitle: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 172
        Width = 200
        Height = 24
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 2
        Margins.Right = 16
        Margins.Bottom = 2
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object ProfileDept: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 200
        Width = 200
        Height = 24
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 2
        Margins.Right = 16
        Margins.Bottom = 8
        TabStop = False
        TextRole = gtrTertiary
        Font.Height = -13
        HorizontalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object ProfileEmail: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 232
        Width = 200
        Height = 24
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
    end
    object PeopleFlow: TTMSFNCFlowPanel
      Align = alClient
      Left = 0
      Top = 65
      Width = 572
      Height = 551
      HorizontalGap = 16
      VerticalGap = 16
      ContentPadding.Left = 16
      ContentPadding.Top = 16
      ContentPadding.Right = 16
      ContentPadding.Bottom = 16
      object PersonCard0: TTMSFNCCardPanel
        Left = 16
        Top = 16
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 0
        OnClick = CardClick
        object PersonAvatar0: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard1: TTMSFNCCardPanel
        Left = 200
        Top = 16
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 1
        OnClick = CardClick
        object PersonAvatar1: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard2: TTMSFNCCardPanel
        Left = 384
        Top = 16
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 2
        OnClick = CardClick
        object PersonAvatar2: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard3: TTMSFNCCardPanel
        Left = 16
        Top = 172
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 3
        OnClick = CardClick
        object PersonAvatar3: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard4: TTMSFNCCardPanel
        Left = 200
        Top = 172
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 4
        OnClick = CardClick
        object PersonAvatar4: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard5: TTMSFNCCardPanel
        Left = 384
        Top = 172
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 5
        OnClick = CardClick
        object PersonAvatar5: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard6: TTMSFNCCardPanel
        Left = 16
        Top = 328
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 6
        OnClick = CardClick
        object PersonAvatar6: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard7: TTMSFNCCardPanel
        Left = 200
        Top = 328
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 7
        OnClick = CardClick
        object PersonAvatar7: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
      object PersonCard8: TTMSFNCCardPanel
        Left = 384
        Top = 328
        Width = 168
        Height = 140
        Header.Height = 52
        Header.ShowDivider = True
        Appearance.AccentPosition = capLeft
        AllowClick = True
        Tag = 8
        OnClick = CardClick
        object PersonAvatar8: TTMSFNCAvatar
          Left = 56
          Top = 68
          AvatarSize = avzLarge
        end
      end
    end
  end
end
