inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid FireDAC SQLite'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Databases'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'DataGrid and FireDAC'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Browse and edit a SQLite table through FireDAC and the database adapter'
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
    object AdapterCaption: TTMSFNCHTMLText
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
      Text = '<b>Sort and filter</b>'
    end
    object SortCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 102
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Sort: automatic'
        'Sort in the dataset'
        'Sort in the grid')
      ItemIndex = 0
      OnChange = SettingChange
    end
    object FilterCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 138
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Filter: automatic'
        'Filter in the dataset'
        'Filter in the grid')
      ItemIndex = 0
      OnChange = SettingChange
    end
    object CaseCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 168
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Filter ignores case'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 200
      Width = 232
      Height = 76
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
      Text = 'Edit a company name or phone number: an empty name or letters in a phone number are refused, and the record stays in edit mode.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Navigator: TTMSFNCDataNavigator
      Align = alTop
      Left = 16
      Top = 16
      Width = 752
      Height = 40
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      DataSource = CustomersSource
    end
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 16
      Top = 64
      Width = 752
      Height = 536
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 16
      Adapter = Adapter
      Options.Column.Stretching.Enabled = True
      Options.Filtering.Enabled = True
      Options.Selection.Mode = gsmSingleRow
      ScrollMode = gsmCellScrolling
    end
  end
  object Adapter: TTMSFNCDataGridDatabaseAdapter
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    DataSource = CustomersSource
    KeyFields = 'CustomerID'
    Columns = <>
    OnValidateCell = AdapterValidateCell
    OnDataPostError = AdapterDataPostError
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
