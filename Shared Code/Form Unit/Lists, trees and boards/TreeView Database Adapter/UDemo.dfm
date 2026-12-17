inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - TreeView Database Adapter'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'TreeView Database Adapter'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Expand nodes to load them on demand, click a selected node to rename it, drag a node onto another to move it'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object TreeCaption: TTMSFNCHTMLText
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
      Text = '<b>Tree</b>'
    end
    object LazyCheck: TTMSFNCCheckBox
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
      Text = 'Load children on expand'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCheck: TTMSFNCCheckBox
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
      Text = 'Edit names in place'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DragCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Drag and drop to move'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RecordsCaption: TTMSFNCHTMLText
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
      Text = '<b>Records</b>'
    end
    object AddChildButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add child'
      OnClick = AddChildButtonClick
    end
    object AddRootButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 198
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add root'
      OnClick = AddRootButtonClick
    end
    object DeleteButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 238
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Delete'
      OnClick = DeleteButtonClick
    end
    object CurrentCaption: TTMSFNCHTMLText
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
      Text = '<b>Current record (Self-referencing)</b>'
    end
    object CurrentText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 308
      Width = 232
      Height = 40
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
      Text = ' '
    end
    object RecordsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 352
      Width = 232
      Height = 94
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
      Text = 'The selected node and the current record of the dataset follow each other. A deleted records children move up to its parent.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object PageTabs: TTMSFNCTabSet
      Align = alTop
      Left = 16
      Top = 16
      Width = 752
      Height = 36
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Tabs = <
        item
          Text = 'Self-referencing'
        end
        item
          Text = 'Levels'
        end>
      OnChangeTab = PageTabsChangeTab
    end
    object UnitsTree: TTMSFNCTreeView
      Align = alClient
      Left = 16
      Top = 52
      Width = 752
      Height = 516
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 16
      Interaction.DragDropMode = tdmMove
      Columns = <
        item
          Text = 'Organisation unit'
          EditorType = tcetEdit
        end>
    end
    object LevelsTree: TTMSFNCTreeView
      Align = alClient
      Left = 16
      Top = 53
      Width = 752
      Height = 516
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 16
      Visible = False
      Interaction.DragDropMode = tdmMove
      Columns = <
        item
          Text = 'Department and employees'
          EditorType = tcetEdit
        end>
    end
  end
  object UnitsAdapter: TTMSFNCTreeViewDatabaseAdapter
    TreeView = UnitsTree
    Mode = tamSelfReferencing
    KeyField = 'ID'
    ParentField = 'ParentID'
    TextField = 'Name'
    ExpandLevel = 1
    DeleteChildrenMode = tdcReparent
    OnNodeToFields = AdapterNodeToFields
    Left = 24
    Top = 24
  end
  object LevelsAdapter: TTMSFNCTreeViewDatabaseAdapter
    TreeView = LevelsTree
    Mode = tamLevels
    KeyField = 'ID'
    TextField = 'Name'
    ExpandLevel = 1
    Levels = <
      item
        KeyField = 'ID'
        MasterKeyField = 'DeptID'
        TextField = 'Name'
      end>
    OnNodeToFields = AdapterNodeToFields
    Left = 64
    Top = 24
  end
end
