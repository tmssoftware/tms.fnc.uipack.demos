object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC UI Pack - Surface Materials'
  ClientHeight = 888
  ClientWidth = 1180
  Font.Charset = DEFAULT_CHARSET
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object DemoHeader: TTMSFNCPanel
    Left = 0
    Top = 0
    Width = 1180
    Height = 72
    Align = alTop
    TabOrder = 0
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    Header.Visible = False
    object DemoThemeSelector: TTMSFNCThemeSelector
      AlignWithMargins = True
      Left = 916
      Top = 18
      Width = 240
      Height = 36
      Margins.Left = 0
      Margins.Top = 18
      Margins.Right = 24
      Margins.Bottom = 18
      Align = alRight
      TabOrder = 0
      ThemeManager = ThemeManager
      Themes.Strings = (
        'Glass Light=Glass Light'
        'Glass Dark=Glass Dark'
        'Fluent Light=Fluent Light'
        'Fluent Dark=Fluent Dark'
        'Material 3 Expressive Light=Material 3 Expressive Light'
        'Material 3 Expressive Dark=Material 3 Expressive Dark')
    end
    object DemoTitle: TTMSFNCHTMLText
      Left = 24
      Top = 12
      Width = 876
      Height = 30
      Anchors = [akLeft, akTop, akRight]
      Font.Height = -20
      Font.Name = 'Segoe UI Semibold'
      TabOrder = 1
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Surface Materials'
    end
    object DemoDescription: TTMSFNCHTMLText
      Left = 24
      Top = 42
      Width = 876
      Height = 20
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 2
      TextRole = gtrSecondary
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Glass, frosted cards and window backdrops over real content, live, with what each surface draws and why.'
    end
  end
  object DemoContent: TTMSFNCPanel
    AlignWithMargins = True
    Left = 16
    Top = 72
    Width = 1148
    Height = 800
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 16
    Align = alClient
    TabOrder = 1
    Fill.Kind = gfkNone
    Stroke.Kind = gskNone
    Header.Visible = False
    object DemoParts: TTMSFNCPanel
      AlignWithMargins = True
      Left = 0
      Top = 0
      Width = 1148
      Height = 56
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
      Align = alTop
      TabOrder = 0
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ApplyCaption: TTMSFNCHTMLText
        Left = 0
        Top = 0
        Width = 156
        Height = 24
        Font.Height = -13
        Font.Style = [fsBold]
        TabOrder = 0
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Apply'
      end
      object ApplyCombo: TTMSFNCComboBox
        Left = 0
        Top = 24
        Width = 156
        Height = 32
        TabOrder = 1
        Style = csDropDownList
        OnItemSelected = ApplyComboItemSelected
      end
      object CornersCaption: TTMSFNCHTMLText
        Left = 168
        Top = 0
        Width = 112
        Height = 24
        Font.Height = -13
        Font.Style = [fsBold]
        TabOrder = 2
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
        Top = 0
        Width = 112
        Height = 24
        Font.Height = -13
        Font.Style = [fsBold]
        TabOrder = 4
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
        Top = 0
        Width = 112
        Height = 24
        Font.Height = -13
        Font.Style = [fsBold]
        TabOrder = 6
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
        AlignWithMargins = True
        Left = 552
        Top = 24
        Width = 596
        Height = 32
        Margins.Left = 552
        Margins.Top = 24
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        TabOrder = 8
        ShowClearButton = True
        TextHint = 'Find a photo'
        OnChange = PhotoSearchChange
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Glass Light'
    Left = 24
    Top = 24
  end
end
