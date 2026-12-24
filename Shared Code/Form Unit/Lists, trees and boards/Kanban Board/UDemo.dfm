inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Kanban Board'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Kanban Board'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A sprint board with work-in-progress limits, swimlanes, filter, drag and drop and card details'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object BoardCaption: TTMSFNCHTMLText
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
      Text = '<b>Board</b>'
    end
    object LanesCheck: TTMSFNCCheckBox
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
      Text = 'Swimlanes'
      WordWrapping = True
      OnChange = LanesChange
    end
    object LimitCheck: TTMSFNCCheckBox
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
      Text = 'Limit work in progress'
      WordWrapping = True
      OnChange = LimitChange
    end
    object NewCardButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 102
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'New card'
      Default = True
      OnClick = NewCardClick
    end
    object FilterCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 148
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
      Text = '<b>Filter</b>'
    end
    object FilterEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 172
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowClearButton = True
      TextHint = 'Filter cards'
      OnChange = FilterChange
    end
    object SprintCaption: TTMSFNCHTMLText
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
      Text = '<b>Sprint</b>'
    end
    object SprintText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 40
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
      Text = '<b>Sprint 14 &middot; Harbor payments</b>'
    end
    object SprintProgress: TTMSFNCProgressBar
      Align = alTop
      Left = 14
      Top = 286
      Width = 232
      Height = 20
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Layout.ShowValue = False
    end
    object BoardNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 76
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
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
      Text = 'Drag cards between columns and lanes. Double-click or F2 renames a card, Delete removes it (Undo in the message), Insert adds one.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DetailsPanel: TTMSFNCPanel
      Align = alBottom
      Left = 16
      Top = 436
      Width = 772
      Height = 164
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 16
      TabStop = False
      Header.Visible = False
      object DetailsEmpty: TTMSFNCHTMLText
        Align = alClient
        Left = 16
        Top = 16
        Width = 740
        Height = 148
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Select a card to see and change its details here.'
      end
      object DetailsBody: TTMSFNCPanel
        Align = alClient
        Left = 0
        Top = 0
        Width = 772
        Height = 164
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object DetailsLeft: TTMSFNCPanel
          Align = alLeft
          Left = 0
          Top = 0
          Width = 260
          Height = 164
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object TitleCaption: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 12
            Width = 228
            Height = 20
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 12
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Title</b>'
          end
          object TitleEdit: TTMSFNCEdit
            Align = alTop
            Left = 16
            Top = 36
            Width = 228
            Height = 32
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 4
            Margins.Right = 16
            Margins.Bottom = 0
            OnChange = TitleChange
          end
          object OwnerCaption: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 80
            Width = 228
            Height = 20
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 12
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Owner</b>'
          end
          object OwnerCombo: TTMSFNCComboBox
            Align = alTop
            Left = 16
            Top = 104
            Width = 228
            Height = 32
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 4
            Margins.Right = 16
            Margins.Bottom = 0
            Style = csDropDownList
            OnItemSelected = OwnerSelect
          end
        end
        object DetailsMiddle: TTMSFNCPanel
          Align = alLeft
          Left = 260
          Top = 0
          Width = 260
          Height = 164
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object PriorityCaption: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 12
            Width = 228
            Height = 20
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 12
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Priority</b>'
          end
          object PrioritySegments: TTMSFNCSegmentedControl
            Align = alTop
            Left = 16
            Top = 36
            Width = 228
            Height = 32
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 4
            Margins.Right = 16
            Margins.Bottom = 0
            Items = <
              item
                Text = 'Low'
              end
              item
                Text = 'Normal'
              end
              item
                Text = 'High'
              end
              item
                Text = 'Blocker'
              end>
            OnChange = PriorityChange
          end
          object PointsCaption: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 80
            Width = 228
            Height = 20
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 12
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Story points and due date</b>'
          end
          object PointsRow: TTMSFNCPanel
            Align = alTop
            Left = 16
            Top = 104
            Width = 228
            Height = 32
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 4
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object PointsBox: TTMSFNCNumberBox
              Align = alLeft
              Left = 0
              Top = 0
              Width = 80
              Height = 32
              Decimals = 0
              MinValue = 0
              MaxValue = 21
              OnChange = PointsChange
            end
            object DueDate: TTMSFNCDatePicker
              Align = alClient
              Left = 88
              Top = 0
              Width = 140
              Height = 32
              AlignWithMargins = True
              Margins.Left = 8
              Margins.Top = 0
              Margins.Right = 0
              Margins.Bottom = 0
              OnDateSelected = DueSelect
            end
          end
        end
        object DetailsRight: TTMSFNCPanel
          Align = alClient
          Left = 520
          Top = 0
          Width = 252
          Height = 164
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object NotesCaption: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 12
            Width = 220
            Height = 20
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 12
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Notes</b>'
          end
          object NotesText: TTMSFNCHTMLText
            Align = alTop
            Left = 16
            Top = 36
            Width = 220
            Height = 36
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 4
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = ''
          end
          object ButtonsRow: TTMSFNCPanel
            Align = alTop
            Left = 16
            Top = 80
            Width = 220
            Height = 32
            AlignWithMargins = True
            Margins.Left = 16
            Margins.Top = 8
            Margins.Right = 16
            Margins.Bottom = 0
            TabStop = False
            Header.Visible = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            object DeleteButton: TTMSFNCButton
              Align = alRight
              Left = 140
              Top = 0
              Width = 80
              Height = 32
              Text = 'Delete'
              OnClick = DeleteClick
            end
            object MoveButton: TTMSFNCButton
              Align = alClient
              Left = 0
              Top = 0
              Width = 132
              Height = 32
              AlignWithMargins = True
              Margins.Left = 0
              Margins.Top = 0
              Margins.Right = 8
              Margins.Bottom = 0
              Text = 'Move to next column'
              OnClick = MoveClick
            end
          end
        end
      end
    end
    object KanbanBoard: TTMSFNCKanbanBoard
      Align = alClient
      Left = 16
      Top = 16
      Width = 772
      Height = 412
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Interaction.DragDropMode = kbdmMove
      Interaction.EnforceWIPLimit = True
      Interaction.MouseEditMode = kbemDoubleClick
      Columns = <
        item
          HeaderText = 'Backlog'
          Width = 186
          FooterVisible = True
        end
        item
          HeaderText = 'To do'
          WIPLimit = 6
          Width = 186
          FooterVisible = True
        end
        item
          HeaderText = 'In progress'
          WIPLimit = 3
          Width = 186
          FooterVisible = True
        end
        item
          HeaderText = 'Review'
          WIPLimit = 2
          Width = 186
          FooterVisible = True
        end
        item
          HeaderText = 'Done'
          Width = 186
          FooterVisible = True
          Expandable = True
        end>
      OnSelectItem = BoardSelectItem
      OnAfterDropItem = BoardAfterDrop
      OnUpdateItemText = BoardUpdateItemText
      OnKeyDown = BoardKeyDown
    end
  end
  object CardToast: TTMSFNCToast
    Left = 24
    Top = 700
    Host = KanbanBoard
    Position = tpsBottomRight
    OnActionClick = ToastAction
  end
end
