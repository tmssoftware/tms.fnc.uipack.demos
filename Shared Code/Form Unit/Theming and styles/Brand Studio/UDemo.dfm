inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Brand Studio'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Theming and styles'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Brand Studio'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Light and Dark themes from brand material; CSS design tokens in, a theme file out'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object BrandCaption: TTMSFNCHTMLText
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
      Text = '<b>Theme from brand</b>'
    end
    object SampleList: TTMSFNCListBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 200
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Header.Visible = False
      Look = lkModern
      ItemsAppearance.HeightMode = lihmFixed
      ItemsAppearance.FixedHeight = 28
      OnItemSelected = SampleSelected
    end
    object TitleCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 240
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Title bar in the accent colour'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MakeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 282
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
      Text = '<b>Make it yours</b>'
    end
    object TokensButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 306
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Import CSS design tokens'
      Default = True
      OnClick = TokensClick
    end
    object OpenButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 346
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open a theme file...'
      OnClick = OpenClick
    end
    object SaveButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 386
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save the themes as...'
      OnClick = SaveClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object BoardColumn: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 330
      Height = 616
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object LogoCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 330
        Height = 20
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Logo</b>'
      end
      object BrandLogo: TTMSFNCThemeLogo
        Align = alTop
        Left = 0
        Top = 24
        Width = 330
        Height = 56
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        HorizontalAlign = gtaLeading
      end
      object ColoursCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 96
        Width = 330
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Colours</b>'
      end
      object AccentSwatch: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 120
        Width = 330
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        ThemingEnabled = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkSolid
        Stroke.Kind = gskSolid
        Text = 'Accent'
      end
      object InfoSwatch: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 154
        Width = 330
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        ThemingEnabled = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkSolid
        Stroke.Kind = gskSolid
        Text = 'Info'
      end
      object SuccessSwatch: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 188
        Width = 330
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        ThemingEnabled = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkSolid
        Stroke.Kind = gskSolid
        Text = 'Success'
      end
      object WarningSwatch: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 222
        Width = 330
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        ThemingEnabled = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkSolid
        Stroke.Kind = gskSolid
        Text = 'Warning'
      end
      object ErrorSwatch: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 256
        Width = 330
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        ThemingEnabled = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaCenter
        Trimming = gttCharacter
        Fill.Kind = gfkSolid
        Stroke.Kind = gskSolid
        Text = 'Error'
      end
      object ThemeInfo: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 298
        Width = 330
        Height = 150
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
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
    object AppCard: TTMSFNCPanel
      Align = alClient
      Left = 346
      Top = 0
      Width = 458
      Height = 616
      TabStop = False
      Header.Visible = False
      object AppBar: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 0
        Width = 458
        Height = 52
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Header.Visible = False
        object AppLogo: TTMSFNCThemeLogo
          Align = alLeft
          Left = 12
          Top = 8
          Width = 240
          Height = 36
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 8
          Margins.Right = 12
          Margins.Bottom = 8
          HorizontalAlign = gtaLeading
        end
        object AppTitle: TTMSFNCHTMLText
          Align = alClient
          Left = 280
          Top = 8
          Width = 178
          Height = 36
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 0
          Margins.Bottom = 8
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          VerticalTextAlign = gtaCenter
          Text = '<b>Table booking</b>'
        end
      end
      object BookCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 68
        Width = 426
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Book a table</b>'
      end
      object DateEdit: TTMSFNCEdit
        Align = alTop
        Left = 16
        Top = 96
        Width = 426
        Height = 32
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 4
        Text = 'Friday, 8 pm'
      end
      object GuestEdit: TTMSFNCEdit
        Align = alTop
        Left = 16
        Top = 136
        Width = 426
        Height = 32
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 4
        TextHint = 'Your name'
      end
      object WindowCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 16
        Top = 176
        Width = 426
        Height = 28
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Checked = True
        Text = 'Window seat'
        WordWrapping = True
      end
      object RemindCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 16
        Top = 204
        Width = 426
        Height = 28
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Text = 'Remind me the day before'
        WordWrapping = True
      end
      object TablesText: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 240
        Width = 426
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Tables left tonight'
      end
      object TablesProgress: TTMSFNCProgressBar
        Align = alTop
        Left = 16
        Top = 264
        Width = 426
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 4
        Value = 30
      end
      object BookRow: TTMSFNCPanel
        Align = alBottom
        Left = 16
        Top = 568
        Width = 426
        Height = 32
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 16
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object BookButton: TTMSFNCButton
          Align = alRight
          Left = 326
          Top = 0
          Width = 100
          Height = 32
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Text = 'Book'
          Default = True
        end
        object LaterButton: TTMSFNCButton
          Align = alRight
          Left = 218
          Top = 0
          Width = 100
          Height = 32
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Text = 'Later'
        end
      end
    end
  end
end
