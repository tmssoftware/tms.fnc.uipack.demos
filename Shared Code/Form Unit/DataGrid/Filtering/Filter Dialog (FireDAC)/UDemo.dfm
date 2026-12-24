inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Filter Dialog (FireDAC)'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Filtering'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Filter Dialog: customers'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Build a filter with the filter dialog or type the filter text; the data comes from SQLite'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object DataCaption: TTMSFNCHTMLText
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
      Text = '<b>Data</b>'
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
      Text = 'Customers table open'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FilterCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 78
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
    object FilterTextLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 102
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Filter text'
    end
    object FilterTextEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 122
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
    end
    object FilterButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 156
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Edit in the filter dialog...'
      OnClick = FilterButtonClick
    end
    object ClearButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 196
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Show all customers'
      OnClick = ClearButtonClick
    end
    object FilterNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 232
      Width = 232
      Height = 112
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
      Text = 'The dialog opens with the filter text above and filters the table when you press OK. Field names go in square brackets, as in [ContactName] LIKE Mar%.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      Adapter = Adapter
    end
  end
  object Adapter: TTMSFNCDataGridDatabaseAdapter
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    DataSource = CustomersSource
    Columns = <>
  end
  object FilterDialog: TTMSFNCDataSetFilterDialog
    Left = 384
    Top = 648
    Width = 26
    Height = 26
    DataSet = Customers
    Options.UILanguage.OrOperatorText = 'OR'
  end
  object CustomersSource: TDataSource
    DataSet = Customers
    Left = 424
    Top = 648
  end
  object Connection: TFDConnection
    Params.Strings = (
      'Database=fddemo.sdb'
      'DriverID=SQLite')
    LoginPrompt = False
    Left = 464
    Top = 648
  end
  object Customers: TFDTable
    Connection = Connection
    TableName = 'Customers'
    Left = 504
    Top = 648
  end
end
