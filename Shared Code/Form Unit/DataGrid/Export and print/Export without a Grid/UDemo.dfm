inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Export without a Grid'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Export and print'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'DataGrid data export'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Export the data to CSV, HTML, XLS and PDF without the grid being shown'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ExportCaption: TTMSFNCHTMLText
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
      Text = '<b>Export</b>'
    end
    object CsvButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to CSV'
      OnClick = CsvButtonClick
    end
    object HtmlButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 76
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to HTML'
      OnClick = HtmlButtonClick
    end
    object XlsButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 116
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to XLS'
      OnClick = XlsButtonClick
    end
    object PdfButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 156
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to PDF'
      OnClick = PdfButtonClick
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 202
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
      Text = '<b>Options</b>'
    end
    object OpenCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 226
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open the file after the export'
      WordWrapping = True
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DataText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 16
      Width = 752
      Height = 48
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Loading train.csv...'
    end
    object ExportsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 72
      Width = 752
      Height = 24
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -14
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Exported files</b>'
    end
    object ExportsList: TTMSFNCListBox
      Align = alClient
      Left = 16
      Top = 100
      Width = 752
      Height = 484
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 16
    end
  end
  object PDFExport: TTMSFNCDataGridPDFIO
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    Options.Header = 'Train data'
  end
end
