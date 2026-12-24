inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Skeleton'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Messages and feedback'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Skeleton'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Loading placeholders: shape presets, custom shapes, shimmer or pulse and a card that loads'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    inherited LastActionPanel: TTMSFNCPanel
      Visible = False
    end
    object AnimationCaption: TTMSFNCHTMLText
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
      Text = '<b>Animation</b>'
    end
    object NoneRadio: TTMSFNCRadioButton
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
      GroupName = 'Animation'
      Text = 'None'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ShimmerRadio: TTMSFNCRadioButton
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
      Checked = True
      GroupName = 'Animation'
      Text = 'Shimmer'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PulseRadio: TTMSFNCRadioButton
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
      GroupName = 'Animation'
      Text = 'Pulse'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ActiveCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Active'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MotionCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Respect reduced motion'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MotionNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 184
      Width = 232
      Height = 84
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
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
      Text = 'With reduced motion on, the skeleton stays still when the operating system asks applications to limit animations.'
    end
    object CardCaption: TTMSFNCHTMLText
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
      Text = '<b>Loading card</b>'
    end
    object LoadedCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 306
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Content loaded'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CardNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 342
      Width = 232
      Height = 84
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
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
      Text = 'The card skeleton has the size of the card it stands in for, so nothing moves when the content arrives.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object PresetsRowCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 12
      Width = 772
      Height = 20
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 12
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -14
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Presets</b>'
    end
    object PresetsRow: TTMSFNCStackPanel
      Align = alTop
      Left = 16
      Top = 36
      Width = 772
      Height = 110
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 0
      Orientation = spnoHorizontal
      Gap = 24
      Alignment = lpaStart
      ContentPadding.Left = 8
      ContentPadding.Top = 8
      ContentPadding.Right = 8
      ContentPadding.Bottom = 8
      object TextSkeleton: TTMSFNCSkeleton
        Left = 0
        Top = 0
        Width = 200
        Height = 90
        Preset = skpText
        Lines = 4
      end
      object CircleSkeleton: TTMSFNCSkeleton
        Left = 224
        Top = 0
        Width = 90
        Height = 90
        Preset = skpCircle
      end
      object RectangleSkeleton: TTMSFNCSkeleton
        Left = 338
        Top = 0
        Width = 140
        Height = 90
        Preset = skpRectangle
      end
      object ListSkeleton: TTMSFNCSkeleton
        Left = 502
        Top = 0
        Width = 220
        Height = 90
        Preset = skpList
      end
    end
    object CustomRowCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 158
      Width = 772
      Height = 20
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 12
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -14
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Custom shapes</b>'
    end
    object CustomRow: TTMSFNCStackPanel
      Align = alTop
      Left = 16
      Top = 182
      Width = 772
      Height = 80
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 0
      Orientation = spnoHorizontal
      Gap = 24
      Alignment = lpaStart
      ContentPadding.Left = 8
      ContentPadding.Top = 8
      ContentPadding.Right = 8
      ContentPadding.Bottom = 8
      object CustomSkeleton: TTMSFNCSkeleton
        Left = 0
        Top = 0
        Width = 320
        Height = 56
        Preset = skpCustom
        Items = <
          item
            Kind = sskCircle
            Left = 0
            Top = 4
            Width = 48
            Height = 48
          end
          item
            Kind = sskLine
            Left = 60
            Top = 10
            Width = 160
            Height = 12
          end
          item
            Kind = sskLine
            Left = 60
            Top = 32
            Width = 100
            Height = 12
          end
          item
            Kind = sskRectangle
            Left = 240
            Top = 12
            Width = 72
            Height = 32
          end>
      end
    end
    object CardRowCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 274
      Width = 772
      Height = 20
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 12
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -14
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>A card while it loads</b>'
    end
    object CardRow: TTMSFNCStackPanel
      Align = alTop
      Left = 16
      Top = 298
      Width = 772
      Height = 240
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 0
      Orientation = spnoHorizontal
      Gap = 24
      Alignment = lpaStart
      ContentPadding.Left = 8
      ContentPadding.Top = 8
      ContentPadding.Right = 8
      ContentPadding.Bottom = 8
      object LoadingCard: TTMSFNCSkeleton
        Left = 0
        Top = 0
        Width = 300
        Height = 220
        Preset = skpCard
      end
      object LoadedCard: TTMSFNCCardPanel
        Left = 324
        Top = 0
        Width = 300
        Height = 220
        Header.Text = 'Quarterly report'
        Header.Description = 'Finished a moment ago'
        Footer.Visible = True
        Footer.Text = '12 pages, 2.4 MB'
        Visible = False
        object LoadedText: TTMSFNCHTMLText
          Align = alClient
          Left = 16
          Top = 68
          Width = 268
          Height = 100
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          WordWrapping = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Revenue grew 8% over the previous quarter. The three new regions contributed a third of the growth; support cases went down for the second quarter in a row.'
        end
      end
    end
  end
end
