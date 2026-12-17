inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SpreadGrid Functions'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Grids and spreadsheets'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'SpreadGrid Functions'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'The math libraries add functions to the formulas: database, conversion, finance, misc and string'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object GridCaption: TTMSFNCHTMLText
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
      Text = '<b>Spread grid</b>'
    end
    object ShowFormulaCheck: TTMSFNCCheckBox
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
      Text = 'Show the formulas'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LibsCaption: TTMSFNCHTMLText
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
      Text = '<b>Math libraries in the formulas</b>'
    end
    object DatabaseCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 102
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Database: DBV'
      WordWrapping = True
      OnChange = LibraryChange
    end
    object ConversionCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Conversion: KGTOLB'
      WordWrapping = True
      OnChange = LibraryChange
    end
    object FinanceCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Finance: PMT'
      WordWrapping = True
      OnChange = LibraryChange
    end
    object MiscCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Misc: GEOMEAN'
      WordWrapping = True
      OnChange = LibraryChange
    end
    object StringCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'String: CAPITALIZE'
      WordWrapping = True
      OnChange = LibraryChange
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 256
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Reset the workbook'
      OnClick = ResetClick
    end
    object TryCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 302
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
      Text = '<b>Try</b>'
    end
    object TryText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 326
      Width = 232
      Height = 100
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
      Text = 'Change a quantity: the totals and the Summary sheet follow. Switch a library off and its functions report an error.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object SheetBar: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 40
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 8
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object Sheets: TTMSFNCSegmentedControl
        Align = alLeft
        Left = 0
        Top = 4
        Width = 200
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 4
        Items = <
          item
            Text = 'Order'
          end
          item
            Text = 'Summary'
          end>
        ItemIndex = 0
        OnChange = SheetChange
      end
      object CellName: TTMSFNCHTMLText
        Align = alLeft
        Left = 212
        Top = 10
        Width = 56
        Height = 30
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 10
        Margins.Right = 8
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object Formula: TTMSFNCEdit
        Align = alClient
        Left = 276
        Top = 4
        Width = 528
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        ReadOnly = True
      end
    end
    object Order: TTMSFNCSpreadGrid
      Align = alClient
      Left = 0
      Top = 48
      Width = 804
      Height = 568
      ColumnCount = 8
      RowCount = 15
      CellNameMode = nmA1
      OnSelectedCell = CellSelected
      OnFormulaError = FormulaError
    end
    object Summary: TTMSFNCSpreadGrid
      Align = alClient
      Left = 0
      Top = 48
      Width = 804
      Height = 568
      ColumnCount = 8
      RowCount = 15
      CellNameMode = nmA1
      OnSelectedCell = CellSelected
      OnFormulaError = FormulaError
    end
  end
end
