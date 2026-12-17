inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Theme Pickers'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Theming and styles'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Theme Pickers'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Theme, accent, palette and density pickers and the theme logo, on one theme manager'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 300
    object ThemeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 12
      Width = 272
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
    object AllThemesSelector: TTMSFNCThemeSelector
      Align = alTop
      Left = 14
      Top = 36
      Width = 272
      Height = 36
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ThemeManager = ThemeManager
      AllThemes = True
      ShowFollowSystem = True
      OnAfterApplyTheme = ThemeApplied
    end
    object ThemeNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 76
      Width = 272
      Height = 60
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
      Text = 'The header switch offers the theme family and Light / Dark / Auto; this selector lists every registered theme.'
    end
    object AccentCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 150
      Width = 272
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
    object AccentSelector: TTMSFNCAccentSelector
      Align = alTop
      Left = 14
      Top = 174
      Width = 272
      Height = 40
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ThemeManager = ThemeManager
      OnAfterApplyAccent = AccentApplied
    end
    object PaletteCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 228
      Width = 272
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
      Text = '<b>Accent palette</b>'
    end
    object PaletteSelector: TTMSFNCSwatchSelector
      Align = alTop
      Left = 14
      Top = 252
      Width = 272
      Height = 96
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Color = 12413967
          Text = 'Ocean'
        end
        item
          Color = 958739
          Text = 'Leaf'
        end
        item
          Color = 1069258
          Text = 'Clay'
        end
        item
          Color = 12084359
          Text = 'Plum'
        end
        item
          Color = 8880899
          Text = 'Teal'
        end>
      Shape = sssRounded
      TextPosition = sstpBottom
      Wrap = True
      OnChange = PaletteChange
    end
    object DensityCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 362
      Width = 272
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
      Text = '<b>Density</b>'
    end
    object DensitySegmented: TTMSFNCSegmentedControl
      Align = alTop
      Left = 14
      Top = 386
      Width = 272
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
      OnChange = DensityChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object LogoCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 0
      Top = 0
      Width = 764
      Height = 20
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>The logo of the theme in effect</b>'
    end
    object ThemeLogo: TTMSFNCThemeLogo
      Align = alTop
      Left = 0
      Top = 24
      Width = 764
      Height = 64
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 4
    end
    object LogoNote: TTMSFNCHTMLText
      Align = alTop
      Left = 0
      Top = 92
      Width = 764
      Height = 36
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The built-in themes have no logo: pick Brightvale Light or Dark in the Theme list to see one (the dark logo in dark mode).'
    end
    object PreviewCard: TTMSFNCCardPanel
      Align = alTop
      Left = 0
      Top = 144
      Width = 764
      Height = 300
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Header.Text = 'Preview'
      Header.Description = 'Every control follows the pickers on the left'
      Header.Height = 56
      object PreviewStack: TTMSFNCStackPanel
        Align = alClient
        Left = 16
        Top = 60
        Width = 732
        Height = 224
        Alignment = lpaStart
        object SampleEdit: TTMSFNCEdit
          Left = 0
          Top = 0
          Width = 320
          Height = 32
          Text = 'An edit with the accent as its focus colour'
        end
        object PrimaryButton: TTMSFNCButton
          Left = 0
          Top = 40
          Width = 320
          Height = 32
          Text = 'A primary button in the accent colour'
          Default = True
        end
        object StandardButton: TTMSFNCButton
          Left = 0
          Top = 80
          Width = 320
          Height = 32
          Text = 'A standard button'
        end
        object SampleCheck: TTMSFNCCheckBox
          Left = 0
          Top = 120
          Width = 320
          Height = 28
          Checked = True
          Text = 'A checked check box'
        end
        object SampleSwitch: TTMSFNCSwitch
          Left = 0
          Top = 156
          Width = 48
          Height = 24
          State = ssOn
        end
        object SampleProgress: TTMSFNCProgressBar
          Left = 0
          Top = 188
          Width = 320
          Height = 20
          Value = 66
        end
      end
    end
  end
end
