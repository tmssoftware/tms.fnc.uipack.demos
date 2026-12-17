inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - TagEdit'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'TagEdit'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Tags as chips in an edit field, with suggestions, colours, a limit and a counter'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ColourCaption: TTMSFNCHTMLText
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
      Text = '<b>Colours</b>'
    end
    object UniformRadio: TTMSFNCRadioButton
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
      GroupName = 'Colour'
      Text = 'Uniform, from the theme'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AutoRadio: TTMSFNCRadioButton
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
      GroupName = 'Colour'
      Text = 'Automatic per tag text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 106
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
      Text = '<b>Options</b>'
    end
    object WrapCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Wrap to new lines'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClearCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Clear button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CounterCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Counter (skills: 6 at most)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DuplicatesCheck: TTMSFNCCheckBox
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
      Text = 'Allow duplicates'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ValuesButton: TTMSFNCButton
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
      Text = 'Show the values'
      OnClick = ValuesButtonClick
    end
    object EventsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 296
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
      Text = '<b>Events</b>'
    end
    object LogText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 160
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
      Text = 'Add, remove or click a tag.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object TagsCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object SkillsCaption: TTMSFNCHTMLText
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
        Text = 'Skills (type to see suggestions, Enter or comma adds)'
      end
      object SkillsEdit: TTMSFNCTagEdit
        Align = alTop
        Left = 16
        Top = 40
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Tags = <
          item
            Text = 'Delphi'
          end
          item
            Text = 'FireMonkey'
          end
          item
            Text = 'VCL'
          end>
        Placeholder = 'Add a skill'
        MaxTags = 6
        ShowCounter = True
        ShowClearButton = True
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
        Wrap = True
        OnAfterAddTag = TagAdded
        OnAfterRemoveTag = TagRemoved
        OnTagClick = TagClick
      end
      object RecipientsCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 76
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
        Text = 'Recipients (an address with @, lower cased)'
      end
      object RecipientsEdit: TTMSFNCTagEdit
        Align = alTop
        Left = 16
        Top = 100
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Tags = <
          item
            Text = 'anna@example.com'
          end
          item
            Text = 'bart@example.com'
          end>
        Placeholder = 'name@example.com'
        ShowClearButton = True
        Wrap = True
        OnAfterAddTag = TagAdded
        OnAfterRemoveTag = TagRemoved
        OnTagClick = TagClick
        OnBeforeAddTag = RecipientBeforeAdd
      end
      object LabelsCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 136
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
        Text = 'Labels (own colours, first one not removable)'
      end
      object LabelsEdit: TTMSFNCTagEdit
        Align = alTop
        Left = 16
        Top = 160
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Tags = <
          item
            Text = 'bug'
          end
          item
            Text = 'feature'
          end
          item
            Text = 'ui'
          end
          item
            Text = 'backend'
          end
          item
            Text = 'urgent'
          end
          item
            Text = 'docs'
          end>
        ShowClearButton = True
        Wrap = True
        OnAfterAddTag = TagAdded
        OnAfterRemoveTag = TagRemoved
        OnTagClick = TagClick
      end
      object ReadOnlyCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 196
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
        Text = 'Read only'
      end
      object ReadOnlyEdit: TTMSFNCTagEdit
        Align = alTop
        Left = 16
        Top = 220
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Tags = <
          item
            Text = 'approved'
          end
          item
            Text = 'archived'
          end
          item
            Text = '2026'
          end>
        ReadOnly = True
        Wrap = True
        OnAfterAddTag = TagAdded
        OnAfterRemoveTag = TagRemoved
        OnTagClick = TagClick
      end
    end
  end
end
