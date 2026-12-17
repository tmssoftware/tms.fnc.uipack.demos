inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Editing'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Editing and import'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Editing'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Edit cells with the built-in editors: combo box, track bar, date, colour picker, spin box and HTML'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object KeysCaption: TTMSFNCHTMLText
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
      Text = '<b>Start editing with</b>'
    end
    object KeysNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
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
      Text = 'Typing in a cell or a double click always starts the editor.'
    end
    object TabCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 76
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Tab key'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ArrowCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 104
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Arrow keys'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EnterCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 132
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Enter key'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditorsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 174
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
      Text = '<b>Editors</b>'
    end
    object EditorsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 198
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
      Text = 'Each column has its own editor, named in its header. The colour picker colours the cell; the link in the HTML column opens in the browser.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      DefaultColumnWidth = 100
      DefaultRowHeight = 24
      Options.Column.Stretching.Enabled = True
      Options.IO.StartColumn = 1
      Options.IO.StartRow = 1
      Options.Keyboard.ArrowKeyDirectEdit = True
      Options.Keyboard.EnterKeyDirectEdit = True
      Options.Keyboard.TabKeyDirectEdit = True
      OnCellAnchorClick = GridCellAnchorClick
      OnCellEditSetData = GridCellEditSetData
      OnGetInplaceEditorProperties = GridGetInplaceEditorProperties
    end
  end
end
