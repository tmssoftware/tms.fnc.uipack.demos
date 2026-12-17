inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - GroupBox and Expander'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'GroupBox and Expander'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Group boxes with a caption check box and collapsible groups that work as an accordion'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object StyleCaption: TTMSFNCHTMLText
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
      Text = '<b>Style</b>'
    end
    object CardRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 40
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Style'
      Text = 'Card'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FrameRadio: TTMSFNCRadioButton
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
      GroupName = 'Style'
      Text = 'Frame'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HeaderRadio: TTMSFNCRadioButton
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
      GroupName = 'Style'
      Text = 'Header only'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CheckCaption: TTMSFNCHTMLText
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
      Text = '<b>Check box</b>'
    end
    object DisableCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Unchecked disables the content'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ExpanderCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 220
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
      Text = '<b>Expander</b>'
    end
    object AccordionCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 244
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Accordion: one group open at a time'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ChevronCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 288
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Chevron on the left'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AnimateCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 316
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Animate'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ExpandButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 352
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Expand all'
      OnClick = ExpandAllClick
    end
    object CollapseButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 392
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Collapse all'
      OnClick = CollapseAllClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object LeftColumn: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 360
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
      object GroupsCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 360
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Group boxes</b>'
      end
      object NotificationsGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 28
        Width = 360
        Height = 180
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Notifications'
        Description = 'How you want to be told about activity'
        ShowCheckBox = True
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object MailCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Mail on every comment'
          OnChange = OptionChange
        end
        object SummaryCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Daily summary'
          OnChange = OptionChange
        end
        object MentionsCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 56
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Mentions only'
          OnChange = OptionChange
        end
      end
      object SyncGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 220
        Width = 360
        Height = 148
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Synchronisation'
        Description = 'Keep this device up to date'
        ShowCheckBox = True
        Checked = False
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object PhotosCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Photos'
          OnChange = OptionChange
        end
        object DocumentsCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Documents'
          OnChange = OptionChange
        end
      end
      object AppearanceGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 380
        Width = 360
        Height = 112
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Appearance'
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object CompactCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Compact rows'
          OnChange = OptionChange
        end
        object IconsCheck: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 336
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Show icons'
          OnChange = OptionChange
        end
      end
    end
    object RightColumn: TTMSFNCPanel
      Align = alClient
      Left = 376
      Top = 0
      Width = 428
      Height = 616
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ExpandersCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 428
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Expanders</b>'
      end
      object AccountGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 28
        Width = 428
        Height = 150
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Account'
        Description = 'Name, e-mail and password'
        Collapsible = True
        GroupName = 'Settings'
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object AccountOne: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option one of Account'
          OnChange = OptionChange
        end
        object AccountTwo: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Option two'
          OnChange = OptionChange
        end
        object AccountThree: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 56
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option three'
          OnChange = OptionChange
        end
      end
      object PrivacyGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 190
        Width = 428
        Height = 150
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Privacy'
        Description = 'What others can see'
        Collapsible = True
        GroupName = 'Settings'
        Collapsed = True
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object PrivacyOne: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option one of Privacy'
          OnChange = OptionChange
        end
        object PrivacyTwo: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Option two'
          OnChange = OptionChange
        end
        object PrivacyThree: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 56
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option three'
          OnChange = OptionChange
        end
      end
      object AdvancedGroup: TTMSFNCGroupBox
        Align = alTop
        Left = 0
        Top = 352
        Width = 428
        Height = 150
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 12
        Text = 'Advanced'
        Description = 'For experienced users'
        Collapsible = True
        GroupName = 'Settings'
        Collapsed = True
        OnCheckChanged = GroupCheckChanged
        OnAfterCollapse = GroupToggled
        OnAfterExpand = GroupToggled
        object AdvancedOne: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 0
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option one of Advanced'
          OnChange = OptionChange
        end
        object AdvancedTwo: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 28
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Option two'
          OnChange = OptionChange
        end
        object AdvancedThree: TTMSFNCCheckBox
          Align = alTop
          Left = 0
          Top = 56
          Width = 404
          Height = 28
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Checked = True
          Text = 'Option three'
          OnChange = OptionChange
        end
      end
    end
  end
end
