inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Visual Grouping'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Basics'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Visual Grouping'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Drag a column header onto the group bar to group on it; the bar has its own Collapse, Expand and Ungroup buttons'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object GroupsCaption: TTMSFNCHTMLText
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
      Text = '<b>Groups</b>'
    end
    object GroupsNote: TTMSFNCHTMLText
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
      Text = 'Drag a column header onto the bar above the grid to group on it, or drag a group off the bar.'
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
    object GridCaption: TTMSFNCHTMLText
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
      Text = '<b>Grid</b>'
    end
    object SortCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Sort on a header click'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FilterCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 222
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Filter buttons in the header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PdfCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 264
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
      Top = 288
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
      Top = 324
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
      Options.Calculations.IncludeHiddenRows = False
      Options.Column.Stretching.Enabled = True
      Options.Column.Stretching.Index = 3
      Options.Filtering.Enabled = True
      Options.Filtering.MultiColumn = True
      Options.Grouping.HideColumns = True
      Options.Lookup.Enabled = True
      Options.Mouse.ColumnAutoSizeOnDblClick = True
      Options.Mouse.FixedColumnSizing = True
      Options.Mouse.TouchScrolling = True
      Options.Sorting.Enabled = True
      Header.Visible = True
      Header.Bar.Visible = True
      Header.Bar.Size = 35
      Options.Mouse.ColumnDragging = True
      OnAfterApplyFilter = GridAfterApplyFilter
      OnAfterCloseInplaceEditor = GridAfterCloseInplaceEditor
      OnCanEditCell = GridCanEditCell
      OnGetCellFormatting = GridGetCellFormatting
      OnGetCustomGroup = GridGetCustomGroup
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
          1054544D53464E435356474269746D61707D0300003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F73766722200D0A78
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B222077696474683D2231303022206865696768743D223130
          3022200D0A7072657365727665417370656374526174696F3D22784D6964594D
          6964206D656574222076696577426F783D223020302031303020313030222073
          74796C653D222D6D732D7472616E73666F726D3A200D0A726F74617465283336
          30646567293B202D7765626B69742D7472616E73666F726D3A20726F74617465
          28333630646567293B207472616E73666F726D3A200D0A726F74617465283336
          30646567293B223E3C706174682066696C6C2D72756C653D226576656E6F6464
          2220636C69702D72756C653D226576656E6F6464222066696C6C3D2223463239
          43314622200D0A643D224D3830203130304C353620304834344C323020313030
          6831336C31372D37332E3931344C3637203130307A222F3E3C70617468206669
          6C6C2D72756C653D226576656E6F646422200D0A636C69702D72756C653D2265
          76656E6F6464222066696C6C3D22234543463046312220643D224D3020313068
          31303076363248305631307A222F3E3C70617468200D0A636C69702D72756C65
          3D226576656E6F646422207374726F6B653D222345363443334322207374726F
          6B652D77696474683D223422207374726F6B652D6C696E656361703D22726F75
          6E6422200D0A7374726F6B652D6C696E656A6F696E3D22726F756E6422207374
          726F6B652D6D697465726C696D69743D2231302220643D224D31302036316C31
          332E3032342D31332E3032344C3239200D0A35336C31362E3938382D31362E30
          31324C35352034366C31352D31356C3520356C31352D3135222066696C6C3D22
          6E6F6E65222F3E3C7061746820643D224D37332E3238200D0A37324836302E35
          366C2E343620326831322E37347A6D2D34372E303420326831322E37346C2E34
          362D324832362E37327A222066696C6C2D72756C653D226576656E6F64642220
          0D0A636C69702D72756C653D226576656E6F6464222066696C6C3D2223453537
          453235222F3E3C7265637420783D22302220793D2230222077696474683D2231
          303022206865696768743D2231303022200D0A66696C6C3D227267626128302C
          20302C20302C203029222F3E3C2F7376673E}
        Name = 'graph.svg'
        Tag = 0
      end
      item
        Bitmap.Data = {
          1054544D53464E435356474269746D6170410600003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F73766722200D0A78
          6D6C6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F3139
          39392F786C696E6B222077696474683D2231303222206865696768743D223130
          3222200D0A7072657365727665417370656374526174696F3D22784D6964594D
          6964206D656574222076696577426F783D223020302031303220313032222073
          74796C653D222D6D732D7472616E73666F726D3A200D0A726F74617465283336
          30646567293B202D7765626B69742D7472616E73666F726D3A20726F74617465
          28333630646567293B207472616E73666F726D3A200D0A726F74617465283336
          30646567293B223E3C636972636C65206F7061636974793D222E313522206378
          3D223530222063793D2235322220723D22353022200D0A66696C6C3D22233030
          30222F3E3C636972636C652066696C6C3D2223334239374433222063783D2235
          32222063793D2235302220723D223530222F3E3C706174682066696C6C3D2223
          66666622200D0A643D224D35322031306332322E30393120302034302031372E
          3930392034302034305337342E3039312039302035322039305331322037322E
          3039312031322035307331372E3930392D3430200D0A34302D34307A222F3E3C
          706174682066696C6C2D72756C653D226576656E6F64642220636C69702D7275
          6C653D226576656E6F6464222066696C6C3D22233642433846322220643D224D
          3532200D0A32306331362E35363920302033302031332E343331203330203330
          63302031362E3536382D31332E3433312033302D3330203330632D31362E3536
          39200D0A302D33302D31332E3433322D33302D333063302D31362E3536392031
          332E3433312D33302033302D33307A222F3E3C706174682066696C6C3D222366
          66662220643D224D35322033306331312E303436200D0A3020323020382E3935
          35203230203230732D382E3935342032302D3230203230732D32302D382E3935
          352D32302D323073382E3935342D32302032302D32307A222F3E3C7061746820
          0D0A66696C6C2D72756C653D226576656E6F64642220636C69702D72756C653D
          226576656E6F6464222066696C6C3D22234536344333432220643D224D353220
          343063352E3532332030203130200D0A342E343737203130203130633020352E
          3532322D342E3437372031302D3130203130732D31302D342E3437382D31302D
          313063302D352E35323320342E3437372D3130200D0A31302D31307A222F3E3C
          706174682066696C6C2D72756C653D226576656E6F64642220636C69702D7275
          6C653D226576656E6F6464222066696C6C3D22234630433431392220643D224D
          3839200D0A37344837366C31332031336831334C38392037347A222F3E3C7061
          74682066696C6C2D72756C653D226576656E6F64642220636C69702D72756C65
          3D226576656E6F646422200D0A66696C6C3D22234632394331462220643D224D
          3839203130305638374C37362037347631336C31332031337A222F3E3C706174
          682066696C6C2D72756C653D226576656E6F646422200D0A636C69702D72756C
          653D226576656E6F6464222066696C6C3D22234630433431392220643D224D38
          392037344837366C31332031336831334C38392037347A222F3E3C7061746820
          0D0A6F7061636974793D222E31352220643D224D35302E3433392034382E3433
          394C31352E3132312038332E3735376135302E3531332035302E353133203020
          30203020322E303937200D0A322E3134354C35322E35362035302E353661312E
          3520312E352030203120302D322E3132312D322E3132317A222066696C6C3D22
          23303030222F3E3C706174682066696C6C3D222345353745323522200D0A643D
          224D39302E3336332038392E383936632D2E33383420302D2E3736392D2E3134
          362D312E3036322D2E3433394C35302E3933392035312E30363161312E353031
          20312E353031203020302031200D0A322E3132332D322E3132316C33382E3336
          332033382E33393561312E35303120312E3530312030203020312D312E303632
          20322E3536317A222F3E3C7265637420783D22302220793D223022200D0A7769
          6474683D2231303222206865696768743D22313032222066696C6C3D22726762
          6128302C20302C20302C203029222F3E3C2F7376673E}
        Name = 'goal.svg'
        Tag = 0
      end>
  end
  object PDFIO: TTMSFNCDataGridPDFIO
    Left = 440
    Top = 648
    DataGrid = Grid
  end
end
