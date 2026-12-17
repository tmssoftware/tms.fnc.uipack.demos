inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Renderer Source'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Renderer Source'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Switch the grid between data layers, each with its own renderer, data and colours'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object LayerCaption: TTMSFNCHTMLText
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
      Text = '<b>Layer on show</b>'
    end
    object OwnRadio: TTMSFNCRadioButton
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
      GroupName = 'Layer'
      Text = 'The grid''s own layer'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SalesRadio: TTMSFNCRadioButton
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
      GroupName = 'Layer'
      Text = 'Sales by Region'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InventoryRadio: TTMSFNCRadioButton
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
      GroupName = 'Layer'
      Text = 'Product Inventory'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LayerText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 124
      Width = 232
      Height = 22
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
    object EditCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 160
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
      Text = '<b>Edit through the grid</b>'
    end
    object EditNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 184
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
      Text = 'A row added through the grid goes to the layer on show and stays with it.'
    end
    object AddRowButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 232
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add a row'
      OnClick = AddRowButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      ColumnCount = 2
      FixedRowCount = 1
      RowCount = 4
      Options.Column.Stretching.Enabled = True
    end
  end
  object SalesLayer: TTMSFNCDataGridRendererSource
    Left = 344
    Top = 648
  end
  object InventoryLayer: TTMSFNCDataGridRendererSource
    Left = 440
    Top = 648
  end
end
