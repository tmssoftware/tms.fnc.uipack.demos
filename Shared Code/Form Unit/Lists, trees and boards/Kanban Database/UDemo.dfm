inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Kanban Database'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Kanban Database'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Every card is a record: drop a card on another column and the record changes.'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object AdapterCaption: TTMSFNCHTMLText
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
      Text = '<b>Adapter</b>'
    end
    object ActiveCheck: TTMSFNCCheckBox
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
      Text = 'Connected'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReloadCheck: TTMSFNCCheckBox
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
      Text = 'Read again after a change'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BoardCaption: TTMSFNCHTMLText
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
      Text = '<b>Board</b>'
    end
    object MoveCheck: TTMSFNCCheckBox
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
      Text = 'Move cards'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCheck: TTMSFNCCheckBox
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
      Text = 'Edit title and text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RefuseCheck: TTMSFNCCheckBox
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
      Text = 'Refuse more than the limit'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LimitLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 222
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Limit of Doing'
    end
    object LimitCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'No limit'
        '2'
        '3'
        '4'
        '5')
      Style = csDropDownList
      ItemIndex = 2
      OnChange = SettingChange
    end
    object CardRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 278
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object CardRowLeft: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Width = 112
        Height = 32
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object AddButton: TTMSFNCButton
          Align = alClient
          Width = 112
          Height = 32
          Text = 'Add card'
          OnClick = AddClick
        end
      end
      object CardRowRight: TTMSFNCPanel
        Align = alClient
        Left = 120
        Width = 112
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object DeleteButton: TTMSFNCButton
          Align = alClient
          Width = 112
          Height = 32
          Text = 'Delete'
          OnClick = DeleteClick
        end
      end
    end
  end
  inherited DemoContent: TTMSFNCPanel
    inherited CodeCard: TTMSFNCPanel
      inherited CodeBox: TTMSFNCPanel
        inherited CodeText: TTMSFNCHTMLText
          Text = 'Board.Adapter := Adapter;'#13#10'Adapter.Item.DataSource := TasksSource;'#13#10'Adapter.Item.Title := ''Title'';  Adapter.Item.Column := ''Status'';'
        end
      end
    end
    object TablePanel: TTMSFNCPanel
      Align = alBottom
      Top = 292
      Width = 804
      Height = 184
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      object TableHeader: TTMSFNCPanel
        Align = alTop
        Top = 0
        Width = 804
        Height = 34
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object TableCaption: TTMSFNCHTMLText
          Align = alClient
          Left = 12
          Top = 0
          Width = 640
          Height = 34
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>The table behind it</b>'
        end
        object CountText: TTMSFNCHTMLText
          Align = alRight
          Left = 672
          Top = 0
          Width = 120
          Height = 34
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaTrailing
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = ''
        end
      end
      object Grid: TTMSFNCDataGrid
        Align = alClient
        Top = 34
        Width = 802
        Height = 149
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        DataOptions.NewRowLine = False
        DefaultRowHeight = 24
        Options.Editing.Enabled = False
        Options.Selection.Mode = gsmSingleRow
        OnGetCellLayout = GridGetCellLayout
        OnAfterDrawCell = GridAfterDrawCell
      end
    end
    object BoardPanel: TTMSFNCPanel
      Align = alClient
      Top = 0
      Width = 804
      Height = 280
      TabStop = False
      Header.Visible = False
      object Board: TTMSFNCKanbanBoard
        Align = alClient
        Left = 8
        Top = 8
        Width = 788
        Height = 264
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Adapter = Adapter
        ColumnsAppearance.Stretch = True
        Interaction.DragDropMode = kbdmMove
        Interaction.DirectDrag = True
        Interaction.EnforceWIPLimit = True
        Interaction.Editing = True
        Interaction.MouseEditMode = kbemDoubleClick
        Interaction.EditTitleAndText = True
        Columns = <
          item
            HeaderHorizontalTextAlign = gtaLeading
            HeaderText = 'To do'
            Width = 200
          end
          item
            HeaderHorizontalTextAlign = gtaLeading
            HeaderText = 'Doing'
            WIPLimit = 3
            Width = 200
          end
          item
            HeaderHorizontalTextAlign = gtaLeading
            HeaderText = 'Done'
            Width = 200
          end>
        OnBeforeDropItem = BoardBeforeDrop
        OnCustomizeColumn = BoardCustomizeColumn
      end
    end
  end
  object Adapter: TTMSFNCKanbanBoardDatabaseAdapter
    Item.Title = 'Title'
    Item.Text = 'Text'
    Item.Column = 'Status'
    Item.DBKey = 'ID'
    OnItemToFields = AdapterItemToFields
    OnItemUpdated = AdapterItemUpdated
    Left = 24
    Top = 640
  end
end
