inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Label Maker'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Label Maker'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A shipping label from radio groups, check groups, pickers, a colour selector and a spinner'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 300
    object SizeCaption: TTMSFNCHTMLText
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
      Text = '<b>Label size</b>'
    end
    object SizeGroup: TTMSFNCRadioGroup
      Align = alTop
      Left = 14
      Top = 36
      Width = 272
      Height = 40
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Title.Text = ''
      Items.Strings = (
        'Small'
        'Medium'
        'Large')
      Columns = 3
      ItemIndex = 1
      OnChange = Changed
    end
    object PrintCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 88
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
      Text = '<b>Print</b>'
    end
    object PrintGroup: TTMSFNCCheckGroup
      Align = alTop
      Left = 14
      Top = 112
      Width = 272
      Height = 64
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Title.Text = ''
      Items.Strings = (
        'Border'
        'Return address'
        'Order number'
        'Phone number')
      Columns = 2
      OnChange = Changed
    end
    object CarrierCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 188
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
      Text = '<b>Carrier and handling</b>'
    end
    object CarrierRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 212
      Width = 272
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object CarrierPicker: TTMSFNCRadioGroupPicker
        Align = alLeft
        Left = 0
        Top = 0
        Width = 128
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Items.Strings = (
          'Post'
          'Express'
          'Courier')
        ItemIndex = 0
        OnChange = Changed
      end
      object HandlingPicker: TTMSFNCCheckGroupPicker
        Align = alClient
        Left = 136
        Top = 0
        Width = 136
        Height = 32
        Items.Strings = (
          'Fragile'
          'Keep dry'
          'This side up'
          'Perishable')
        OnChange = Changed
      end
    end
    object FontCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 256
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
      Text = '<b>Font</b>'
    end
    object FontPicker: TTMSFNCFontNamePicker
      Align = alTop
      Left = 14
      Top = 280
      Width = 272
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      SelectedFontName = 'Segoe UI'
      OnFontNameSelected = FontSelected
    end
    object AccentCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 324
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
      Text = '<b>Accent: the colours of the theme</b>'
    end
    object AccentRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 348
      Width = 272
      Height = 64
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object AccentPicker: TTMSFNCColorPicker
        Align = alRight
        Left = 208
        Top = 16
        Width = 64
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 16
        Mode = csmTheme
        OnColorSelected = ColorSelected
      end
      object AccentSelector: TTMSFNCColorSelector
        Align = alClient
        Left = 0
        Top = 0
        Width = 200
        Height = 64
        Mode = csmTheme
        OnColorSelected = ColorSelected
      end
    end
    object SpinnerCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 424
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
      Text = '<b>Copies and paper</b>'
    end
    object PaperSpinner: TTMSFNCSpinner
      Align = alTop
      Left = 14
      Top = 448
      Width = 272
      Height = 96
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      OnSelectedValueChanged = SpinnerChanged
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object LabelCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object IconCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 16
        Width = 772
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Icon</b>'
      end
      object IconRow: TTMSFNCPanel
        Align = alTop
        Left = 16
        Top = 40
        Width = 772
        Height = 52
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object IconSelector: TTMSFNCBitmapSelector
          Align = alLeft
          Left = 0
          Top = 0
          Width = 312
          Height = 52
          Rows = 1
          Columns = 6
          OnItemSelected = IconSelected
        end
      end
      object LabelCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 100
        Width = 772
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
        Text = '<b>Label</b>'
      end
      object LabelHost: TTMSFNCPanel
        Align = alTop
        Left = 16
        Top = 128
        Width = 772
        Height = 230
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object PaperLabel: TTMSFNCHTMLText
          Left = 0
          Top = 0
          Width = 340
          Height = 230
          WordWrapping = True
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          Font.Height = -13
        end
        object LabelIcon: TTMSFNCImage
          Left = 288
          Top = 12
          Width = 40
          Height = 40
          Stretch = True
        end
      end
      object SummaryText: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 366
        Width = 772
        Height = 60
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
    end
  end
end
