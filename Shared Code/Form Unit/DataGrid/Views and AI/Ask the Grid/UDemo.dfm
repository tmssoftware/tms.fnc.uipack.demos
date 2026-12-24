inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Ask the Grid'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Views and AI'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Ask the Grid'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A sentence becomes a filter, a sort or totals; a question is answered from the rows'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object TryCaption: TTMSFNCHTMLText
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
      Text = '<b>Try</b>'
    end
    object FilterExample: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 38
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Late orders over 2,000 in Europe'
      OnClick = ExampleClick
    end
    object QuestionExample: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 74
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Who has the most late orders?'
      OnClick = ExampleClick
    end
    object GroupExample: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 110
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Group by status with totals'
      OnClick = ExampleClick
    end
    object ExplainExample: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 146
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Explain the Fulfilment column'
      OnClick = ExampleClick
    end
    object ApplyCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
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
      Text = '<b>Apply a request</b>'
    end
    object ApplyRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Apply'
      Text = 'Right away, with Undo'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ProposeRadio: TTMSFNCRadioButton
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
      GroupName = 'Apply'
      Text = 'As a proposal to accept'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ModelCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 284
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
      Text = '<b>Model</b>'
    end
    object ModelText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 308
      Width = 232
      Height = 52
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
      Text = 'Demo model: scripted answers, nothing leaves this computer.'
    end
    object SettingsButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 368
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'AI settings...'
      OnClick = SettingsClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object AskBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 36
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object UndoButton: TTMSFNCButton
        Align = alRight
        Left = 724
        Top = 0
        Width = 80
        Height = 36
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Undo'
        Enabled = False
        OnClick = UndoClick
      end
      object AskButton: TTMSFNCButton
        Align = alRight
        Left = 636
        Top = 0
        Width = 80
        Height = 36
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Ask'
        OnClick = AskClick
      end
      object AskEdit: TTMSFNCEdit
        Align = alClient
        Left = 0
        Top = 0
        Width = 628
        Height = 36
        Text = 'Late orders over 2,000 in Europe'
      end
    end
    object AnswerText: TTMSFNCHTMLText
      Align = alTop
      Left = 0
      Top = 46
      Width = 804
      Height = 44
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 10
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Ask the grid in words, or press Ctrl+K in the grid.'
    end
    object ProposalBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 94
      Width = 804
      Height = 36
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Visible = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object AcceptButton: TTMSFNCButton
        Align = alLeft
        Left = 0
        Top = 0
        Width = 96
        Height = 36
        Text = 'Accept'
        OnClick = AcceptClick
      end
      object SkipButton: TTMSFNCButton
        Align = alLeft
        Left = 104
        Top = 0
        Width = 96
        Height = 36
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Discard'
        OnClick = SkipClick
      end
    end
    object OrdersGrid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 138
      Width = 804
      Height = 478
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      DataSource = ShowcaseData.OrderListSource
      DataOptions.AllowDelete = False
      DataOptions.AllowInsert = False
      DataOptions.NewRowLine = False
      DataOptions.LoadMode = gdslmAllRecords
      Options.Selection.Mode = gsmSingleRow
      Options.Sorting.Enabled = True
      Options.Filtering.Enabled = True
    end
  end
  object AIService: TTMSFNCAIService
    Left = 660
    Top = 560
    Active = True
    Profiles = <
      item
        Name = 'Default'
      end>
    Privacy.DataLevel = aspSchemaAndSamples
    Privacy.RequireUserConsent = False
    Memory.Enabled = True
    OnGetAPIKey = AIServiceGetAPIKey
  end
  object OrdersCompanion: TTMSFNCAICompanion
    Left = 760
    Top = 560
    Target = OrdersGrid
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    Surfaces = [asfCommandBox, asfControlText, asfPromptButton]
    OnStatusChanged = CompanionStatusChanged
  end
end
