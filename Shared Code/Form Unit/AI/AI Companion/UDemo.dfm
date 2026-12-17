inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - AI Companion'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / AI'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'AI Companion'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One companion component steers a board, a planner and a tree: preview, accept, undo'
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
    object BoardExample: TTMSFNCButton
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
      Text = 'Move the refund cards to Review'
      OnClick = ExampleClick
    end
    object PlanExample: TTMSFNCButton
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
      Text = 'Plan a release review Thursday 2 pm'
      OnClick = ExampleClick
    end
    object TreeExample: TTMSFNCButton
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
      Text = 'Add a studio monitor under Audio'
      OnClick = ExampleClick
    end
    object SurfacesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 154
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
      Text = '<b>Where users ask</b>'
    end
    object CommandCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 178
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Ctrl+K command box'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TextCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 204
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'The control''s own text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PromptCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 230
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Prompt button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AllowCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 270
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
      Text = '<b>What it may change</b>'
    end
    object DataCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 294
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Cards, items and nodes'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ThemeCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Colors and fonts'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ApplyCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 360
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
    object ProposeRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 384
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Apply'
      Text = 'As a proposal to preview'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ApplyRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 412
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Apply'
      Text = 'Right away, with Undo'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ProposalBar: TTMSFNCPanel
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
        Left = 732
        Top = 0
        Width = 72
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Undo'
        Enabled = False
        OnClick = UndoClick
      end
      object SkipButton: TTMSFNCButton
        Align = alRight
        Left = 654
        Top = 0
        Width = 72
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Discard'
        Enabled = False
        OnClick = SkipClick
      end
      object AcceptButton: TTMSFNCButton
        Align = alRight
        Left = 576
        Top = 0
        Width = 72
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Accept'
        Enabled = False
        OnClick = AcceptClick
      end
      object PreviewButton: TTMSFNCButton
        Align = alRight
        Left = 466
        Top = 0
        Width = 104
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Preview'
        Enabled = False
        OnClick = PreviewClick
      end
      object StatusLabel: TTMSFNCHTMLText
        Align = alClient
        Left = 0
        Top = 0
        Width = 460
        Height = 36
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Ask a control with Ctrl+K, or try an example.'
      end
    end
    object SprintBoard: TTMSFNCKanbanBoard
      Align = alTop
      Left = 0
      Top = 44
      Width = 804
      Height = 280
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
    end
    object LowerPanel: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 332
      Width = 804
      Height = 284
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object CatalogueTree: TTMSFNCTreeView
        Align = alRight
        Left = 564
        Top = 0
        Width = 240
        Height = 284
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
      end
      object DeliveryPlanner: TTMSFNCPlanner
        Align = alClient
        Left = 0
        Top = 0
        Width = 556
        Height = 284
      end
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
  end
  object BoardCompanion: TTMSFNCAICompanion
    Left = 740
    Top = 560
    Target = SprintBoard
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    ApplyMode = acamPropose
    OnStatusChanged = CompanionStatusChanged
  end
  object PlannerCompanion: TTMSFNCAICompanion
    Left = 820
    Top = 560
    Target = DeliveryPlanner
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    ApplyMode = acamPropose
    OnStatusChanged = CompanionStatusChanged
  end
  object TreeCompanion: TTMSFNCAICompanion
    Left = 900
    Top = 560
    Target = CatalogueTree
    Service = AIService
    Enabled = True
    DataLevel = aspSchemaAndSamples
    ApplyMode = acamPropose
    OnStatusChanged = CompanionStatusChanged
  end
end
