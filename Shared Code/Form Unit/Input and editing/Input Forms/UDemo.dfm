inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Input Forms'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Input Forms'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One form with every FNC input: edits, lookup, masks, numbers, tags, groups and validation'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object EditsCaption: TTMSFNCHTMLText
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
      Text = '<b>Edits</b>'
    end
    object ClearCheck: TTMSFNCCheckBox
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
      Text = 'Clear buttons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RevealCheck: TTMSFNCCheckBox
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
      Text = 'Password reveal button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ContainsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Lookup matches anywhere in the name'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FormCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 150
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
      Text = '<b>Form</b>'
    end
    object ReadOnlyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 174
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Read only'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ValidateButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 210
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Default = True
      Text = 'Validate'
      OnClick = ValidateButtonClick
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 250
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reset'
      OnClick = ResetButtonClick
    end
    object ValidateNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 290
      Width = 232
      Height = 64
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
      Text = 'Validate marks the number box and the mask edit with their validation state and lists what is missing here.'
    end
    object ResultCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 368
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
      Text = '<b>Result</b>'
    end
    object StatusText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 392
      Width = 232
      Height = 120
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Not validated yet.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FormCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object FormBox: TTMSFNCScrollBox
        Align = alClient
        Left = 0
        Top = 0
        Width = 804
        Height = 616
        Appearance.Fill.Kind = gfkNone
        Appearance.Stroke.Kind = gskNone
        object LeftColumn: TTMSFNCPanel
          Left = 16
          Top = 0
          Width = 332
          Height = 460
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
        object NameCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 8
          Width = 332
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
          Text = 'Full name (required)'
        end
        object NameEdit: TTMSFNCEdit
          Align = alTop
          Left = 0
          Top = 32
          Width = 332
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          TextHint = 'First and last name'
        end
        object MailCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 72
          Width = 332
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
          Text = 'E-mail (required, with an @)'
        end
        object MailEdit: TTMSFNCEdit
          Align = alTop
          Left = 0
          Top = 96
          Width = 332
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          TextHint = 'name@example.com'
        end
        object DepartmentCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 136
          Width = 332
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
          Text = 'Department (type two letters)'
        end
        object DepartmentEdit: TTMSFNCEdit
          Align = alTop
          Left = 0
          Top = 160
          Width = 332
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          TextHint = 'Where you work'
          Lookup.Enabled = True
          Lookup.DisplayList.Strings = (
            'Design'
            'Development'
            'Documentation'
            'Finance'
            'Human resources'
            'Marketing'
            'Operations'
            'Platform'
            'Sales'
            'Support')
          Lookup.HighlightMatch = True
          Lookup.EmptyText = 'No department matches'
          Lookup.RecentCount = 3
        end
        object PasswordCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 200
          Width = 332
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
          Text = 'Password (8 characters or more)'
        end
        object PasswordEdit: TTMSFNCEdit
          Align = alTop
          Left = 0
          Top = 224
          Width = 332
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          PasswordChar = '*'
          Text = 'secret'
        end
        object PhoneCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 264
          Width = 332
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
          Text = 'Phone (complete the mask)'
        end
        object PhoneEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 0
          Top = 288
          Width = 332
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          EditMask = '!\(999\) 000-0000;1;_'
          Placeholder = '(555) 123-4567'
          Required = True
        end
        object AddressCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 328
          Width = 332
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
          Text = 'Workstation address'
        end
        object AddressEdit: TTMSFNCIPEdit
          Align = alTop
          Left = 0
          Top = 352
          Width = 332
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          IPAddress = '192.168.1.42'
        end
        object FolderCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 392
          Width = 332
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
          Text = 'Home folder (desktop only)'
        end
        end
        object RightColumn: TTMSFNCPanel
          Left = 364
          Top = 0
          Width = 332
          Height = 600
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
        object SalaryCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 8
          Width = 332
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
          Text = 'Salary (currency, 1,500 to 12,000)'
        end
        object SalaryBox: TTMSFNCNumberBox
          Align = alTop
          Left = 0
          Top = 32
          Width = 332
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          ValueType = nbvtCurrency
          CurrencySymbol = 'EUR '
          MinValue = 1500
          MaxValue = 12000
          SmallStep = 100
          LargeStep = 500
          Value = 4200
          Placeholder = 'Type a number or an expression'
          ShowClearButton = True
        end
          object NumbersRow: TTMSFNCPanel
            Align = alTop
            Left = 0
            Top = 64
            Width = 332
            Height = 150
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 0
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object HoursCaption: TTMSFNCHTMLText
              Left = 0
              Top = 8
              Width = 140
              Height = 20
              TabStop = False
              Font.Height = -13
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Hours a week'
            end
            object HoursSpin: TTMSFNCSpinEdit
              Left = 0
              Top = 32
              Width = 130
              Height = 32
              Min = 0
              Max = 60
              Value = 38
            end
            object RemoteCaption: TTMSFNCHTMLText
              Left = 0
              Top = 76
              Width = 140
              Height = 20
              TabStop = False
              Font.Height = -13
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Remote'
            end
            object RemoteSwitch: TTMSFNCSwitch
              Left = 0
              Top = 100
              Width = 48
              Height = 24
            end
            object WorkloadCaption: TTMSFNCHTMLText
              Left = 164
              Top = 8
              Width = 130
              Height = 20
              TabStop = False
              Font.Height = -13
              HorizontalTextAlign = gtaLeading
              Trimming = gttCharacter
              Fill.Kind = gfkNone
              Stroke.Kind = gskNone
              Text = 'Workload'
            end
            object WorkloadKnob: TTMSFNCKnob
              Left = 164
              Top = 32
              Width = 100
              Height = 100
              Min = 0
              Max = 100
              Step = 5
              Value = 80
              ValueFormat = '%.0f%%'
              TickCount = 5
              OnChange = WorkloadChange
            end
          end
        object SkillsCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 222
          Width = 332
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
          Text = 'Skills (type for suggestions, five at most)'
        end
        object SkillsEdit: TTMSFNCTagEdit
          Align = alTop
          Left = 0
          Top = 246
          Width = 332
          Height = 68
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Tags = <
            item
              Text = 'Delphi'
            end
            item
              Text = 'FireMonkey'
            end>
          MaxTags = 5
          Placeholder = 'Add a skill'
          Suggestions.Strings = (
            'Android'
            'Azure'
            'C++Builder'
            'Delphi'
            'FireMonkey'
            'iOS'
            'Linux'
            'macOS'
            'SQL'
            'TypeScript'
            'VCL'
            'WEB Core'
            'Windows')
        end
        object NicknameCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 322
          Width = 332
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
          Text = 'Nickname (click the text to edit it)'
        end
        object NicknameEdit: TTMSFNCLabelEdit
          Align = alTop
          Left = 0
          Top = 346
          Width = 332
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
        end
        object ContractCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 386
          Width = 332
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
          Text = 'Contract'
        end
        object ContractGroup: TTMSFNCRadioGroup
          Align = alTop
          Left = 0
          Top = 410
          Width = 332
          Height = 60
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Items.Strings = (
            'Permanent'
            'Fixed term'
            'Freelance')
          Columns = 3
          ItemIndex = 0
        end
        object ChannelsCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 478
          Width = 332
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
          Text = 'Reach me by'
        end
        object ChannelsGroup: TTMSFNCCheckGroup
          Align = alTop
          Left = 0
          Top = 502
          Width = 332
          Height = 60
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Items.Strings = (
            'Mail'
            'Chat'
            'Phone')
          Columns = 3
        end
        object FormNote: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 570
          Width = 332
          Height = 40
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 8
          Margins.Right = 0
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          VerticalTextAlign = gtaLeading
          WordWrapping = True
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Tab through the form: every field shows the focus colour of the theme.'
        end
        end
      end
    end
  end
end
