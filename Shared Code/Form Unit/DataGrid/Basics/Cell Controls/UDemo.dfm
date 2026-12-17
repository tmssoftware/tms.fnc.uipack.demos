inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Cell Controls'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Cell Controls'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Buttons, progress bars, check boxes, radio buttons and a grid in cells, aligned and positioned inside the cell'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object CellsCaption: TTMSFNCHTMLText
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
      Text = '<b>Cell controls</b>'
    end
    object CellsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 58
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
      Text = 'Row 1 shows the five aligns, rows 2 to 4 the nine positions. Click a button in the grid.'
    end
    object PdfCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 108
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
      Text = '<b>PDF</b>'
    end
    object OpenPdfCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 132
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open the PDF after the export'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PdfButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 168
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
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      ColumnCount = 8
      Options.Column.Stretching.Enabled = True
    end
  end
  object PDFIO: TTMSFNCDataGridPDFIO
    Left = 440
    Top = 648
    DataGrid = Grid
    Options.Header = 'Cell Controls'
    Options.Footer = ''
  end
end
