inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SpreadGrid'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Grids and spreadsheets'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Spreadsheet'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A spreadsheet grid with formulas, named cells and ranges, and file import'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ViewCaption: TTMSFNCHTMLText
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
      Text = '<b>View</b>'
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
      Text = 'Show formulas'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NameModeCheck: TTMSFNCCheckBox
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
      Text = 'R1C1 cell names (else A1)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ExamplesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 106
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
      Text = '<b>Examples</b>'
    end
    object NamesButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Named cells'
      OnClick = NamesButtonClick
    end
    object RangesButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 170
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Ranges over 100 rows'
      OnClick = RangesButtonClick
    end
    object FileButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 210
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Load spread.csv'
      OnClick = FileButtonClick
    end
    object ClearButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 250
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Clear'
      OnClick = ClearButtonClick
    end
    object FunctionsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 286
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
      Text = 'Two custom functions work in any formula: BFS(x) doubles x, SELECT() gives 125.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FormulaBar: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 8
      Width = 752
      Height = 28
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Select a cell to see its value or formula'
    end
    object Sheet: TTMSFNCSpreadGrid
      Align = alClient
      Left = 16
      Top = 40
      Width = 752
      Height = 544
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 16
      FloatFormat = '%.2f'
      ScrollMode = scmItemScrolling
      OnCellEditValidateData = SheetCellEditValidateData
      OnSelectCell = SheetSelectCell
      OnFormulaError = SheetFormulaError
      OnIsCustomFunction = SheetIsCustomFunction
      OnCalcCustomFunction = SheetCalcCustomFunction
    end
  end
end
