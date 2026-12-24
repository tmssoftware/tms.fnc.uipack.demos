inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SpreadGrid Workbook'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Grids and spreadsheets'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'SpreadGrid Workbook'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A trip budget as a workbook of two sheets with formulas, sheet references and math libraries'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object WorkbookCaption: TTMSFNCHTMLText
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
      Text = '<b>Workbook</b>'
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
      Text = 'Show formulas in the cells'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 72
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Start again'
      OnClick = ResetClick
    end
    object TryCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 118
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
      Top = 142
      Width = 232
      Height = 275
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
      Text = 'Rates sheet: change the EUR to USD rate in B2 or the flight in B5; the budget follows.<br><br>Budget sheet: click a total to see its formula; type =Rates!B3*100 in a free cell.<br><br>Functions of the libraries: PMT, RATE, PV (finance), KGTOLB, CELSTOFAHR, GALTOL (conversion), CAPITALIZE, REVERSE (text), GEOMEAN, HARMEAN (misc).'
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
            Text = 'Budget'
          end
          item
            Text = 'Rates'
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
        AutoSize = False
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 4
        ReadOnly = True
      end
    end
    object Budget: TTMSFNCSpreadGrid
      Align = alClient
      Left = 0
      Top = 48
      Width = 804
      Height = 568
      ColumnCount = 6
      RowCount = 20
      CellNameMode = nmA1
      OnSelectedCell = CellSelected
      OnFormulaError = FormulaError
    end
    object Rates: TTMSFNCSpreadGrid
      Align = alClient
      Left = 0
      Top = 48
      Width = 804
      Height = 568
      ColumnCount = 6
      RowCount = 20
      CellNameMode = nmA1
      OnSelectedCell = CellSelected
      OnFormulaError = FormulaError
    end
  end
end
