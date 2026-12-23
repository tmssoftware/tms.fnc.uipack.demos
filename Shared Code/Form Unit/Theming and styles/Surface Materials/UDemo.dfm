inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Surface Materials'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Theming and styles'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Surface Materials'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Glass, frosted cards and window backdrops of the themes, live over a journal that scrolls and a chart that moves'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 300
    inherited LastActionPanel: TTMSFNCPanel
      Visible = False
    end
    object BackdropCaption: TTMSFNCHTMLText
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
      Text = '<b>Window backdrop</b>'
    end
    object BackdropNoneRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Backdrop'
      Text = 'None'
      WordWrapping = True
      OnChange = BackdropClick
    end
    object BackdropAutoRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 64
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Backdrop'
      Text = 'Auto: the backdrop of the theme'
      WordWrapping = True
      Tag = 1
      OnChange = BackdropClick
    end
    object BackdropMicaRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 92
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Backdrop'
      Text = 'Mica'
      WordWrapping = True
      Tag = 2
      OnChange = BackdropClick
    end
    object BackdropMicaAltRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 120
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Backdrop'
      Text = 'Mica Alt'
      WordWrapping = True
      Tag = 3
      OnChange = BackdropClick
    end
    object BackdropAcrylicRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 148
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Backdrop'
      Text = 'Acrylic'
      WordWrapping = True
      Tag = 4
      OnChange = BackdropClick
    end
    object BackdropGlassRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 176
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Backdrop'
      Text = 'Glass'
      WordWrapping = True
      Tag = 5
      OnChange = BackdropClick
    end
    object GlassCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 218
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
      Text = '<b>Window glass</b>'
    end
    object GlassRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 242
      Width = 286
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object GlassSubtleRadio: TTMSFNCRadioButton
        Align = alLeft
        Left = 0
        Top = 0
        Width = 84
        Height = 32
        GroupName = 'Glass'
        Text = 'Subtle'
        OnChange = GlassClick
      end
      object GlassStandardRadio: TTMSFNCRadioButton
        Align = alLeft
        Left = 84
        Top = 0
        Width = 100
        Height = 32
        Tag = 1
        Checked = True
        GroupName = 'Glass'
        Text = 'Standard'
        OnChange = GlassClick
      end
      object GlassClearRadio: TTMSFNCRadioButton
        Align = alLeft
        Left = 184
        Top = 0
        Width = 84
        Height = 32
        Tag = 2
        GroupName = 'Glass'
        Text = 'Clear'
        OnChange = GlassClick
      end
    end
    object PreferencesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 288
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
      Text = '<b>System preferences</b>'
    end
    object PreferencesNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 312
      Width = 272
      Height = 20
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
      Text = 'As if the system had them on.'
    end
    object TransparencyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 332
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reduce transparency'
      WordWrapping = True
      Tag = 1
      OnChange = PreferenceClick
    end
    object ContrastCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 360
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Increase contrast'
      WordWrapping = True
      Tag = 2
      OnChange = PreferenceClick
    end
    object MotionCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 388
      Width = 272
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reduce motion'
      WordWrapping = True
      OnChange = PreferenceClick
    end
    object ShowsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 430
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
      Text = '<b>What shows</b>'
    end
    object WindowStatus: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 454
      Width = 272
      Height = 40
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      AutoSize = True
      AutoWidth = False
      AutoHeight = True
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = ''
    end
    object SurfaceStatus: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 498
      Width = 272
      Height = 116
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
      Text = ''
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DemoParts: TTMSFNCPanel
      Align = alTop
      Width = 764
      Height = 56
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      TabOrder = 0
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ApplyCaption: TTMSFNCHTMLText
        Width = 156
        Height = 24
        TabOrder = 0
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Apply'
      end
      object ApplyCombo: TTMSFNCComboBox
        Top = 24
        Width = 156
        Height = 32
        TabOrder = 1
        Style = csDropDownList
        OnItemSelected = ApplyComboItemSelected
      end
      object CornersCaption: TTMSFNCHTMLText
        Left = 168
        Width = 112
        Height = 24
        TabOrder = 2
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Corners'
      end
      object CornersCombo: TTMSFNCComboBox
        Left = 168
        Top = 24
        Width = 112
        Height = 32
        TabOrder = 3
        Items.Strings = (
          'Theme'
          'Square'
          'Small'
          'Large')
        ItemIndex = 0
        Style = csDropDownList
        OnItemSelected = CornersComboItemSelected
      end
      object ShadowsCaption: TTMSFNCHTMLText
        Left = 292
        Width = 112
        Height = 24
        TabOrder = 4
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Shadows'
      end
      object ShadowsCombo: TTMSFNCComboBox
        Left = 292
        Top = 24
        Width = 112
        Height = 32
        TabOrder = 5
        Items.Strings = (
          'Theme'
          'None'
          'Subtle'
          'Strong')
        ItemIndex = 0
        Style = csDropDownList
        OnItemSelected = ShadowsComboItemSelected
      end
      object EdgesCaption: TTMSFNCHTMLText
        Left = 416
        Width = 112
        Height = 24
        TabOrder = 6
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Edges'
      end
      object EdgesCombo: TTMSFNCComboBox
        Left = 416
        Top = 24
        Width = 112
        Height = 32
        TabOrder = 7
        Items.Strings = (
          'Theme'
          'None'
          'Soft')
        ItemIndex = 0
        Style = csDropDownList
        OnItemSelected = EdgesComboItemSelected
      end
      object PhotoSearch: TTMSFNCEdit
        Align = alClient
        Left = 552
        Top = 24
        Width = 212
        Height = 32
        AlignWithMargins = True
        Margins.Left = 552
        Margins.Top = 24
        Margins.Right = 0
        Margins.Bottom = 0
        TabOrder = 8
        ShowClearButton = True
        TextHint = 'Find a photo'
        OnChange = PhotoSearchChange
      end
    end
  end
  inherited ThemeManager: TTMSFNCThemeManager
    Theme = 'Glass Light'
  end
end
