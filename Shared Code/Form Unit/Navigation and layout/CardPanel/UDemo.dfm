inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - CardPanel'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'CardPanel'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Cards with a header, a body and a footer, an accent bar, elevation and clickable cards'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object AccentCaption: TTMSFNCHTMLText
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
      Text = '<b>Accent</b>'
    end
    object NoAccentRadio: TTMSFNCRadioButton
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
      GroupName = 'Accent'
      Text = 'No accent bar'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LeftAccentRadio: TTMSFNCRadioButton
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
      GroupName = 'Accent'
      Text = 'Accent bar on the left'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TopAccentRadio: TTMSFNCRadioButton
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
      GroupName = 'Accent'
      Text = 'Accent bar at the top'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ElevationCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 134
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
      Text = '<b>Elevation</b>'
    end
    object FlatRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Elevation'
      Text = 'Flat with a border'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RaisedRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Elevation'
      Text = 'Raised, higher on hover'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PartsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 228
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
      Text = '<b>Parts</b>'
    end
    object DividerCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 252
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Divider under the header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FooterCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Footer'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClickableCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 308
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Clickable (hand cursor, hover)'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object CardsRow: TTMSFNCStackPanel
      Align = alTop
      Left = 0
      Top = 8
      Width = 804
      Height = 250
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Orientation = spnoHorizontal
      Gap = 16
      Alignment = lpaStart
      object StorageCard: TTMSFNCCardPanel
        Left = 0
        Top = 0
        Width = 250
        Height = 230
        Appearance.Elevation = 0
        Appearance.HoverElevation = 0
        Header.Text = 'Storage'
        Header.Description = 'Last synced 5 minutes ago'
        Header.ShowDivider = True
        Footer.Visible = True
        Footer.Text = '12.4 GB of 15 GB used'
        AllowClick = True
        OnPartClick = CardPartClick
        object StorageStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 68
          Width = 218
          Height = 106
          Gap = 2
          object PhotosCheck: TTMSFNCCheckBox
            Left = 0
            Top = 0
            Width = 218
            Height = 28
            Checked = True
            Text = 'Photos'
            WordWrapping = True
          end
          object DocumentsCheck: TTMSFNCCheckBox
            Left = 0
            Top = 30
            Width = 218
            Height = 28
            Checked = True
            Text = 'Documents'
            WordWrapping = True
          end
          object MusicCheck: TTMSFNCCheckBox
            Left = 0
            Top = 60
            Width = 218
            Height = 28
            Text = 'Music'
            WordWrapping = True
          end
        end
      end
      object BuildCard: TTMSFNCCardPanel
        Left = 266
        Top = 0
        Width = 250
        Height = 230
        Appearance.Elevation = 0
        Appearance.HoverElevation = 0
        Header.Text = 'Build 1284'
        Header.Description = 'main branch'
        Header.ShowDivider = True
        Footer.Visible = True
        Footer.Text = 'Started 10:42'
        AllowClick = True
        OnPartClick = CardPartClick
        object BuildStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 68
          Width = 218
          Height = 106
          object BuildText: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 218
            Height = 40
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '312 of 340 tests passed, 2 skipped'
          end
          object BuildProgress: TTMSFNCProgressBar
            Left = 0
            Top = 48
            Width = 218
            Height = 20
            Value = 92
          end
        end
      end
      object ReportCard: TTMSFNCCardPanel
        Left = 532
        Top = 0
        Width = 250
        Height = 230
        Appearance.Elevation = 0
        Appearance.HoverElevation = 0
        Header.Text = 'Quarterly report'
        Header.Description = 'PDF, 2.4 MB'
        Header.ShowDivider = True
        Footer.Visible = True
        Footer.Text = 'Click to open'
        Footer.TextAlign = gtaTrailing
        AllowClick = True
        OnPartClick = CardPartClick
        object ReportText: TTMSFNCHTMLText
          Align = alClient
          Left = 16
          Top = 68
          Width = 218
          Height = 106
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          WordWrapping = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Revenue, costs and headcount per region with the comparison to last year.'
        end
      end
    end
    object CardsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 4
      Top = 266
      Width = 796
      Height = 40
      AlignWithMargins = True
      Margins.Left = 4
      Margins.Top = 8
      Margins.Right = 4
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The cards keep their size; the row is a stack panel with a gap of 16. The header description and the footer use the secondary text colour of the theme.'
    end
  end
end
