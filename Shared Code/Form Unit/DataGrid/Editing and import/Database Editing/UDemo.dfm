inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Database Editing'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Editing and import'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Database Editing'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Edit a dataset in the grid: new rows, drag to reorder, undo, delete with confirmation'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 280
    object NewCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 12
      Width = 252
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
      Text = '<b>New records</b>'
    end
    object NewRowCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'New row line at the bottom'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AppendCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 64
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Enter on the last row appends'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InsertCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Insert key inserts a record'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OrderCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 134
      Width = 252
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
      Text = '<b>Order</b>'
    end
    object DragCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Drag rows into another order'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MoveHintCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 186
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Hint while a row is dragged'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SortButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 222
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sort by the Position field'
      OnClick = SortByOrderClick
    end
    object EditingCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 268
      Width = 252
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
      Text = '<b>Editing</b>'
    end
    object UndoCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 292
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Undo with Ctrl+Z (10 steps)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EscapeCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 320
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Escape cancels the row'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DeleteCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 348
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Ctrl+Delete deletes a record'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ConfirmCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 376
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Confirm before deleting'
      WordWrapping = True
      OnChange = SettingChange
    end
    object IndicatorCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 404
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Record indicator column'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DatasetCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 446
      Width = 252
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
      Text = '<b>Dataset</b>'
    end
    object DatasetText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 470
      Width = 252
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
      Text = ''
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      DataOptions.OrderField = 'Position'
      DataOptions.NewRowText = 'Click here to add a task'
    end
  end
end
