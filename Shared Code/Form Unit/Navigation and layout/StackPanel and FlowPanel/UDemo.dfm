inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - StackPanel and FlowPanel'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'StackPanel and FlowPanel'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Layout without pixel positions: stack panels in a column and a row, a flow panel that wraps'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object AlignCaption: TTMSFNCHTMLText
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
      Text = '<b>Alignment across the axis</b>'
    end
    object AlignStretchRadio: TTMSFNCRadioButton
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
      GroupName = 'Align'
      Text = 'Stretch'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AlignStartRadio: TTMSFNCRadioButton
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
      GroupName = 'Align'
      Text = 'Start'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AlignCenterRadio: TTMSFNCRadioButton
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
      GroupName = 'Align'
      Text = 'Centre'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AlignEndRadio: TTMSFNCRadioButton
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
      GroupName = 'Align'
      Text = 'End'
      WordWrapping = True
      OnChange = SettingChange
    end
    object JustifyCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 162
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
      Text = '<b>Justification along the axis</b>'
    end
    object JustifyStartRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Justify'
      Text = 'Start'
      WordWrapping = True
      OnChange = SettingChange
    end
    object JustifyCenterRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Justify'
      Text = 'Centre'
      WordWrapping = True
      OnChange = SettingChange
    end
    object JustifyEndRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Justify'
      Text = 'End'
      WordWrapping = True
      OnChange = SettingChange
    end
    object JustifySpaceRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 270
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Justify'
      Text = 'Space between'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PanelsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 312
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
      Text = '<b>Panels</b>'
    end
    object GapCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 336
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Wide gap (16 instead of 6)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FrameCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 364
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Show the panel frames'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AddChipButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 400
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add a chip to the flow'
      OnClick = AddChipClick
    end
    object RemoveChipButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 440
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Remove the last chip'
      OnClick = RemoveChipClick
    end
    object CountText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 482
      Width = 232
      Height = 20
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '14 chips in the flow panel'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FormColumn: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 280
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
      object ColumnCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 280
        Height = 22
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Stack panel, vertical</b>'
      end
      object FormStack: TTMSFNCStackPanel
        Align = alClient
        Left = 0
        Top = 36
        Width = 280
        Height = 580
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 0
        Appearance.Rounding = 8
        Appearance.Stroke.Kind = gskSolid
        ContentPadding.Left = 12
        ContentPadding.Top = 12
        ContentPadding.Right = 12
        ContentPadding.Bottom = 12
        object NameEdit: TTMSFNCEdit
          Left = 12
          Top = 12
          Width = 256
          Height = 32
          Text = 'Ada Lovelace'
        end
        object MailEdit: TTMSFNCEdit
          Left = 12
          Top = 52
          Width = 256
          Height = 32
          Text = 'ada@example.com'
        end
        object PhoneEdit: TTMSFNCEdit
          Left = 12
          Top = 92
          Width = 256
          Height = 32
          Text = '+32 3 123 45 67'
        end
        object NewsletterCheck: TTMSFNCCheckBox
          Left = 12
          Top = 132
          Width = 256
          Height = 28
          Checked = True
          Text = 'Send me the newsletter'
        end
        object VerifyCheck: TTMSFNCCheckBox
          Left = 12
          Top = 168
          Width = 256
          Height = 28
          Text = 'Two-step verification'
        end
        object SaveButton: TTMSFNCButton
          Left = 12
          Top = 204
          Width = 256
          Height = 32
          Text = 'Save'
          Default = True
        end
      end
    end
    object ChipsColumn: TTMSFNCPanel
      Align = alClient
      Left = 296
      Top = 0
      Width = 508
      Height = 616
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object RowCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 508
        Height = 22
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Stack panel, horizontal</b>'
      end
      object ChipRow: TTMSFNCStackPanel
        Align = alTop
        Left = 0
        Top = 36
        Width = 508
        Height = 56
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 0
        Orientation = spnoHorizontal
        Appearance.Rounding = 8
        Appearance.Stroke.Kind = gskSolid
        ContentPadding.Left = 12
        ContentPadding.Top = 8
        ContentPadding.Right = 12
        ContentPadding.Bottom = 8
        object DraftChip: TTMSFNCToolBarButton
          Left = 12
          Top = 8
          Width = 59
          Height = 56
          Text = 'Draft'
        end
        object ReviewChip: TTMSFNCToolBarButton
          Left = 79
          Top = 8
          Width = 87
          Height = 56
          Text = 'In review'
        end
        object ApprovedChip: TTMSFNCToolBarButton
          Left = 174
          Top = 8
          Width = 80
          Height = 56
          Text = 'Approved'
        end
        object PublishedChip: TTMSFNCToolBarButton
          Left = 262
          Top = 8
          Width = 87
          Height = 56
          Text = 'Published'
        end
      end
      object FlowCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 108
        Width = 508
        Height = 22
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Flow panel</b>'
      end
      object ChipFlow: TTMSFNCFlowPanel
        Align = alTop
        Left = 0
        Top = 136
        Width = 508
        Height = 120
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 0
        Appearance.Rounding = 8
        Appearance.Stroke.Kind = gskDash
        ContentPadding.Left = 12
        ContentPadding.Top = 12
        ContentPadding.Right = 12
        ContentPadding.Bottom = 12
        SizeToContent = True
        object DelphiChip: TTMSFNCToolBarButton
          Left = 12
          Top = 12
          Width = 66
          Height = 28
          Text = 'Delphi'
        end
        object FMXChip: TTMSFNCToolBarButton
          Left = 84
          Top = 12
          Width = 45
          Height = 28
          Text = 'FMX'
        end
        object VCLChip: TTMSFNCToolBarButton
          Left = 135
          Top = 12
          Width = 45
          Height = 28
          Text = 'VCL'
        end
        object WEBCoreChip: TTMSFNCToolBarButton
          Left = 186
          Top = 12
          Width = 80
          Height = 28
          Text = 'WEB Core'
        end
        object CrossplatformChip: TTMSFNCToolBarButton
          Left = 272
          Top = 12
          Width = 122
          Height = 28
          Text = 'Cross-platform'
        end
        object ThemesChip: TTMSFNCToolBarButton
          Left = 400
          Top = 12
          Width = 66
          Height = 28
          Text = 'Themes'
        end
        object ModernChip: TTMSFNCToolBarButton
          Left = 12
          Top = 46
          Width = 66
          Height = 28
          Text = 'Modern'
        end
        object HighDPIChip: TTMSFNCToolBarButton
          Left = 84
          Top = 46
          Width = 80
          Height = 28
          Text = 'High DPI'
        end
        object DarkmodeChip: TTMSFNCToolBarButton
          Left = 170
          Top = 46
          Width = 87
          Height = 28
          Text = 'Dark mode'
        end
        object AccessibilityChip: TTMSFNCToolBarButton
          Left = 263
          Top = 46
          Width = 115
          Height = 28
          Text = 'Accessibility'
        end
        object TouchChip: TTMSFNCToolBarButton
          Left = 384
          Top = 46
          Width = 59
          Height = 28
          Text = 'Touch'
        end
        object KeyboardChip: TTMSFNCToolBarButton
          Left = 12
          Top = 80
          Width = 80
          Height = 28
          Text = 'Keyboard'
        end
        object DatabindingChip: TTMSFNCToolBarButton
          Left = 98
          Top = 80
          Width = 108
          Height = 28
          Text = 'Data binding'
        end
        object LayoutChip: TTMSFNCToolBarButton
          Left = 212
          Top = 80
          Width = 66
          Height = 28
          Text = 'Layout'
        end
      end
    end
  end
end
