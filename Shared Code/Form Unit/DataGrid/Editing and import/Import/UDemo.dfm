inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Import'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Editing and import'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Import'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Bring a CSV, JSON, XML or text file into the grid through the import dialog with its preview'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 280
    object FormatCaption: TTMSFNCHTMLText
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
      Text = '<b>Format</b>'
    end
    object Format0Radio: TTMSFNCRadioButton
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
      GroupName = 'Format'
      Text = 'Detect from the file'
      WordWrapping = True
      Tag = 0
    end
    object Format1Radio: TTMSFNCRadioButton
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
      GroupName = 'Format'
      Text = 'CSV'
      WordWrapping = True
      Tag = 1
    end
    object Format2Radio: TTMSFNCRadioButton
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
      GroupName = 'Format'
      Text = 'JSON'
      WordWrapping = True
      Tag = 2
    end
    object Format3Radio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 120
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Format'
      Text = 'XML'
      WordWrapping = True
      Tag = 3
    end
    object Format4Radio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 148
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Format'
      Text = 'Tab separated text'
      WordWrapping = True
      Tag = 4
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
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
      Text = '<b>Options</b>'
    end
    object ReplaceCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 214
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Replace the data in the grid'
      WordWrapping = True
    end
    object HeaderCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'First row holds the column names'
      WordWrapping = True
    end
    object TypesCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 270
      Width = 252
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Change column types in the dialog'
      WordWrapping = True
    end
    object ImportCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 312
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
      Text = '<b>Import</b>'
    end
    object ChooseButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 336
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Choose a file...'
      OnClick = ImportClick
    end
    object Sample0Button: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 374
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sample products.csv'
      Tag = 0
      OnClick = ImportSampleClick
    end
    object Sample1Button: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 412
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sample customers.json'
      Tag = 1
      OnClick = ImportSampleClick
    end
    object Sample2Button: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 450
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sample employees.xml'
      Tag = 2
      OnClick = ImportSampleClick
    end
    object Sample3Button: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 488
      Width = 252
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sample sales.txt'
      Tag = 3
      OnClick = ImportSampleClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ResultBar: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 572
      Width = 784
      Height = 44
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object ResetButton: TTMSFNCButton
        Align = alLeft
        Left = 0
        Top = 6
        Width = 190
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 6
        Margins.Right = 12
        Margins.Bottom = 6
        Text = 'Back to the sample grid'
        OnClick = ResetClick
      end
      object ResultText: TTMSFNCHTMLText
        Align = alClient
        Left = 202
        Top = 0
        Width = 582
        Height = 44
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        VerticalTextAlign = gtaCenter
        Text = ''
      end
    end
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 564
    end
  end
  object ImportDialog: TTMSFNCDataGridImportDialog
    Left = 24
    Top = 24
    DataGrid = Grid
    Title = 'Import into the grid'
  end
end
