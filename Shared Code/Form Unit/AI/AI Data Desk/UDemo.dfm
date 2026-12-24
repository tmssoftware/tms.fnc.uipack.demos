inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - AI Data Desk'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / AI'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'AI Data Desk'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One request becomes a plan over three controls, applied only when the user accepts it'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object RequestCaption: TTMSFNCHTMLText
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
      Text = '<b>Request</b>'
    end
    object RequestNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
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
      Text = 'The desk turns one sentence into a plan of steps on the grid, the board and the planner.'
    end
    object ViewCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 102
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
      Text = '<b>Plan view</b>'
    end
    object DetailsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 126
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'What each step does'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HeaderCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 152
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Header with the state'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReadOnlyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 178
      Width = 232
      Height = 26
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Read only: show the plan'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ModelCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 218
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
      Top = 242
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
      Text = 'Demo model: a scripted plan, nothing leaves this computer.'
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
      object UndoAllButton: TTMSFNCButton
        Align = alRight
        Left = 720
        Top = 0
        Width = 84
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Undo all'
        Enabled = False
        OnClick = UndoAllClick
      end
      object AcceptAllButton: TTMSFNCButton
        Align = alRight
        Left = 622
        Top = 0
        Width = 92
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Accept all'
        Enabled = False
        OnClick = AcceptAllClick
      end
      object PlanButton: TTMSFNCButton
        Align = alRight
        Left = 544
        Top = 0
        Width = 72
        Height = 36
        AlignWithMargins = True
        Margins.Left = 6
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Plan'
        OnClick = PlanClick
      end
      object AskEdit: TTMSFNCEdit
        Align = alClient
        Left = 0
        Top = 0
        Width = 538
        Height = 36
        Text = 'Plan the follow-up of the late orders'
      end
    end
    object DeskPlan: TTMSFNCAIPlanView
      Align = alRight
      Left = 528
      Top = 44
      Width = 276
      Height = 572
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      OnStepChanged = StepChanged
    end
    object WorkPanel: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 44
      Width = 520
      Height = 572
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object OrdersGrid: TTMSFNCDataGrid
        Align = alTop
        Left = 0
        Top = 0
        Width = 520
        Height = 236
        DataSource = ShowcaseData.OrderListSource
        DataOptions.AllowDelete = False
        DataOptions.AllowInsert = False
        DataOptions.NewRowLine = False
        DataOptions.LoadMode = gdslmAllRecords
        Options.Selection.Mode = gsmSingleRow
      end
      object FollowUpBoard: TTMSFNCKanbanBoard
        Align = alTop
        Left = 0
        Top = 244
        Width = 520
        Height = 150
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
      object CallPlanner: TTMSFNCPlanner
        Align = alClient
        Left = 0
        Top = 402
        Width = 520
        Height = 170
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
  end
end
