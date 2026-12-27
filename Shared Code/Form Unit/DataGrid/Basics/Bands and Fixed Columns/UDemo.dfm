inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Bands and Fixed Columns'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Bands and Fixed Columns'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A caption over several columns, and columns that stay in view while the rest scrolls.'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object CaptionsCaption: TTMSFNCHTMLText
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
      Text = '<b>Captions</b>'
    end
    object ShowCheck: TTMSFNCCheckBox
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
      Text = 'Show the captions'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MoveCheck: TTMSFNCCheckBox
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
      Text = 'Drag a caption to move it'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LeaveCheck: TTMSFNCCheckBox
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
      Text = 'Columns may leave a caption'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StickyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Keep captions in view'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StayCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 162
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
      Text = '<b>Columns that stay</b>'
    end
    object StayRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 188
      Width = 232
      Height = 50
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object StayRowLeft: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Width = 112
        Height = 50
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object LeftLabel: TTMSFNCHTMLText
          Align = alTop
          Top = 0
          Width = 112
          Height = 18
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Left'
        end
        object LeftCombo: TTMSFNCComboBox
          Align = alTop
          Top = 20
          Width = 112
          Height = 30
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 0
          Items.Strings = (
            '0'
            '1'
            '2')
          Style = csDropDownList
          ItemIndex = 1
          OnChange = SettingChange
        end
      end
      object StayRowRight: TTMSFNCPanel
        Align = alClient
        Left = 120
        Width = 112
        Height = 50
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object RightLabel: TTMSFNCHTMLText
          Align = alTop
          Top = 0
          Width = 112
          Height = 18
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Right'
        end
        object RightCombo: TTMSFNCComboBox
          Align = alTop
          Top = 20
          Width = 112
          Height = 30
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 0
          Items.Strings = (
            '0'
            '1'
            '2')
          Style = csDropDownList
          ItemIndex = 1
          OnChange = SettingChange
        end
      end
    end
    object FreezeLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 246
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
      Text = 'Frozen after the left ones'
    end
    object FreezeCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 266
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'None'
        'Customer'
        'Customer, Street')
      Style = csDropDownList
      ItemIndex = 1
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    inherited CodeCard: TTMSFNCPanel
      inherited CodeBox: TTMSFNCPanel
        inherited CodeText: TTMSFNCHTMLText
          Text = 'Grid.ColumnGroups.Add(''Address'', [''Street'', ''City'', ''Country'']);'#13#10'Grid.FreezeColumnCount := 1;'#13#10'Grid.FixedRightColumnCount := 1;'
        end
      end
    end
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Width = 804
      Height = 616
      ColumnGroups = <
        item
          Name = 'Address'
          Text = 'Address'
          Columns.Strings = (
            'Street'
            'City'
            'Country')
        end
        item
          Name = 'Contact'
          Text = 'Contact'
          Columns.Strings = (
            'Name')
        end
        item
          Name = 'Sales'
          Text = 'Sales'
          Columns.Strings = (
            'Half 1'
            'Half 2')
        end>
      Columns = <
        item
          Header = 'No'
          Width = 44
        end
        item
          Header = 'Customer'
          Width = 150
        end
        item
          Header = 'Street'
          Width = 160
        end
        item
          Header = 'City'
          Width = 110
        end
        item
          Header = 'Country'
          Width = 112
        end
        item
          Header = 'Name'
          Width = 136
        end
        item
          Header = 'Half 1'
          Width = 80
        end
        item
          Header = 'Half 2'
          Width = 80
        end
        item
          Header = 'Total'
          Width = 90
        end>
      ColumnCount = 9
      RowCount = 12
      DefaultRowHeight = 35
      FixedColumnCount = 1
      FixedRightColumnCount = 1
      FreezeColumnCount = 1
      Options.Mouse.ColumnDragging = True
      Options.Mouse.ColumnDragModes = [gcdmReorder]
      Options.Selection.Mode = gsmSingleRow
      OnAfterMoveColumnGroup = GridAfterMoveColumnGroup
      OnColumnDropped = GridColumnDropped
      OnGetCellLayout = GridGetCellLayout
      OnAfterDrawCell = GridAfterDrawCell
    end
  end
end
