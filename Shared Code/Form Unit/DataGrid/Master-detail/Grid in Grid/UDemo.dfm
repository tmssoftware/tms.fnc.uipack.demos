inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Grid in Grid'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Master-detail'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Grid in Grid'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Expand a row to see a complete grid inside the cell, next to HTML text and check boxes'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object RowsCaption: TTMSFNCHTMLText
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
      Text = '<b>Rows</b>'
    end
    object RowsNote: TTMSFNCHTMLText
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
      Text = 'Each row expands with its node icon or its button.'
    end
    object ExpandButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Expand all'
      OnClick = ExpandButtonClick
    end
    object CollapseButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 124
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Collapse all'
      OnClick = CollapseButtonClick
    end
    object PdfCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 170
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
      Top = 194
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
      Top = 230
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
      BitmapContainer = BitmapContainer
      ColumnCount = 6
      FixedColumnCount = 1
      FixedRowCount = 1
      Options.Column.Stretching.Enabled = True
      Options.Column.Stretching.Index = 1
      Options.Column.Stretching.Mode = gstmIndex
      OnGetCellProperties = GridGetCellProperties
      OnGetCellLayout = GridGetCellLayout
      OnCellCheckBoxChange = GridCellCheckBoxChange
    end
  end
  object BitmapContainer: TTMSFNCBitmapContainer
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    Visible = True
    Items = <
      item
        Bitmap.Data = {
          1054544D53464E435356474269746D6170F80200003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F73766722200D0A78
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B222077696474683D22333222206865696768743D22333222
          2076696577426F783D22302030200D0A3332200D0A3332223E3C646566733E3C
          7374796C653E2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66
          696C6C3A236661666166613B7D2E636C732D337B66696C6C3A75726C28234E65
          775F5061747465726E5F5377617463685F32293B7D2E636C732D347B66696C6C
          3A233361336133383B7D3C2F7374796C653E3C7061747465726E200D0A69643D
          224E65775F5061747465726E5F5377617463685F322220646174612D6E616D65
          3D224E6577205061747465726E205377617463682032222077696474683D2236
          3822200D0A6865696768743D22363822207061747465726E556E6974733D2275
          73657253706163654F6E557365222076696577426F783D223020302036382036
          38223E3C72656374200D0A636C6173733D22636C732D31222077696474683D22
          363822206865696768743D223638222F3E3C7265637420636C6173733D22636C
          732D32222077696474683D22363822200D0A6865696768743D223638222F3E3C
          2F7061747465726E3E3C2F646566733E3C7469746C653E46696C7465723C2F74
          69746C653E203C672069643D2249636F6E223E3C706F6C79676F6E200D0A636C
          6173733D22636C732D332220706F696E74733D22312E3520362031322E352031
          352031322E352033302E352031382E352033302E352031382E35203135203239
          2E3520362032392E3520312E35200D0A312E3520312E3520312E352036222F3E
          3C7061746820636C6173733D22636C732D3422200D0A643D224D31392C333148
          31325631352E32346C2D31312D39563148333056362E32346C2D31312C395A6D
          2D362D3168355631342E37366C31312D395632483256352E37366C31312C395A
          222F3E3C2F673E3C2F7376673E}
        Name = 'filter.svg'
        Tag = 0
      end
      item
        Bitmap.Data = {
          1054544D53464E435356474269746D6170B20300003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F73766722200D0A78
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B222077696474683D22333222206865696768743D22333222
          2076696577426F783D22302030200D0A3332200D0A3332223E3C646566733E3C
          7374796C653E2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66
          696C6C3A236137346162303B7D2E636C732D337B66696C6C3A75726C28234E65
          775F5061747465726E5F5377617463685F37293B7D2E636C732D347B66696C6C
          3A233165386263643B7D2E636C732D357B66696C6C3A233361336133383B7D3C
          2F7374796C653E3C7061747465726E200D0A69643D224E65775F506174746572
          6E5F5377617463685F372220646174612D6E616D653D224E6577205061747465
          726E205377617463682037222077696474683D22363822200D0A686569676874
          3D22363822207061747465726E556E6974733D227573657253706163654F6E55
          7365222076696577426F783D22302030203638203638223E3C72656374200D0A
          636C6173733D22636C732D31222077696474683D22363822206865696768743D
          223638222F3E3C7265637420636C6173733D22636C732D32222077696474683D
          22363822200D0A6865696768743D223638222F3E3C2F7061747465726E3E3C2F
          646566733E3C7469746C653E536F72742D415A3C2F7469746C653E203C672069
          643D2249636F6E223E3C70617468200D0A636C6173733D22636C732D33222064
          3D224D322C32392E36346C372D31305632304833563138683976312E34344C35
          2C32392E33365632396837763248325A222F3E3C70617468200D0A636C617373
          3D22636C732D3422200D0A643D224D352E372C31312C342E35322C313548312E
          39334C362E33332C3148392E35344C31342C3135682D322E376C2D312E32342D
          345A4D392E36342C392E31312C382E35362C352E3636632D2E32372D2E38352D
          2E34392D312E382D2E36392D322E36316830632D2E322E38312D2E342C312E37
          382D2E36352C322E36314C362E31312C392E31315A222F3E3C706F6C79676F6E
          200D0A636C6173733D22636C732D352220706F696E74733D2232332032352E31
          32203233203620323220362032322032352E31322031362E34342031392E3536
          2031352E35362032302E34342032322E35200D0A32372E33382032392E343420
          32302E34342032382E35362031392E35362032332032352E3132222F3E3C2F67
          3E3C2F7376673E}
        Name = 'sort.svg'
        Tag = 0
      end>
  end
  object PDFIO: TTMSFNCDataGridPDFIO
    Left = 440
    Top = 648
    DataGrid = Grid
  end
end
