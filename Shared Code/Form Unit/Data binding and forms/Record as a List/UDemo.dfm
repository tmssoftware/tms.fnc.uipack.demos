inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Record as a List'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Data binding and forms'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Record as a List'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'The fields of the current record under each other: click a value, change it and press Enter.'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ListCaption: TTMSFNCHTMLText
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
      Text = '<b>List</b>'
    end
    object IDCheck: TTMSFNCCheckBox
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
      Text = 'Show the ID'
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
      Text = 'Edit the values'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LimitCheck: TTMSFNCCheckBox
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
      Text = 'At most 30 days off'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RecordCaption: TTMSFNCHTMLText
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
      Text = '<b>Record</b>'
    end
    object RecordRow: TTMSFNCPanel
      Align = alTop
      Left = 14
      Top = 160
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
      object RecordRowLeft: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Width = 112
        Height = 32
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object PriorButton: TTMSFNCButton
          Align = alClient
          Width = 112
          Height = 32
          Text = 'Previous'
          OnClick = PriorClick
        end
      end
      object RecordRowRight: TTMSFNCPanel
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
        object NextButton: TTMSFNCButton
          Align = alClient
          Width = 112
          Height = 32
          Text = 'Next'
          OnClick = NextClick
        end
      end
    end
  end
  inherited DemoContent: TTMSFNCPanel
    inherited CodeCard: TTMSFNCPanel
      inherited CodeBox: TTMSFNCPanel
        inherited CodeText: TTMSFNCHTMLText
          Text = 'Inspector.DataSource := StaffSource;'#13#10'Inspector.OnReadDBField := InspectorReadDBField;  // leave a field out'#13#10'Inspector.OnWriteDBFieldValue := InspectorWriteDBFieldValue;  // check what was typed'
        end
      end
    end
    object TablePanel: TTMSFNCPanel
      Align = alClient
      Top = 0
      Width = 452
      Height = 476
      TabStop = False
      Header.Visible = False
      object TableHeader: TTMSFNCPanel
        Align = alTop
        Top = 0
        Width = 452
        Height = 34
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object TableCaption: TTMSFNCHTMLText
          Align = alClient
          Left = 12
          Top = 0
          Width = 308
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
          Text = '<b>Staff</b>'
        end
        object TableText: TTMSFNCHTMLText
          Align = alRight
          Left = 320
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
        Width = 450
        Height = 441
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        DataOptions.NewRowLine = False
        DefaultRowHeight = 28
        Options.Editing.Enabled = False
        Options.Selection.Mode = gsmSingleRow
      end
    end
    object FieldsPanel: TTMSFNCPanel
      Align = alRight
      Top = 0
      Width = 340
      Height = 476
      AlignWithMargins = True
      Margins.Left = 12
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      object FieldsHeader: TTMSFNCPanel
        Align = alTop
        Top = 0
        Width = 340
        Height = 34
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object FieldsCaption: TTMSFNCHTMLText
          Align = alClient
          Left = 12
          Top = 0
          Width = 196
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
          Text = '<b>The current record</b>'
        end
        object FieldsText: TTMSFNCHTMLText
          Align = alRight
          Left = 208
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
      object Inspector: TTMSFNCObjectInspector
        Align = alClient
        Top = 34
        Width = 338
        Height = 441
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        Interaction.MouseEditMode = tmemSingleClick
        Interaction.ColumnSizing = True
        Interaction.ColumnAutoSizeOnDblClick = True
        OnReadDBField = InspectorReadDBField
        OnWriteDBFieldValue = InspectorWriteDBFieldValue
      end
    end
  end
end
