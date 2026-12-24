inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Timeline Database Adapter'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Planning and time'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Timeline Database Adapter'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Periods and events of history from a dataset, as fixed sections and indicators on a timeline'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object DataCaption: TTMSFNCHTMLText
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
      Text = '<b>Database</b>'
    end
    object ConnectButton: TTMSFNCButton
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
      Text = 'Disconnect'
      OnClick = ConnectButtonClick
    end
    object DataNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 72
      Width = 232
      Height = 130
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
      Text = 'The sections (periods) and indicators (events) come from the HistoryData dataset; their colours come from its Color field. Disconnect and connect again to reload them.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Timeline: TTMSFNCTimeline
      Align = alClient
      Left = 16
      Top = 16
      Width = 752
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Appearance.DivisionFont.Height = -9
      Appearance.DefaultIndicatorAppearance.Stroke.Width = 2.000000000000000000
      Appearance.DefaultIndicatorAppearance.SelectedStroke.Width = 2.000000000000000000
      Appearance.DefaultIndicatorAppearance.Size = 20
      Appearance.DefaultAnnotationAppearance.TextMargins.Left = 2
      Appearance.DefaultAnnotationAppearance.TextMargins.Top = 2
      Appearance.DefaultAnnotationAppearance.TextMargins.Right = 2
      Appearance.DefaultAnnotationAppearance.TextMargins.Bottom = 2
      Appearance.DefaultAnnotationAppearance.RoundedCorners = [gcTopLeft, gcTopRight, gcBottomLeft, gcBottomRight]
      Appearance.DefaultSectionAppearance.Font.Color = 4539717
      Appearance.DefaultSectionAppearance.HoverFont.Color = 4539717
      Appearance.DefaultSectionAppearance.SelectedFont.Color = 4539717
      Appearance.DefaultSectionAppearance.Fill.Color = 15660543
      Appearance.DefaultSectionAppearance.TextMargins.Left = 2
      Appearance.DefaultSectionAppearance.TextMargins.Top = 2
      Appearance.DefaultSectionAppearance.TextMargins.Right = 2
      Appearance.DefaultSectionAppearance.TextMargins.Bottom = 2
      Appearance.DefaultSectionAppearance.RoundedCorners = [gcTopLeft, gcTopRight, gcBottomLeft, gcBottomRight]
      Division.Position = tlpBottomRight
      Division.TextFormat.ValueFormat = '%.0f'
      Division.TextWordWrap = True
      Indicators = <
        item
          Appearance.Stroke.Width = 2.000000000000000000
          Appearance.SelectedStroke.Width = 2.000000000000000000
          Appearance.Size = 20
          Annotation.Appearance.TextMargins.Left = 2
          Annotation.Appearance.TextMargins.Top = 2
          Annotation.Appearance.TextMargins.Right = 2
          Annotation.Appearance.TextMargins.Bottom = 2
          Annotation.Appearance.RoundedCorners = [gcTopLeft, gcTopRight, gcBottomLeft, gcBottomRight]
          Annotation.Text = 'Social Media'
          TimelineValue = 45524.250000000000000000
          TimelineDate = 45524.250000000000000000
        end>
      Layout.Margins.Left = 10
      Layout.Margins.Top = 10
      Layout.Margins.Right = 10
      Layout.Margins.Bottom = 10
      Layout.Size = 90
      Layout.IndicatorAnnotationSpacing = 20.000000000000000000
      Layout.IndicatorHoverBehavior = tlibBoth
      Layout.DrawSectionsBeneathDivisions = True
      Layout.OverlapSections = False
      Range.RangeType = tlrValue
      Range.DivisionSpan = 50.000000000000000000
      Range.MinimumValue = 450
      Range.MaximumValue = 2050
      Range.MinimumDate = -520103.000000000000000000
      Range.MaximumDate = 36526.000000000000000000
      Sections = <
        item
          Appearance.Font.Color = 4539717
          Appearance.HoverFont.Color = 4539717
          Appearance.SelectedFont.Color = 4539717
          Appearance.Fill.Color = 15660543
          Appearance.TextMargins.Left = 2
          Appearance.TextMargins.Top = 2
          Appearance.TextMargins.Right = 2
          Appearance.TextMargins.Bottom = 2
          Appearance.RoundedCorners = [gcTopLeft, gcTopRight, gcBottomLeft, gcBottomRight]
          Text = 'Marketing Phase'
          StartTimelineValue = 45521.833333333340000000
          EndTimelineValue = 45526.666666666660000000
          StartTimelineDate = 45521.833333333340000000
          EndTimelineDate = 45526.666666666660000000
        end>
      OnBeforeDrawIndicator = TimelineBeforeDrawIndicator
    end
  end
  object Adapter: TTMSFNCTimelineDatabaseAdapter
    Left = 104
    Top = 24
    Item.DataSource = HistorySource
    Item.AutoIncrementDBKey = False
    Item.DBKey = 'Id'
    Item.StartValue = 'Start'
    Item.EndValue = 'End'
    Item.Text = 'Text'
    OnFieldsToSection = AdapterFieldsToSection
    OnIndicatorRead = AdapterIndicatorRead
    OnSectionRead = AdapterSectionRead
  end
  object HistoryData: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'Id'
        DataType = ftString
        Size = 40
      end
      item
        Name = 'Start'
        DataType = ftInteger
      end
      item
        Name = 'End'
        DataType = ftInteger
      end
      item
        Name = 'Text'
        DataType = ftString
        Size = 255
      end
      item
        Name = 'Selectable'
        DataType = ftBoolean
      end
      item
        Name = 'Color'
        DataType = ftLongWord
      end>
    Params = <>
    Left = 144
    Top = 24
  end
  object HistorySource: TDataSource
    DataSet = HistoryData
    Left = 184
    Top = 24
  end
end
