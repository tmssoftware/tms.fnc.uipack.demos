inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Project Board'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Data binding and forms'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Project Board'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One tasks dataset as a Kanban board, a planner and a timeline, with write-back and a checklist'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ViewCaption: TTMSFNCHTMLText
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
      Text = '<b>View</b>'
    end
    object BoardRadio: TTMSFNCRadioButton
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
      GroupName = 'view'
      Text = 'Kanban board'
      WordWrapping = True
      OnChange = ViewChange
    end
    object PlannerRadio: TTMSFNCRadioButton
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
      GroupName = 'view'
      Text = 'Planner (one day per owner)'
      WordWrapping = True
      OnChange = ViewChange
    end
    object TimelineRadio: TTMSFNCRadioButton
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
      GroupName = 'view'
      Text = 'Timeline'
      WordWrapping = True
      OnChange = ViewChange
    end
    object BoardCaption: TTMSFNCHTMLText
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
      Text = '<b>Board</b>'
    end
    object ColumnsCheck: TTMSFNCCheckBox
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
      Text = 'Columns from the status table'
      WordWrapping = True
      OnChange = BoardSettingChange
    end
    object LanesCheck: TTMSFNCCheckBox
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
      Text = 'Swimlanes per owner'
      WordWrapping = True
      OnChange = BoardSettingChange
    end
    object BoardText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 224
      Width = 232
      Height = 96
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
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
      Text = 'Drag a card to another column or lane: the status and the owner are written to the record and the planner, the timeline and the grid follow.'
    end
    object DayCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 334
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
      Text = '<b>Day (planner, timeline)</b>'
    end
    object DayText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 358
      Width = 232
      Height = 24
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = ''
    end
    object PreviousButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 390
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Previous day'
      OnClick = PreviousDayClick
    end
    object NextButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 430
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Next day'
      OnClick = NextDayClick
    end
    object RecordsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 476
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
      Text = '<b>Records</b>'
    end
    object GridCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 500
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Task grid with navigator'
      WordWrapping = True
      OnChange = GridCheckChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object BottomPanel: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 396
      Width = 804
      Height = 220
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object SidePanel: TTMSFNCPanel
        Align = alRight
        Left = 504
        Top = 0
        Width = 300
        Height = 220
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object ChecklistCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 0
          Top = 0
          Width = 300
          Height = 20
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Checklist of the selected task</b>'
        end
        object ChecklistGrid: TTMSFNCDataGrid
          Align = alClient
          Left = 0
          Top = 20
          Width = 300
          Height = 200
          FixedColumnCount = 0
          DataOptions.ColumnStretch = gdcsLastColumn
          DataOptions.ShowIndicator = False
        end
      end
      object GridPanel: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 0
        Width = 488
        Height = 220
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object TaskNavigator: TTMSFNCDataNavigator
          Align = alTop
          Left = 0
          Top = 0
          Width = 488
          Height = 36
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 8
        end
        object TaskGrid: TTMSFNCDataGrid
          Align = alClient
          Left = 0
          Top = 44
          Width = 488
          Height = 176
          FixedColumnCount = 0
          DataOptions.ColumnStretch = gdcsLastColumn
        end
      end
    end
    object Board: TTMSFNCKanbanBoard
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 380
      Interaction.DragDropMode = kbdmMove
      DataOptions.KeyField = 'ID'
      DataOptions.ColumnField = 'Status'
      DataOptions.TitleField = 'Title'
      DataOptions.TextField = 'Notes'
      DataOptions.OrderField = 'Position'
      DataOptions.ColumnKeyField = 'Code'
      DataOptions.ColumnTextField = 'Name'
      DataOptions.ColumnOrderField = 'SortOrder'
      DataOptions.ColumnLimitField = 'WIPLimit'
      DataOptions.LaneKeyField = 'OwnerID'
      DataOptions.LaneTextField = 'Name'
      DataOptions.LaneOrderField = 'SortOrder'
      OnDataPostError = DataPostError
      MasterDetail.DetailFields = 'TaskID'
      MasterDetail.Target = ChecklistGrid
    end
    object Planner: TTMSFNCPlanner
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 380
      Visible = False
      Mode = pmDay
      TimeLine.DisplayStart = 16
      TimeLine.DisplayEnd = 37
      DataOptions.KeyField = 'ID'
      DataOptions.StartTimeField = 'StartTime'
      DataOptions.EndTimeField = 'EndTime'
      DataOptions.TitleField = 'Title'
      DataOptions.TextField = 'Notes'
      DataOptions.ResourceField = 'OwnerID'
      DataOptions.ResourceKeyField = 'OwnerID'
      DataOptions.ResourceTextField = 'Name'
      DataOptions.ResourceOrderField = 'SortOrder'
      OnDataPostError = DataPostError
      MasterDetail.DetailFields = 'TaskID'
      MasterDetail.Target = ChecklistGrid
    end
    object Timeline: TTMSFNCTimeline
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 380
      Visible = False
      Range.RangeType = tlrHour
      DataOptions.KeyField = 'ID'
      DataOptions.StartField = 'StartTime'
      DataOptions.EndField = 'EndTime'
      DataOptions.TextField = 'Title'
      OnDataPostError = DataPostError
      MasterDetail.DetailFields = 'TaskID'
      MasterDetail.Target = ChecklistGrid
    end
  end
end
