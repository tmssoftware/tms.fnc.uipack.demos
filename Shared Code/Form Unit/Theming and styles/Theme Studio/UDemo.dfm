inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Theme Studio'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Theming and styles'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Theme Studio'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Theme, accent, density and title bar; one control its own way; edit and save a theme'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ThemeCaption: TTMSFNCHTMLText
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
      Text = '<b>Theme</b>'
    end
    object ThemeList: TTMSFNCThemeSelector
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ThemeManager = ThemeManager
      AllThemes = True
      OnAfterApplyTheme = ThemeApplied
    end
    object FollowCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 72
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Light or dark as the system is'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AccentCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 114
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
      Text = '<b>Accent</b>'
    end
    object AccentPicker: TTMSFNCAccentSelector
      Align = alTop
      Left = 14
      Top = 138
      Width = 232
      Height = 36
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ThemeManager = ThemeManager
      ShowSystemAccentItem = True
      OnAfterApplyAccent = AccentApplied
    end
    object DensityCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 188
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
      Text = '<b>Density and title bar</b>'
    end
    object DensitySegmented: TTMSFNCSegmentedControl
      Align = alTop
      Left = 14
      Top = 212
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Text = 'Compact'
        end
        item
          Text = 'Normal'
          Selected = True
        end
        item
          Text = 'Roomy'
        end>
      StretchItems = True
      OnChange = SettingChange
    end
    object TitleBarSegmented: TTMSFNCSegmentedControl
      Align = alTop
      Left = 14
      Top = 250
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Text = 'System bar'
          Selected = True
        end
        item
          Text = 'Theme bar'
        end>
      StretchItems = True
      OnChange = SettingChange
    end
    object FocusCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 286
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Focus ring of the theme'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 326
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object EditButton: TTMSFNCButton
        Align = alLeft
        Left = 0
        Top = 0
        Width = 124
        Height = 32
        Text = 'Edit the theme...'
        Default = True
        OnClick = EditClick
      end
      object SaveButton: TTMSFNCButton
        Align = alClient
        Left = 132
        Top = 0
        Width = 100
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Save...'
        OnClick = SaveClick
      end
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object AppColumn: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 300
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
      object AppCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 300
        Height = 20
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Your application</b>'
      end
      object CustomerCard: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 24
        Width = 300
        Height = 592
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        object CustomerCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 12
          Width = 268
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 12
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>New customer</b>'
        end
        object NameEdit: TTMSFNCEdit
          Align = alTop
          Left = 16
          Top = 40
          Width = 268
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 4
          Text = 'Larkhaven Traders'
        end
        object MailEdit: TTMSFNCEdit
          Align = alTop
          Left = 16
          Top = 80
          Width = 268
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 4
          TextHint = 'E-mail address'
        end
        object KindCombo: TTMSFNCComboBox
          Align = alTop
          Left = 16
          Top = 120
          Width = 268
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 4
          Items.Strings = (
            'Retail'
            'Wholesale'
            'Government')
          ItemIndex = 1
        end
        object NewsletterCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 16
          Top = 160
          Width = 268
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Checked = True
          Text = 'Send the newsletter'
          WordWrapping = True
        end
        object InvoiceRadio: TTMSFNCRadioButton
          Align = alTop
          Left = 16
          Top = 188
          Width = 268
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          Checked = True
          GroupName = 'Pay'
          Text = 'Pay by invoice'
          WordWrapping = True
        end
        object CardRadio: TTMSFNCRadioButton
          Align = alTop
          Left = 16
          Top = 216
          Width = 268
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          GroupName = 'Pay'
          Text = 'Pay by card'
          WordWrapping = True
        end
        object ActiveRow: TTMSFNCPanel
          Align = alTop
          Left = 16
          Top = 248
          Width = 268
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 4
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ActiveSwitch: TTMSFNCSwitch
            Align = alLeft
            Left = 0
            Top = 4
            Width = 56
            Height = 24
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 8
            Margins.Bottom = 4
            State = ssOn
          end
          object ActiveText: TTMSFNCHTMLText
            Align = alClient
            Left = 64
            Top = 6
            Width = 204
            Height = 26
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 6
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Active account'
          end
        end
        object ScoreProgress: TTMSFNCProgressBar
          Align = alTop
          Left = 16
          Top = 292
          Width = 268
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 4
          Value = 65
        end
        object LimitTrackBar: TTMSFNCTrackBar
          Align = alTop
          Left = 16
          Top = 320
          Width = 268
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 4
          Value = 40
        end
        object SaveRow: TTMSFNCPanel
          Align = alBottom
          Left = 16
          Top = 544
          Width = 268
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
          object SaveCustomerButton: TTMSFNCButton
            Align = alRight
            Left = 178
            Top = 0
            Width = 90
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Text = 'Save'
            Default = True
          end
          object CancelCustomerButton: TTMSFNCButton
            Align = alRight
            Left = 80
            Top = 0
            Width = 90
            Height = 32
            AlignWithMargins = True
            Margins.Left = 8
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            Text = 'Cancel'
          end
        end
      end
    end
    object OwnColumn: TTMSFNCPanel
      Align = alLeft
      Left = 316
      Top = 0
      Width = 240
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
      object OwnCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 240
        Height = 20
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>One control, its own way</b>'
      end
      object ThemedCard: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 24
        Width = 240
        Height = 92
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Header.Visible = False
        object ThemedCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 8
          Width = 208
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
          Text = '<b>Follows the theme</b>'
        end
        object ThemedButton: TTMSFNCButton
          Align = alTop
          Left = 16
          Top = 36
          Width = 208
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'A themed button'
        end
      end
      object ClassicCard: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 128
        Width = 240
        Height = 92
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Header.Visible = False
        object ClassicCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 8
          Width = 208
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
          Text = '<b>Keeps the classic look</b>'
        end
        object ClassicButton: TTMSFNCButton
          Align = alTop
          Left = 16
          Top = 36
          Width = 208
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'A classic button'
        end
      end
      object DarkCard: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 232
        Width = 240
        Height = 132
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Header.Visible = False
        ThemeName = 'Fluent Dark'
        object DarkCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 8
          Width = 208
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
          Text = '<b>Always Fluent Dark</b>'
        end
        object DarkEdit: TTMSFNCEdit
          Align = alTop
          Left = 16
          Top = 36
          Width = 208
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 4
          Text = 'ThemeName on the card'
        end
        object DarkButton: TTMSFNCButton
          Align = alTop
          Left = 16
          Top = 76
          Width = 208
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Inside the card'
        end
      end
      object OwnColoursCard: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 376
        Width = 240
        Height = 92
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Header.Visible = False
        object OwnColoursCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 8
          Width = 208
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
          Text = '<b>Out of theming</b>'
        end
        object OwnColoursText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 36
          Width = 208
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 4
          TabStop = False
          ThemingEnabled = False
          Font.Height = -13
          Font.Color = 3355443
          HorizontalTextAlign = gtaCenter
          Trimming = gttCharacter
          Fill.Color = 6739711
          Stroke.Kind = gskNone
          Text = 'My own colours'
        end
      end
    end
    object PlatformColumn: TTMSFNCPanel
      Align = alClient
      Left = 572
      Top = 0
      Width = 232
      Height = 616
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object PlatformCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 232
        Height = 20
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Standard controls</b>'
      end
      object PlatformCard: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 24
        Width = 232
        Height = 592
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        object PlatformNote: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 12
          Width = 200
          Height = 76
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 12
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          WordWrapping = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'TEdit, TButton, TCheckBox and TListBox of the framework, no FNC controls, follow the theme through the platform style.'
        end
      end
    end
  end
end
