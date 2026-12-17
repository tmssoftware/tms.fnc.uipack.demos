inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - NavigationPanel'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'NavigationPanel'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Pick an entry to show a grid, tree view or image; collapse the panel to its compact mode'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object LookCaption: TTMSFNCHTMLText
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
      Text = '<b>Look</b>'
    end
    object ModernRadio: TTMSFNCRadioButton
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
      GroupName = 'Look'
      Text = 'Modern: pill shaped items'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClassicRadio: TTMSFNCRadioButton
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
      GroupName = 'Look'
      Text = 'Classic'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PanelCaption: TTMSFNCHTMLText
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
      Text = '<b>Panel</b>'
    end
    object CompactCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Compact mode'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LogoCheck: TTMSFNCCheckBox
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
      Text = 'Logo of the theme in the header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PanelNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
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
      Text = 'In compact mode a click on an item opens the panel again. Each entry has an Appearance and a Settings section below its items.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object NavigationPanel: TTMSFNCNavigationPanel
      Align = alLeft
      Left = 16
      Top = 16
      Width = 280
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      ParentDoubleBuffered = False
      DoubleBuffered = True
      BitmapContainer = Images
      ItemsAppearance.Font.Charset = DEFAULT_CHARSET
      ItemsAppearance.Font.Height = -11
      ItemsAppearance.Font.Style = []
      ItemsAppearance.ActiveFont.Charset = DEFAULT_CHARSET
      ItemsAppearance.ActiveFont.Height = -11
      ItemsAppearance.ActiveFont.Style = []
      ItemsAppearance.HoverFont.Charset = DEFAULT_CHARSET
      ItemsAppearance.HoverFont.Height = -11
      ItemsAppearance.HoverFont.Style = []
      ItemsAppearance.DownFont.Charset = DEFAULT_CHARSET
      ItemsAppearance.DownFont.Height = -11
      ItemsAppearance.DownFont.Style = []
      ItemsAppearance.DisabledFont.Charset = DEFAULT_CHARSET
      ItemsAppearance.DisabledFont.Height = -11
      ItemsAppearance.DisabledFont.Style = []
      ItemsAppearance.BadgeFont.Charset = DEFAULT_CHARSET
      ItemsAppearance.BadgeFont.Height = -11
      ItemsAppearance.BadgeFont.Style = [fsBold]
      Panels = <>
      OnItemClick = NavigationPanelItemClick
      OnCompactItemClick = NavigationPanelCompactItemClick
      OldWidth = 0s
    end
    object GridPage: TTMSFNCPanel
      Align = alClient
      Left = 16
      Top = 16
      Width = 440
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Header.Visible = False
      object Grid: TTMSFNCDataGrid
        AlignWithMargins = True
        Left = 5
        Top = 5
        Width = 485
        Height = 481
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabOrder = 0
        CellAppearance.BandLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.BandLayout.Font.Height = -11
        CellAppearance.BandLayout.Font.Style = []
        CellAppearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.FixedLayout.Font.Height = -11
        CellAppearance.FixedLayout.Font.Style = []
        CellAppearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.FixedSelectedLayout.Font.Height = -11
        CellAppearance.FixedSelectedLayout.Font.Style = []
        CellAppearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.FocusedLayout.Font.Height = -11
        CellAppearance.FocusedLayout.Font.Style = []
        CellAppearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.GroupLayout.Font.Height = -11
        CellAppearance.GroupLayout.Font.Style = []
        CellAppearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.NormalLayout.Font.Height = -11
        CellAppearance.NormalLayout.Font.Style = []
        CellAppearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.SelectedLayout.Font.Height = -11
        CellAppearance.SelectedLayout.Font.Style = []
        CellAppearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
        CellAppearance.SummaryLayout.Font.Height = -11
        CellAppearance.SummaryLayout.Font.Style = []
        Icons.ExpandIcon.Data = {
          1054544D53464E435356474269746D6170080200003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220776964
          74683D22333222206865696768743D223332222076696577426F783D22302030
          203332200D0A3332223E3C646566733E3C7374796C653E2E636C732D317B6669
          6C6C3A2330303030303B7D3C2F7374796C653E3C2F646566733E3C7469746C65
          3E506C75733C2F7469746C653E203C67200D0A69643D2249636F6E223E3C7265
          637420636C6173733D22636C732D312220783D22372220793D22313522207769
          6474683D22313822206865696768743D2231222F3E3C72656374200D0A636C61
          73733D22636C732D312220783D2231352220793D2237222077696474683D2231
          22206865696768743D223138222F3E3C7265637420636C6173733D22636C732D
          312220783D223122200D0A793D2231222077696474683D223122206865696768
          743D223330222F3E3C7265637420636C6173733D22636C732D312220783D2231
          2220793D2231222077696474683D22333022200D0A6865696768743D2231222F
          3E3C7265637420636C6173733D22636C732D312220783D2233302220793D2231
          222077696474683D223122206865696768743D223330222F3E3C72656374200D
          0A636C6173733D22636C732D312220783D22312220793D223330222077696474
          683D22333022206865696768743D2231222F3E3C2F673E3C2F7376673E}
        Icons.CollapseIcon.Data = {
          1054544D53464E435356474269746D6170CE0100003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220776964
          74683D22333222206865696768743D223332222076696577426F783D22302030
          203332200D0A3332223E3C646566733E3C7374796C653E2E636C732D317B6669
          6C6C3A2330303030303B7D3C2F7374796C653E3C2F646566733E3C7469746C65
          3E506C75733C2F7469746C653E203C67200D0A69643D2249636F6E223E3C7265
          637420636C6173733D22636C732D312220783D22372220793D22313522207769
          6474683D22313822206865696768743D2231222F3E3C7265637420636C617373
          3D22636C732D312220783D223122200D0A793D2231222077696474683D223122
          206865696768743D223330222F3E3C7265637420636C6173733D22636C732D31
          2220783D22312220793D2231222077696474683D22333022200D0A6865696768
          743D2231222F3E3C7265637420636C6173733D22636C732D312220783D223330
          2220793D2231222077696474683D223122206865696768743D223330222F3E3C
          72656374200D0A636C6173733D22636C732D312220783D22312220793D223330
          222077696474683D22333022206865696768743D2231222F3E3C2F673E3C2F73
          76673E}
        Icons.FilterIcon.Data = {
          1054544D53464E435356474269746D6170E30200003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B222077696474683D22333222206865696768743D223332222076
          696577426F783D22302030203332203332223E3C646566733E3C7374796C653E
          2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66696C6C3A2366
          61666166613B7D2E636C732D337B66696C6C3A75726C28234E65775F50617474
          65726E5F5377617463685F32293B7D2E636C732D347B66696C6C3A2333613361
          33383B7D3C2F7374796C653E3C7061747465726E2069643D224E65775F506174
          7465726E5F5377617463685F322220646174612D6E616D653D224E6577205061
          747465726E205377617463682032222077696474683D22363822206865696768
          743D22363822207061747465726E556E6974733D227573657253706163654F6E
          557365222076696577426F783D22302030203638203638223E3C726563742063
          6C6173733D22636C732D31222077696474683D22363822206865696768743D22
          3638222F3E3C7265637420636C6173733D22636C732D32222077696474683D22
          363822206865696768743D223638222F3E3C2F7061747465726E3E3C2F646566
          733E3C7469746C653E46696C7465723C2F7469746C653E3C672069643D224963
          6F6E223E3C706F6C79676F6E20636C6173733D22636C732D332220706F696E74
          733D22312E3520362031322E352031352031322E352033302E352031382E3520
          33302E352031382E352031352032392E3520362032392E3520312E3520312E35
          20312E3520312E352036222F3E3C7061746820636C6173733D22636C732D3422
          20643D224D31392C33314831325631352E32346C2D31312D3956314833305636
          2E32346C2D31312C395A6D2D362D3168355631342E37366C31312D3956324832
          56352E37366C31312C395A222F3E3C2F673E3C2F7376673E}
        Icons.FilterActiveIcon.Data = {
          1054544D53464E435356474269746D6170E30200003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B222077696474683D22333222206865696768743D223332222076
          696577426F783D22302030203332203332223E3C646566733E3C7374796C653E
          2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66696C6C3A2334
          36383242343B7D2E636C732D337B66696C6C3A75726C28234E65775F50617474
          65726E5F5377617463685F32293B7D2E636C732D347B66696C6C3A2333613361
          33383B7D3C2F7374796C653E3C7061747465726E2069643D224E65775F506174
          7465726E5F5377617463685F322220646174612D6E616D653D224E6577205061
          747465726E205377617463682032222077696474683D22363822206865696768
          743D22363822207061747465726E556E6974733D227573657253706163654F6E
          557365222076696577426F783D22302030203638203638223E3C726563742063
          6C6173733D22636C732D31222077696474683D22363822206865696768743D22
          3638222F3E3C7265637420636C6173733D22636C732D32222077696474683D22
          363822206865696768743D223638222F3E3C2F7061747465726E3E3C2F646566
          733E3C7469746C653E46696C7465723C2F7469746C653E3C672069643D224963
          6F6E223E3C706F6C79676F6E20636C6173733D22636C732D332220706F696E74
          733D22312E3520362031322E352031352031322E352033302E352031382E3520
          33302E352031382E352031352032392E3520362032392E3520312E3520312E35
          20312E3520312E352036222F3E3C7061746820636C6173733D22636C732D3422
          20643D224D31392C33314831325631352E32346C2D31312D3956314833305636
          2E32346C2D31312C395A6D2D362D3168355631342E37366C31312D3956324832
          56352E37366C31312C395A222F3E3C2F673E3C2F7376673E}
        Icons.FilterTypeIcon.Data = {
          1054544D53464E435356474269746D6170CB0700003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B222077696474683D22333222206865696768743D223332222076
          696577426F783D22302030203332203332223E3C646566733E3C7374796C653E
          2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66696C6C3A2337
          39373737343B7D2E636C732D337B66696C6C3A236661666166613B7D2E636C73
          2D347B66696C6C3A233361336133383B7D2E636C732D357B66696C6C3A75726C
          28234E65775F5061747465726E5F5377617463685F34293B7D3C2F7374796C65
          3E3C7061747465726E2069643D224E65775F5061747465726E5F537761746368
          5F342220646174612D6E616D653D224E6577205061747465726E205377617463
          682034222077696474683D22363822206865696768743D223638222070617474
          65726E556E6974733D227573657253706163654F6E557365222076696577426F
          783D22302030203638203638223E3C7265637420636C6173733D22636C732D31
          222077696474683D22363822206865696768743D223638222F3E3C7265637420
          636C6173733D22636C732D32222077696474683D22363822206865696768743D
          223638222F3E3C2F7061747465726E3E3C2F646566733E3C7469746C653E5465
          78742D46696C7465723C2F7469746C653E3C672069643D224D61736B223E3C70
          6F6C79676F6E20636C6173733D22636C732D332220706F696E74733D2232352E
          35203920313920322E3520313920392032352E352039222F3E3C706174682063
          6C6173733D22636C732D332220643D224D31382C313056324836563330483231
          5632362E31384C31392E38342C323548385632344831382E38356C2D322D3248
          3856323168385631394838563138683856313648385631354832347631683256
          31305A4D382C396838763148385A6D302C3456313248323476315A222F3E3C70
          6F6C79676F6E20636C6173733D22636C732D342220706F696E74733D22352031
          2035203331203620333120323120333120323120333020362033302036203220
          313820322031382E352032203139203220313920322E352032352E3520392032
          36203920323620392E3520323620313020323620313620323720313620323720
          392E372032372039203139203120352031222F3E3C706F6C79676F6E20636C61
          73733D22636C732D342220706F696E74733D22323620313020323620392E3520
          323620392032352E352039203139203920313920322E3520313920322031382E
          3520322031382032203138203130203236203130222F3E3C7265637420636C61
          73733D22636C732D332220783D22382220793D2239222077696474683D223822
          206865696768743D2231222F3E3C7265637420636C6173733D22636C732D3522
          20783D22382220793D2239222077696474683D223822206865696768743D2231
          222F3E3C7265637420636C6173733D22636C732D332220783D22382220793D22
          3132222077696474683D22313622206865696768743D2231222F3E3C72656374
          20636C6173733D22636C732D352220783D22382220793D223132222077696474
          683D22313622206865696768743D2231222F3E3C706F6C79676F6E20636C6173
          733D22636C732D332220706F696E74733D223820313520382031362031362031
          362032342031362032342031352038203135222F3E3C706F6C79676F6E20636C
          6173733D22636C732D352220706F696E74733D22382031352038203136203136
          2031362032342031362032342031352038203135222F3E3C7265637420636C61
          73733D22636C732D332220783D22382220793D223138222077696474683D2238
          22206865696768743D2231222F3E3C7265637420636C6173733D22636C732D35
          2220783D22382220793D223138222077696474683D223822206865696768743D
          2231222F3E3C706F6C79676F6E20636C6173733D22636C732D332220706F696E
          74733D22382032322031362E38372032322031362032312E3132203136203231
          20382032312038203232222F3E3C706F6C79676F6E20636C6173733D22636C73
          2D352220706F696E74733D22382032322031362E38372032322031362032312E
          313220313620323120382032312038203232222F3E3C706F6C79676F6E20636C
          6173733D22636C732D332220706F696E74733D22382032352031392E38342032
          352031382E383520323420382032342038203235222F3E3C706F6C79676F6E20
          636C6173733D22636C732D352220706F696E74733D22382032352031392E3834
          2032352031382E383520323420382032342038203235222F3E3C2F673E3C6720
          69643D224F7665726C6179223E3C706F6C79676F6E20636C6173733D22636C73
          2D332220706F696E74733D2233312E352031372E352031372E352031372E3520
          31372E352032302E352032322E352032352E35362032322E352033312E352032
          362E352033312E352032362E352032352E35362033312E352032302E35203331
          2E352031372E35222F3E3C7061746820636C6173733D22636C732D342220643D
          224D32372C33324832325632352E37376C2D352D352E30365631374833327633
          2E37316C2D352C352E30365A6D2D342D3168335632352E33366C352D352E3037
          56313848313876322E32396C352C352E30375A222F3E3C2F673E3C2F7376673E}
        Icons.SortAscendingIcon.Data = {
          1054544D53464E435356474269746D6170990300003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B222077696474683D22333222206865696768743D223332222076
          696577426F783D22302030203332203332223E3C646566733E3C7374796C653E
          2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66696C6C3A2361
          37346162303B7D2E636C732D337B66696C6C3A75726C28234E65775F50617474
          65726E5F5377617463685F37293B7D2E636C732D347B66696C6C3A2331653862
          63643B7D2E636C732D357B66696C6C3A233361336133383B7D3C2F7374796C65
          3E3C7061747465726E2069643D224E65775F5061747465726E5F537761746368
          5F372220646174612D6E616D653D224E6577205061747465726E205377617463
          682037222077696474683D22363822206865696768743D223638222070617474
          65726E556E6974733D227573657253706163654F6E557365222076696577426F
          783D22302030203638203638223E3C7265637420636C6173733D22636C732D31
          222077696474683D22363822206865696768743D223638222F3E3C7265637420
          636C6173733D22636C732D32222077696474683D22363822206865696768743D
          223638222F3E3C2F7061747465726E3E3C2F646566733E3C7469746C653E536F
          72742D415A3C2F7469746C653E3C672069643D2249636F6E223E3C7061746820
          636C6173733D22636C732D332220643D224D322C32392E36346C372D31305632
          304833563138683976312E34344C352C32392E33365632396837763248325A22
          2F3E3C7061746820636C6173733D22636C732D342220643D224D352E372C3131
          2C342E35322C313548312E39334C362E33332C3148392E35344C31342C313568
          2D322E376C2D312E32342D345A4D392E36342C392E31312C382E35362C352E36
          36632D2E32372D2E38352D2E34392D312E382D2E36392D322E36316830632D2E
          322E38312D2E342C312E37382D2E36352C322E36314C362E31312C392E31315A
          222F3E3C706F6C79676F6E20636C6173733D22636C732D352220706F696E7473
          3D2232332032352E3132203233203620323220362032322032352E3132203136
          2E34342031392E35362031352E35362032302E34342032322E352032372E3338
          2032392E34342032302E34342032382E35362031392E35362032332032352E31
          32222F3E3C2F673E3C2F7376673E}
        Icons.SortDescendingIcon.Data = {
          1054544D53464E435356474269746D6170990300003C73766720786D6C6E733D
          22687474703A2F2F7777772E77332E6F72672F323030302F7376672220786D6C
          6E733A786C696E6B3D22687474703A2F2F7777772E77332E6F72672F31393939
          2F786C696E6B222077696474683D22333222206865696768743D223332222076
          696577426F783D22302030203332203332223E3C646566733E3C7374796C653E
          2E636C732D317B66696C6C3A6E6F6E653B7D2E636C732D327B66696C6C3A2361
          37346162303B7D2E636C732D337B66696C6C3A75726C28234E65775F50617474
          65726E5F5377617463685F37293B7D2E636C732D347B66696C6C3A2331653862
          63643B7D2E636C732D357B66696C6C3A233361336133383B7D3C2F7374796C65
          3E3C7061747465726E2069643D224E65775F5061747465726E5F537761746368
          5F372220646174612D6E616D653D224E6577205061747465726E205377617463
          682037222077696474683D22363822206865696768743D223638222070617474
          65726E556E6974733D227573657253706163654F6E557365222076696577426F
          783D22302030203638203638223E3C7265637420636C6173733D22636C732D31
          222077696474683D22363822206865696768743D223638222F3E3C7265637420
          636C6173733D22636C732D32222077696474683D22363822206865696768743D
          223638222F3E3C2F7061747465726E3E3C2F646566733E3C7469746C653E536F
          72742D5A413C2F7469746C653E3C672069643D2249636F6E223E3C7061746820
          636C6173733D22636C732D332220643D224D322C31322E36346C372D31305633
          48335631683956322E34344C352C31322E33365631326837763248325A222F3E
          3C7061746820636C6173733D22636C732D342220643D224D352E372C32372C34
          2E35322C333148312E39336C342E342D313448392E35344C31342C3331682D32
          2E376C2D312E32342D345A6D332E39342D312E39334C382E35362C32312E3636
          632D2E32372D2E38352D2E34392D312E382D2E36392D322E36316830632D2E32
          2E38312D2E342C312E37382D2E36352C322E36314C362E31312C32352E31315A
          222F3E3C706F6C79676F6E20636C6173733D22636C732D352220706F696E7473
          3D2232332032352E3132203233203620323220362032322032352E3132203136
          2E34342031392E35362031352E35362032302E34342032322E352032372E3338
          2032392E34342032302E34342032382E35362031392E35362032332032352E31
          32222F3E3C2F673E3C2F7376673E}
        ColumnCount = 5
        Columns = <
          item
            Appearance.BandLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.BandLayout.Font.Color = clWindowText
            Appearance.BandLayout.Font.Height = -11
            Appearance.BandLayout.Font.Name = 'Segoe UI'
            Appearance.BandLayout.Font.Style = []
            Appearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedLayout.Font.Color = clWindowText
            Appearance.FixedLayout.Font.Height = -11
            Appearance.FixedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedLayout.Font.Style = []
            Appearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedSelectedLayout.Font.Color = clWindowText
            Appearance.FixedSelectedLayout.Font.Height = -11
            Appearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedSelectedLayout.Font.Style = []
            Appearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FocusedLayout.Font.Color = clWindowText
            Appearance.FocusedLayout.Font.Height = -11
            Appearance.FocusedLayout.Font.Name = 'Segoe UI'
            Appearance.FocusedLayout.Font.Style = []
            Appearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.GroupLayout.Font.Color = clWindowText
            Appearance.GroupLayout.Font.Height = -11
            Appearance.GroupLayout.Font.Name = 'Segoe UI'
            Appearance.GroupLayout.Font.Style = []
            Appearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.NormalLayout.Font.Color = clWindowText
            Appearance.NormalLayout.Font.Height = -11
            Appearance.NormalLayout.Font.Name = 'Segoe UI'
            Appearance.NormalLayout.Font.Style = []
            Appearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SelectedLayout.Font.Color = clWindowText
            Appearance.SelectedLayout.Font.Height = -11
            Appearance.SelectedLayout.Font.Name = 'Segoe UI'
            Appearance.SelectedLayout.Font.Style = []
            Appearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SummaryLayout.Font.Color = clWindowText
            Appearance.SummaryLayout.Font.Height = -11
            Appearance.SummaryLayout.Font.Name = 'Segoe UI'
            Appearance.SummaryLayout.Font.Style = []
            Width = 68.000000000000000000
          end
          item
            Appearance.BandLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.BandLayout.Font.Color = clWindowText
            Appearance.BandLayout.Font.Height = -11
            Appearance.BandLayout.Font.Name = 'Segoe UI'
            Appearance.BandLayout.Font.Style = []
            Appearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedLayout.Font.Color = clWindowText
            Appearance.FixedLayout.Font.Height = -11
            Appearance.FixedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedLayout.Font.Style = []
            Appearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedSelectedLayout.Font.Color = clWindowText
            Appearance.FixedSelectedLayout.Font.Height = -11
            Appearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedSelectedLayout.Font.Style = []
            Appearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FocusedLayout.Font.Color = clWindowText
            Appearance.FocusedLayout.Font.Height = -11
            Appearance.FocusedLayout.Font.Name = 'Segoe UI'
            Appearance.FocusedLayout.Font.Style = []
            Appearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.GroupLayout.Font.Color = clWindowText
            Appearance.GroupLayout.Font.Height = -11
            Appearance.GroupLayout.Font.Name = 'Segoe UI'
            Appearance.GroupLayout.Font.Style = []
            Appearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.NormalLayout.Font.Color = clWindowText
            Appearance.NormalLayout.Font.Height = -11
            Appearance.NormalLayout.Font.Name = 'Segoe UI'
            Appearance.NormalLayout.Font.Style = []
            Appearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SelectedLayout.Font.Color = clWindowText
            Appearance.SelectedLayout.Font.Height = -11
            Appearance.SelectedLayout.Font.Name = 'Segoe UI'
            Appearance.SelectedLayout.Font.Style = []
            Appearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SummaryLayout.Font.Color = clWindowText
            Appearance.SummaryLayout.Font.Height = -11
            Appearance.SummaryLayout.Font.Name = 'Segoe UI'
            Appearance.SummaryLayout.Font.Style = []
            Width = 68.000000000000000000
          end
          item
            Appearance.BandLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.BandLayout.Font.Color = clWindowText
            Appearance.BandLayout.Font.Height = -11
            Appearance.BandLayout.Font.Name = 'Segoe UI'
            Appearance.BandLayout.Font.Style = []
            Appearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedLayout.Font.Color = clWindowText
            Appearance.FixedLayout.Font.Height = -11
            Appearance.FixedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedLayout.Font.Style = []
            Appearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedSelectedLayout.Font.Color = clWindowText
            Appearance.FixedSelectedLayout.Font.Height = -11
            Appearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedSelectedLayout.Font.Style = []
            Appearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FocusedLayout.Font.Color = clWindowText
            Appearance.FocusedLayout.Font.Height = -11
            Appearance.FocusedLayout.Font.Name = 'Segoe UI'
            Appearance.FocusedLayout.Font.Style = []
            Appearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.GroupLayout.Font.Color = clWindowText
            Appearance.GroupLayout.Font.Height = -11
            Appearance.GroupLayout.Font.Name = 'Segoe UI'
            Appearance.GroupLayout.Font.Style = []
            Appearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.NormalLayout.Font.Color = clWindowText
            Appearance.NormalLayout.Font.Height = -11
            Appearance.NormalLayout.Font.Name = 'Segoe UI'
            Appearance.NormalLayout.Font.Style = []
            Appearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SelectedLayout.Font.Color = clWindowText
            Appearance.SelectedLayout.Font.Height = -11
            Appearance.SelectedLayout.Font.Name = 'Segoe UI'
            Appearance.SelectedLayout.Font.Style = []
            Appearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SummaryLayout.Font.Color = clWindowText
            Appearance.SummaryLayout.Font.Height = -11
            Appearance.SummaryLayout.Font.Name = 'Segoe UI'
            Appearance.SummaryLayout.Font.Style = []
            Width = 68.000000000000000000
          end
          item
            Appearance.BandLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.BandLayout.Font.Color = clWindowText
            Appearance.BandLayout.Font.Height = -11
            Appearance.BandLayout.Font.Name = 'Segoe UI'
            Appearance.BandLayout.Font.Style = []
            Appearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedLayout.Font.Color = clWindowText
            Appearance.FixedLayout.Font.Height = -11
            Appearance.FixedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedLayout.Font.Style = []
            Appearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedSelectedLayout.Font.Color = clWindowText
            Appearance.FixedSelectedLayout.Font.Height = -11
            Appearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedSelectedLayout.Font.Style = []
            Appearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FocusedLayout.Font.Color = clWindowText
            Appearance.FocusedLayout.Font.Height = -11
            Appearance.FocusedLayout.Font.Name = 'Segoe UI'
            Appearance.FocusedLayout.Font.Style = []
            Appearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.GroupLayout.Font.Color = clWindowText
            Appearance.GroupLayout.Font.Height = -11
            Appearance.GroupLayout.Font.Name = 'Segoe UI'
            Appearance.GroupLayout.Font.Style = []
            Appearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.NormalLayout.Font.Color = clWindowText
            Appearance.NormalLayout.Font.Height = -11
            Appearance.NormalLayout.Font.Name = 'Segoe UI'
            Appearance.NormalLayout.Font.Style = []
            Appearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SelectedLayout.Font.Color = clWindowText
            Appearance.SelectedLayout.Font.Height = -11
            Appearance.SelectedLayout.Font.Name = 'Segoe UI'
            Appearance.SelectedLayout.Font.Style = []
            Appearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SummaryLayout.Font.Color = clWindowText
            Appearance.SummaryLayout.Font.Height = -11
            Appearance.SummaryLayout.Font.Name = 'Segoe UI'
            Appearance.SummaryLayout.Font.Style = []
            Width = 68.000000000000000000
          end
          item
            Appearance.BandLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.BandLayout.Font.Color = clWindowText
            Appearance.BandLayout.Font.Height = -11
            Appearance.BandLayout.Font.Name = 'Segoe UI'
            Appearance.BandLayout.Font.Style = []
            Appearance.FixedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedLayout.Font.Color = clWindowText
            Appearance.FixedLayout.Font.Height = -11
            Appearance.FixedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedLayout.Font.Style = []
            Appearance.FixedSelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FixedSelectedLayout.Font.Color = clWindowText
            Appearance.FixedSelectedLayout.Font.Height = -11
            Appearance.FixedSelectedLayout.Font.Name = 'Segoe UI'
            Appearance.FixedSelectedLayout.Font.Style = []
            Appearance.FocusedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.FocusedLayout.Font.Color = clWindowText
            Appearance.FocusedLayout.Font.Height = -11
            Appearance.FocusedLayout.Font.Name = 'Segoe UI'
            Appearance.FocusedLayout.Font.Style = []
            Appearance.GroupLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.GroupLayout.Font.Color = clWindowText
            Appearance.GroupLayout.Font.Height = -11
            Appearance.GroupLayout.Font.Name = 'Segoe UI'
            Appearance.GroupLayout.Font.Style = []
            Appearance.NormalLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.NormalLayout.Font.Color = clWindowText
            Appearance.NormalLayout.Font.Height = -11
            Appearance.NormalLayout.Font.Name = 'Segoe UI'
            Appearance.NormalLayout.Font.Style = []
            Appearance.SelectedLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SelectedLayout.Font.Color = clWindowText
            Appearance.SelectedLayout.Font.Height = -11
            Appearance.SelectedLayout.Font.Name = 'Segoe UI'
            Appearance.SelectedLayout.Font.Style = []
            Appearance.SummaryLayout.Font.Charset = DEFAULT_CHARSET
            Appearance.SummaryLayout.Font.Color = clWindowText
            Appearance.SummaryLayout.Font.Height = -11
            Appearance.SummaryLayout.Font.Name = 'Segoe UI'
            Appearance.SummaryLayout.Font.Style = []
            Width = 68.000000000000000000
          end>
        FilterAppearance.Font.Charset = DEFAULT_CHARSET
        FilterAppearance.Font.Height = -11
        FilterAppearance.Font.Style = []
        Options.Mouse.ClickMargin = 0
      end
    end
    object TreePage: TTMSFNCPanel
      Align = alClient
      Left = 16
      Top = 16
      Width = 440
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Header.Visible = False
      object Tree: TTMSFNCTreeView
        AlignWithMargins = True
        Left = 5
        Top = 5
        Width = 485
        Height = 481
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabOrder = 0
        Groups = <>
        GroupsAppearance.TopSize = 50.000000000000000000
        GroupsAppearance.BottomSize = 50.000000000000000000
        GroupsAppearance.TopFont.Charset = DEFAULT_CHARSET
        GroupsAppearance.TopFont.Height = -11
        GroupsAppearance.TopFont.Style = []
        GroupsAppearance.BottomFont.Charset = DEFAULT_CHARSET
        GroupsAppearance.BottomFont.Height = -11
        GroupsAppearance.BottomFont.Style = []
        Columns = <
          item
            Name = 'Column0'
            Text = 'Model'
            Width = 100.000000000000000000
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            TopFont.Charset = DEFAULT_CHARSET
            TopFont.Color = clWindowText
            TopFont.Height = -11
            TopFont.Name = 'Tahoma'
            TopFont.Style = []
            BottomFont.Charset = DEFAULT_CHARSET
            BottomFont.Color = clWindowText
            BottomFont.Height = -11
            BottomFont.Name = 'Tahoma'
            BottomFont.Style = []
          end
          item
            Name = 'Column1'
            Text = 'Year'
            Width = 100.000000000000000000
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            TopFont.Charset = DEFAULT_CHARSET
            TopFont.Color = clWindowText
            TopFont.Height = -11
            TopFont.Name = 'Tahoma'
            TopFont.Style = []
            BottomFont.Charset = DEFAULT_CHARSET
            BottomFont.Color = clWindowText
            BottomFont.Height = -11
            BottomFont.Name = 'Tahoma'
            BottomFont.Style = []
          end
          item
            Name = 'Column2'
            Text = 'Miles'
            Width = 100.000000000000000000
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            TopFont.Charset = DEFAULT_CHARSET
            TopFont.Color = clWindowText
            TopFont.Height = -11
            TopFont.Name = 'Tahoma'
            TopFont.Style = []
            BottomFont.Charset = DEFAULT_CHARSET
            BottomFont.Color = clWindowText
            BottomFont.Height = -11
            BottomFont.Name = 'Tahoma'
            BottomFont.Style = []
          end>
        Nodes = <
          item
            Values = <
              item
                Text = 'Audi'
              end>
            Expanded = True
            Extended = True
            Tag = 0
            Nodes = <
              item
                Values = <
                  item
                    Text = 'A3'
                  end
                  item
                    Text = '2010'
                  end
                  item
                    Text = '32,300'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <>
              end
              item
                Values = <
                  item
                    Text = 'A5 series'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <
                  item
                    Values = <
                      item
                        Text = 'S5'
                      end
                      item
                        Text = '2016'
                      end
                      item
                        Text = '40,000'
                      end>
                    Expanded = True
                    Tag = 0
                    Nodes = <>
                  end
                  item
                    Values = <
                      item
                        Text = 'RS5'
                      end
                      item
                        Text = '2012'
                      end
                      item
                        Text = '15,000'
                      end>
                    Expanded = True
                    Tag = 0
                    Nodes = <>
                  end>
              end
              item
                Values = <
                  item
                    Text = 'A8'
                  end
                  item
                    Text = '2005'
                  end
                  item
                    Text = '80,000'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <>
              end>
          end
          item
            Values = <
              item
                Text = 'Mercedes'
              end>
            Expanded = True
            Extended = True
            Tag = 0
            Nodes = <
              item
                Values = <
                  item
                    Text = 'SLS'
                  end
                  item
                    Text = '2000'
                  end
                  item
                    Text = '300,000'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <>
              end
              item
                Values = <
                  item
                    Text = 'SLK'
                  end
                  item
                    Text = '2010'
                  end
                  item
                    Text = '20,000'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <>
              end
              item
                Values = <
                  item
                    Text = 'GLA'
                  end
                  item
                    Text = '2012'
                  end
                  item
                    Text = '14,500'
                  end>
                Expanded = True
                Tag = 0
                Nodes = <>
              end>
          end>
        ColumnsAppearance.TopSize = 25.000000000000000000
        ColumnsAppearance.BottomSize = 25.000000000000000000
        ColumnsAppearance.TopFont.Charset = DEFAULT_CHARSET
        ColumnsAppearance.TopFont.Height = -11
        ColumnsAppearance.TopFont.Style = []
        ColumnsAppearance.BottomFont.Charset = DEFAULT_CHARSET
        ColumnsAppearance.BottomFont.Height = -11
        ColumnsAppearance.BottomFont.Style = []
        NodesAppearance.ExpandWidth = 15.000000000000000000
        NodesAppearance.ExpandHeight = 15.000000000000000000
        NodesAppearance.LevelIndent = 20.000000000000000000
        NodesAppearance.FixedHeight = 25.000000000000000000
        NodesAppearance.VariableMinimumHeight = 25.000000000000000000
        NodesAppearance.Font.Charset = DEFAULT_CHARSET
        NodesAppearance.Font.Height = -11
        NodesAppearance.Font.Style = []
        NodesAppearance.TitleFont.Charset = DEFAULT_CHARSET
        NodesAppearance.TitleFont.Height = -11
        NodesAppearance.TitleFont.Style = []
        NodesAppearance.ExtendedFont.Charset = DEFAULT_CHARSET
        NodesAppearance.ExtendedFont.Height = -11
        NodesAppearance.ExtendedFont.Style = []
        NodesAppearance.ExpandNodeIcon.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D494844520000000B0000
          000B080200000026CEE071000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000000
          1874455874536F667477617265007061696E742E6E657420342E302E36FC8C63
          DF000000334944415478DA63ACAEAD66C00B18812A5A9A5A7049D7D4D5A0ABF0
          F6F3DEBA692B8D540025301D01544A6F7710080FFC610A005ADF3FFDA83755DB
          0000000049454E44AE426082}
        NodesAppearance.CollapseNodeIcon.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D494844520000000B0000
          000B080200000026CEE071000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000000
          1874455874536F667477617265007061696E742E6E657420342E302E36FC8C63
          DF0000002C4944415478DA63ACAEAD66C00B18812A5A9A5A7049D7D4D5D05B85
          B79F37B2DCD64D5B07C61DF854E00F53005DBC2DFDD89D52A70000000049454E
          44AE426082}
        NodesAppearance.ExpandNodeIconLarge.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000160000
          001608020000004BD6FB6C000000017352474200AECE1CE90000000467414D41
          0000B18F0BFC6105000000097048597300000EC300000EC301C76FA864000000
          1874455874536F667477617265007061696E742E6E657420342E302E36FC8C63
          DF000000404944415478DA63ACAEAD66A00C3052CD8896A6163234D7D4D5D0C5
          086F3F6F20B975D3D6512306C40888066200C450DA183138C262D488C1535E50
          02A8600400AA8F7FF987EC13380000000049454E44AE426082}
        NodesAppearance.CollapseNodeIconLarge.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000160000
          001608020000004BD6FB6C0000000467414D410000B18F0BFC61050000000970
          48597300000EC200000EC20115284A800000001874455874536F667477617265
          007061696E742E6E657420342E302E36FC8C63DF000000384944415478DA63AC
          AEAD66A00C3052CD8896A6163234D7D4D58C1A31628CF0F6F3C6A36DEBA6AD74
          31627084C5A81183C1084A00158C000071065BF9A44132100000000049454E44
          AE426082}
        DefaultViewJSONOptions.NameHTMLTemplate = '<#NAME>'
        DefaultViewJSONOptions.ValueHTMLTemplate = '<#VALUE>'
      end
    end
    object ImagePage: TTMSFNCPanel
      Align = alClient
      Left = 16
      Top = 16
      Width = 440
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Header.Visible = False
      object PageImage: TTMSFNCImage
        AlignWithMargins = True
        Left = 5
        Top = 5
        Width = 485
        Height = 481
        Margins.Left = 5
        Margins.Top = 5
        Margins.Right = 5
        Margins.Bottom = 5
        Align = alClient
        ParentDoubleBuffered = False
        DoubleBuffered = True
        TabOrder = 0
        Bitmaps = <
          item
            Bitmap.Data = {
              0954506E67496D61676589504E470D0A1A0A0000000D49484452000000A00000
              00A008060000008BCF672D0000000970485973000010CE000010CE01EF06AC1E
              000028FF4944415478DAED9D077C14D5F6C74F427AA7F75E020194DEA437A517
              69626F58B0F37CFAD4C75F9F88BD823CB197A7D2449A8080A82820028A082421
              7421484FEFE57F7E77F74E6667676737D90D994DF6F0B9ECDCDDC9DCB9F77EE7
              9C73EF3D33E3575C5C4C3EF14945899F0F409F54A4F800F449858A0F409F54A8
              9419403F3FBF8A3E77711AAAE4AFF9AD8853B12A79A3784DFDCACC919702283B
              A59A3505720AA0924E42E71470CAE754684DA6E8A8CA5ABFAA06203A021D12C4
              29E4EEBBEF6E317BF6ECFF8B8989E9C6F5294C4D4DDD3567CE9C67172C587094
              7FCFE19447960E2BAAC893AECCF5AB4A00A260744E30A7F0A79E7AAA2B77CEE2
              F4F4F488DDBB77535E5E1EB56FDF9E1A34687069FAF4E9A3BFFAEAABC3BC5F26
              A75CB27492D9B5A057D6AF2A0108ED80CE89E054E3E8D1A31F346DDAF4AA1F7E
              F881525252A8A8A888424343A95FBF7EF4F7DF7F6F6ED3A6CD3DBCDF454E1964
              D11466D7825E59BFAA0420B44318A7EA9CEAE7E6E67E9F959515B263C70ECACF
              CF173B04060652AB56ADA85EBD7A69111111C3F8ABBF395DE2944D162D6166F1
              CAFA552500E1174572AAC3A9299FFFBA13274ED0E1C387C53905050551616121
              D5A851835AB66C99CDDA623CEF7782D3594EE96471DCCD2C5E59BFAA0420CC13
              B443034E2DF9FC97FCFCF3CFE4EFEF4F717171141D1D4D494949C2576AD1A245
              6E7878F8F5BC1FFCA4D39C52C8E22B9959BCB27E5509C0504E353835E6D486CF
              FF936FBEF986D84FA20E1D3A881DD2D2D2085AC3DA4177F05707399D248BAF94
              5351275E99EB579500847F549353134E6DF9FCDF5FBD7A3575E9D2851A366CA8
              34464242023569D2248F7DA4BBF9AB44B298A90B64F193CC2C5E59BFAA06602D
              4E4DC9D241EFAE5CB992FAF6ED4B356BD654763A7EFC38D5AA550B1D742F6713
              C8D241E7C93B00F4BAFA5535006B934543B42B282858B86AD52A1A3468104546
              462A3B9D3B778EC2C2C2F2D8679AC9D9782AD110591575E295B97E5516C0ECEC
              EC85F091860C1942212121CA4EE9E9E970DCF3584B98A2832A7BFDAA2C809999
              990BE1230D1B368C828383959DB2B2B230699B57AF5E3D53745065AF5F950530
              252545680874102668A5B0E9C254451E3BEEA6E8A0CA5EBF2A0B20FB420BD7AE
              5D4B43870EA56AD5AAD934484E4E4E5EF3E6CD4DD14195BD7E5516C0E4E464A5
              8330590BC127CE8FCD575E9B366D4CD14195BD7E5516C0E3C78F8B0E8289529F
              1B3A891DF8BCB8B83853745065AF5F950530292949F848575F7DB5D208B283E0
              2375ECD8D1141D54D9EB576501DCBF7FBFA221D41D047F091DD4B56B57537450
              65AF5F85023878F0E086212121AF464646F60D0A0A6A589E15C5E80F53101919
              19223EEEFDF7DF27E9236935446E6E2E3DF4D04314131343111111228E2E2020
              A03C4FAFD2D78F993F959E9EFE330F80666DDEBCF994FCBEC200E48669C7F0FD
              DCB469D31A583047C32068B21C1B402CC65FBC78914E9F3E4DB367CF269828D9
              41ECB4537C7C3C16EA894788F4F2CB2F53FDFAF545F812561210CE64663173FD
              64DF2210E2D8B16317F90218B071E3C67DF8ADA200AC367EFCF8A585858513D0
              18972E5D1233F4B88ACBEB764FC4C2E1CA67075C74D4C2850B49AE14A04C046E
              F2E890A2A2A2C402FEAC59B344C7403B6022573D956146316BFDD0DFD0AE28AB
              7AF5EA74E4C811E457AD58B16222FF5C545CC60E770740CC09044D9E3CF90C37
              56547878B86898F2BECF58DB41F3E6CDA3356BD6880EC2F7DBB66D5302377BF7
              EE4D8F3FFEB8570368B6FAA16CD9D75C66E6D2A54B113891C7FD5E26B3E70E80
              98968F9C3A75EA059C0C2A0ECD57DEA2EDA0575E7985366DDA44575E79A5D0BE
              070F1E14A602AB06BD7AF51226CC9B013463FD5006B801888B162D0280699C2F
              5324B63B006265BC360378E272683E29D62528E1A8A343E6CE9D4B8818864660
              C758245CA5E88C6EDDBAD173CF3D271CF4B0B030B18F370C42BCA17E52132E5E
              BC18A3F5F3DCFF650A03730740DCB5559F013CA80720F2B89AD1A09E1C94E098
              E820680874D29C397368EFDEBD223C0965E2EA946BA65DBB76151D88CE8186C0
              F7DEA001CD523F685A008D636AA7DD5400C6723699CF2DA32C65B80360147F34
              64000FE80128AF64FC864F34AC270430E3D8B8430CDAE0C5175F14F7489C3C79
              52FC86D121CE05234838E9CF3CF38CD016E81C34A65CCE32AB98A57E800E1A15
              90E969561580719C3DC5E794569672DC05B03103B84F0F40341E4CC8471D3A11
              FC53790589392CD5B6FA534FE471E56766413E9DE5F28EC31FBA7491DACFB813
              F7C78A1075C4CBC5C6C60A1F0A11C35D3B75A2A44F3FA336D56B5053F6936AB1
              A6080F08D42D5BEF1CFCFCDD9F6C2F2EB26F5F6D9DD46D97919F47E758F31D67
              FFEF60CA2597EAD73AA63A35E351714DD682118125D330EA3A69EBA72E536EF3
              50D6E69C30CEBC75DF1EE163AA6311E5F1AC00E24695BF4C0720CC07E6B2DE6E
              1B47397C356BC173053EBD0ECB62ED709ECD537256261D494DA54E77CD101A03
              A3C366CD9A89E90968DCB367CF52DB366DE8C0479F508BA8686A10114ED55953
              84B3A6D02BDBD1F9F8BBB1E253A4E396E8D5497ECAFA5DE08BF75466061D45FD
              EEBECBB07EFB3FFA985A444753C3F008A57E46F5316A5B2D88217CAC990907C4
              1C23CCBCA6FFCD01E0942953EC00140DC9009E3F7F9EDE6CDD9632737215E8D4
              F0598EA3DFD14536C72B396E76A1A5834E430B66A6536706102B01870E1D52FC
              1F987B8C201B376C48FB3FFE949A46445283F0308A090AA6B0003580B665BBDA
              697ABF3B6B472D70454ADEF6F72CD6F017513F68C152D4AF3E030200C3EC343C
              39392FFBF393293C24981E4C4AC0BD270240ED050B00972C59622E001553C9DF
              5DB87081DE68154B59B9B976F0A9B71D59BA229DC62901101D944671B7DC221A
              08376E4B3F13FB414BD4AE599392BEF8D20A6038031864D341EAF21D992B77D7
              BCF5B49EDC46FDB4ED6601309792B32D6E46FB5B5DA81F6BBFFAE1E10E0074DC
              C6EAF6D503308C8FF7D0A14471331460D31ED7B40022612D1326F8CD36AC01B3
              739418362D84CEDC2CD949361DC44003C0631969D4E686EBF1880AE123C90E92
              8BF511A1617474E952430065F9AEF884EE88B693D57553FF8E0B4C027892EBD8
              72FA34C3FA9DF86A393562DF4F02185A2DA0546DAC6D5FB98D014F7868083D78
              304198604CF5688F6B3A00D509004203CE631F309D01ACA60150CF0CDB779A6D
              E7A93BE84C6E0E1D603F306EE20471BFECBE7DFB940E42E7C05782EF14BFE61B
              EA121E4975D89C683B486DA6FCEDCEC93D2D68ACF9ECCD6F890F68B9C05279E0
              B68B2FE08E93AE7558BF42AEDF91356BA9534C3445FB575334A0AB6DACEE7A35
              789042FE8C6400EF671F101A500DA04CA60070F2E4C9FBAC37C8289540434913
              3CBF6D7BCA6058183F258A43CF0C1B75A2B683527850B39DFDA3F5274ED0EDB7
              DF2E16E57FFBED37A5833065D0BA756B3A75EA147DF6D967D4BD4E5D1A5FAB36
              45F0F77A1D545E9AD068D0A1D53CB2FDB2B97E39DC46CBFF3E4DBBCE9FA35BD8
              C530AADF975F7C41BDEBD4A13175EA5130FFBDBCC0E4748C513DF40642F23CF8
              7F8A080EA1FB12F62B2658CE07CAE3C32F5CBA74A9B900C4A71AC0B7E33A5046
              8E2D806AF89C01A867A212593B2CDCBF4F3C086FFAF4E9E27979582D507750CF
              9E3DE9CF3FFFA465CB968932C7376B4EFDD9570AF1AF6677016801D49B74F524
              80453A9A4FB978F95C375CBC40EB4E9F12F599366D9A61FD962F5F2EEA37A549
              53EA1D194D0162FAC44FF722336A63ED8520000C09A19907F6D900281588E901
              C41C207CC005ED3BB009CEA66A7EF626D8D5AB53DD407E4181F4E89EDF298BF3
              30B1E8202C49AD5BB7CEA683F0FC3C680DDCD48DBC1F9FD7ABDD7B526076B61D
              7CB65344B6D0795E03DACFB7D924367BFFE0FA1558EBC72E8EC3FAFDFEFBEF4A
              FD421888973B77A122F61B1DBB3A7E0ECFCDEE422886090EA57BF94297A15E5E
              01201A490DE07FE33A527A4EB6C571F6F377089F5EE3E8CD51C5B3029DFFE75E
              D100E8A0F1E3C78B6861F64594E7E7A143468D1A453FFDF493882491B3F8C3D8
              971A175DC33AC96ADF49163FD0398046DAC40840992D72A075827990B4E6E239
              5A7BFAB4F81E23DD71E3C619D60FA15A58A9C0DF4F6ADC8406B116CCE776D133
              C372DB916656C387CFC89050BAE7C09F36004A336C1A00274D9AA40BA01C84BC
              D3E10A4AE3DF71C28ECCB0B663F5C0C3271AFEBF278ED2DED454710C74C8C891
              2369ECD8B1226A183E11042603E14BDF7DF71D6DD8B0417410CEAF06FB7F2F76
              E848D9D67949F53968B5A02735A056FB693B5CA6A8F030FACFC1443A919D25F2
              A8DF8811230CEB87489940EBE47A2CBB180FB768499959D9A536C1EA0B01E617
              DB510CD8DDFBF62A83103D00D9C53127808A066CCF1A30DB6216C44898CAEE9F
              84F148F6C984783AC79A017F830E82761833660CA532943047D8F79A6BAE119F
              583DC0A36DE5E23D96073FEFD58752F8DC1CB903FE7EB6A3634D9D4B055E49BE
              E47B23F35B233A9AEEFFE337762F4AE6FA1009EDAC7EF28909B5D93D99DBAE3D
              A5A4A5DBB5AFAB6E0EFE155AFB3232348CEED96FAC014D0FE082761D292D3B53
              F11DAAF9391E846835A0B67122D9117E74FF5E4AB79A5074D0C0810345C25C99
              FA9E899D3B77526262226DDDBA5531515843FDAC472FBA989AE670625CAD09F5
              202C8DA89BD648F349AD53A77A759AF9C7EF946F0D7D47FDFAF7EF6F583F4028
              018C821FC8833ED4CF511BEB41A83E07F5744C546838DD1BEFE500CE6FC78310
              61824BCCAF3F957E1082C68966005F389C44C75993C11C43A3F5E9D3474C53A0
              93D4A6E4CB2FBF141D8810766982830A8B68DE959DE8425A9ACD393872DADD01
              D1083E3D1051BF5AAC019F494AA433D6C05ED40F41A746F5FBF5D75F95FB409A
              F3A0E1D1662DECEAA7D7C67A17B934BD1600F98267C0EE8BDF676E00AFBDF65A
              8700E21E91F96C1200A0E5A46DB58C34C7AA63DAC1273EC962BAC28343687D56
              26AD3DF997001026B865CB96A2713A75EA2422452098B280BF84F552DCBB209F
              ABDC8A1BECC1C64DD927CDB4295FCF54A94D7259A5A8D8D8D997DF49A7BF06D7
              E36B6EB3EFCF9F13DF5B1FC36B58BFA3478F0A0D88FA8DAEDF8086B1AF968A08
              75E967939FA18BA36EDF12ED67B53802C0FDE21E1047007EF5D557E606705E5B
              00986907A0BA81D41DAE6DA0622A59BC0F0E08A2805A35E9FE5FB6295021212E
              4EC61F4264FC1AA661644025CCEFD3DD7B524C4A2A65E7E5D87590B391796960
              74049E4DBD543E97127D12144C050CD093ECF857B35E60A85FE7CE9D1DD60FFE
              2D5221EFFBF2159D283F2585F20AF26D2E72BDBA3882CF16C070BA3FC1DB018C
              8D1357A4BFB20A4236AB21FE2E5CA1D23781FF181119415F9C3B4BBF5C382FFE
              0E60A16C842A216A04FBE17E5AC4CBA1B1A01DF05D03EEDCD9AD63E91203985F
              649DA62063F0DC19091BAD82684DAFFC0EE5D4E43AA07EDB2F5E10DF23321AED
              E9A87E8884860CA95D87C655AFC1BFA5522115BBDCBEEAF22D7D6831F180122E
              CFFD8907BC1BC0B7DAB4534C42C9328E66E4A973956AE193DF050506534CCD1A
              347BDF1F7496AF7A395A0488EAB552808784632294F2B5EEBD28E3EC59CAC9CB
              55D7C129846505500F42DDA52FB235C781814154BB562D7A36319E4EE5E608CD
              87BA39AA1F34612B066556CBD674EEDC79D69A79F6237BD23F7F6DDB4ACD2747
              C100F08183F1E60670E2C4890EE701310891008AC187030025087A0DA4EE3C24
              1C2328389422AAC7D0FFFE3A4E3FFD6D99B4459972211D65C9866AC01AE2C92B
              D984F1C580E5C122CD24B4ECA0CB01A033F8E46770481845D5AC4E1F1C3D42BB
              5913CAD52535807255A26F9DBA747DC3C6947AF112435AB2CA233FF520D4B6AB
              330065348C1E80CB972F37378008484DCDCC2859C2510524A8571D5C9928554F
              E4E2EA0FE14639C97FB63829898E65A48B86938228E8A14D9B52CFD030D6C619
              3CA2CC12E1F1DAC966BB691772DFFC1A02A8F2696D4DB2F4792D2F7B0B0A0EA2
              A8E8183ACEFEDC86D3C97484071CA9561F3086EBDE3A328A86376840F5D92D49
              E7DFF231374AD6D76C5ADBD6D90858DDAED20417A90212A2C3234440AA970318
              4B290050B50C671B9A5502A1FA536F194B3D0D5184E304065070500805E07E58
              76C433AAF989068C2AE64FEEB82298E61C365DBC5DCCE764BB02A317B4E96703
              A1470154BD43D07E4E9034F962A57E81EC72048604933F26D3FDAD77BCA18DD9
              D4E6B33B910FD39C5F20DEE96A3B9D647CFE7AE516AAD6F371BE3102C0447303
              3861C2045D0061EE00E01BADDA3080998AF9B507D07EF9CBA8A1940EC4623DCC
              29A25BAA214033401C04E5140350982BD678058505146039B84A3BE897A937F5
              E2476507D0083C6DFD6CB421592F32E44567A38EFEE27B718E98B629B4D451BE
              C95A5815D29A5FDB7AA9CBD6835E01B0D83218896113FCD0A1830240190DA305
              F0EBAFBF3639802DDB5834A07FC9BC9BDA1FD402A1DB89C50E4692AA4F349E5A
              7BFACB6908157844FA1DA4FE5EEB8BBAA301D5E70B29223D9FD016049BDFC8BA
              3E4BF63738F95BEB25C12BA993B69ECEDB532E112A93D0D6EFA0011F3AECE500
              BECEA3B3948C0C650A06CDA6F6075D5913B6ED30FD9B7B1C89A31B8E6C359F4D
              BD4AFED64DED27C5083C77EA569A3A3A6A4B3570D2F4CAA9981836BB0F1F4E32
              3780E3C78FD78D07943EE06B30C13C08A8A603A01E84905A71ED68E0FCB7C4F6
              0FF73D40E70FC48BEDD8A993A9E35D33C4F69281431C76529DF6ED68F082B7C5
              F6F733EFA373FB2D7FDFEEBAA9CADF2F1B3CCC5A0F9B3A69EB68D806CD870FA7
              A31B3628791C3FFECBC5623B903BACD5D8D1222FDBB8C9C08174E2871F2C912F
              8D1A5174F3667462CBCFE2B7C8860D28EDE4295B8DA953B7962386D3E1752565
              B6BF613AC57FFEA5D80EE03263278CA3F82F1629BF371934804E7CFFA3D88E6A
              D490625A34A7E33FFE642993073129274FDAACFF4A006151622223E811AB0996
              3EA0361E70C58A156607B0355D5200B4983DF580440FC0DAEDE368E03C2B80F7
              3FC0001D10DB6DA74E290170900540BDF3AF0D00DFB602789F0AC06925002E1D
              3CD4A11674053E482D3ECFF3D67383341D3A848E6FFA4E6C03C0A64306D1A155
              6B443E883BB0FDAD37D36F6FCDB7C0D0AC19D58E8BA3A435DF887C839E3D2879
              C7AFBA2367DBBAC529ED01693E6C281DB39609005BF03924AD5A2DF2C19191D4
              F1F65B68F79BF32D26B57933AAC9651EFE66AD65729ECBFC6BFB2F2A4D58A498
              6700585D0098E4E500B66CA501D0CFCEFFF3D70370FE3C0B80F7DD2F34208EDD
              560DD0A021E4E8DC01E02009E0CC99FCF709625BFDF7CB184047B0B9EAF60547
              45536E5AAA926FD0BB27256FDF21B6B19456B75B174AFEE5572B4C44A135AA53
              F6C54B56382228A2712306D87271540B09A182EC92E7FB38AA5B703497995A52
              66A33EBDE8E4B65F2CED18508DEA75EB2ACA94755297898B20B2496371D18895
              A5D010CACBCCB233C536001E3EE4DD00BEDA0200A6DB4F44933D8412865A0068
              BE45534083C94E5203B464E06087E7A605D04603DE7D97D85E6AD5A07A9ACE91
              F6ABD7E94AFA7BCF1F4A3E8A014AFBEBA49287494B4F4E16DB81A1A1145AABA6
              F23BF2689F7C2B64C1D15114C41A2BED54B292CF4949B52BB36E974E74E6B73D
              4A3E9A014A3DF157C939346CC8C7B004AA0684855278ADDA5CA6E5F700EB325D
              81AACC00862623F9B4802D280A65A694AC4917D90E48AAB3069D75C4E4008E1B
              37CE2180588A7BA50C00D6B601B04403AA4DE812271A509AE0CD2A0DA835C10E
              EAE5B0CE4D06F6671F6E8B92EFFDE413B4FDB9B94ABEFBAC4768E7ABAF89ED0E
              37DD408579B914BF68A9C8B71A3D8A41C8A2A39B368B7CC7DB6EA1740609E613
              F5E870F38DB4EF93CF9463C9BA35651FEEB8D587835CF5EFA768EBB373947CCF
              47FF413B5E7E459C378E5198C3652E5E622973CC682A64F88E5A4D74C7DB6FA5
              F4E327E8E8C64D02B22B6EBE89F67CF4B12180FF6000B114E708C0952B579A1C
              C0E600304D6725443F12C55F02A8F2E1CA5303BA029E140C8EE4800872C51DB7
              D1DEF73F54F26D268EA783CB5788ED7AACB9AAC7C62A83921AB1AD198E3C4A3D
              7E5CB4538B9157530E9B4669A29B5F3D948EACDF685F26D745D61FD2E9CEDB69
              CF7B1F28F9D86B2750E2575F8BEDBA5D3A7339B194B0C85266752EB328379F52
              8F1D1365B61C790D655FB848277FD961C90F1F4649EBBFB519F9AA47C4D523A3
              E81F474D0EE0D8B1631D0288A88D3201D821CEA9095EEA6410E20C603580EECE
              F595558CDABEB4FDE2AC0EDAA91D6D48981180F229FC7A00AE5AB5AAF20028CD
              706900D413577C48FC7D69C06B356A24D7AB808EAEB74C81341B329807118D69
              DFC79F28F9E09A35297189C5E4B61839420C52E21759A6449A8FB85AF8887B3F
              F848E4AFBCF30E4A397C988E7DB799FC8302A9DB830FD2AF6C4AD5D272F4482A
              4299EBD46536E1323F56F221B56A50C2E26596FD478EA4E098283A609D868196
              0DE732FF7CDF5AE60C2EF3D0213AC26E807F6000F578F821DAFAFC8B3E008D00
              94A36048BBA953A8BD87005CE6C00774240DAFEA45F57BF4A25DAFBF21F2F5BA
              76A1FA3D7BD0EF0BDE51F28D060CA05DAFBDAEE4FD79248CA915094BCD2B3AD2
              EED7DF14F9D8C9D752607884001800C297DB3667AE4D998DB8CC7A3DB9CCD72C
              65D6E763D6EBD993CBFCAF926F347000FB9DAF2B793F06EBF48E9D256576ECA8
              9CB3A5CC70FAE3C38F0580BD1E7F8C7E7AFA3FDE0DE0983163140021EA600400
              F86A8BD6E502A011409689EC7965FE7B3D0944D87B3177509EE5DE5C4013121D
              4D59E7CE2BF960EE2439E5813C0268112C20F3613C9ACCF8FB8CE57878A94C68
              88D81FD327E175EB52BA7544AC2EB3A0A8D0B0CC101E28382B33FDF4DF228F69
              97C09050CABC7081FC19A6B0BA75289547E94600CE3A926403A07C449C0470F5
              EAD5DE09600BBE3A5B8E1A2516BBBEFFE763964A9918C066438750CA91A39C8E
              887CA37E7DC5E7C99F7E56F288BE911A0F798C7231E890793CFE43AC7CF046B3
              214318A4B37476CF5E916FC5E6F3907552DAD3658A950F6EF366430651D6D9B3
              74FAF73F449043EBD1232871C5EAAA0960C7EBAFA34EF7DE2BFE66D180412E01
              88A98C4E8F3C6CF7BD56D4A06DBCF536EE90136E03D8FEC61B2825E9109DFAE5
              17918F9D34517C262E5BAEE4A1A9E42A04F60F8A8C504C74FB1BAEA782DC1C4A
              5CFA95C5E43EFE4F3ABD7D071DDBB849E45B8E1841492B57954B99094B9659CB
              7C8CCBDC4E87BFDD48D5380F3F358147D05E0FA0FAF16C6A007133B59106BCEA
              3FCF8863AD9E349932D9AC48009B0D1E443D66FF5B6CAF9D3295B2CE5BEE8F08
              AB5593462EB14C319CFA7E336D7F76AEDD790572A30C79F71D8A60E73B233999
              D6DF70932E9865D18067F6ECA16CEBB934E9CFDA88CDDD891FB794E48994B5DD
              26EC9B659C3A45171920F9F7F91999022698D686FDFB51D699337476EF9F225F
              A7736705344F977992A10B0809161A31F3CC5931998E18C3DA9D3AD15F5BB739
              05309ACDBE361E1009010A5E0B60789D5A34F16BCBFCD5E1152B68273BE7F80D
              33F57D9FFE3FAAD3A3BB1D4090FE2F3D4F75BA7517DB6777EDA4E3EBD68B4685
              C4B46841AD78A001F820FB17BEAB4CCA6A01C4DF1AC9967FFECB260F3F0D5254
              50E87A1E1D5A54B6F6F564998EA26C9447EA554500A1ECBACC98417137DD288E
              9771F214659E4E1613A9815151E2BBAD8F3D4EA777EEB229171AAEFF2B2F51F5
              B66D0DCFEF289BA5DD6FBC69F39D1A4067A2D590DD663DCC65872A5AB7D35D77
              5250F51AF4EB0B2F8A7CD7076652616E1EED59F89E357F1F5D601741060A9445
              3C5566A50670F4E8D13600CAF75CE03B67006214DCE5EE19D4EE861B6C8E9D91
              7C8AFE78E32D3ABD6BB76ED98010CB4C6DAE9BA6C05AF2B7C97468D1623B871E
              8265ADA623AE71A97E5A0DD8EDE1872C303CF7BCC85F39E34E0AAD59937E79FE
              0591EF3CF35E2AE611EB9EFF2E54F27F6DFE8ECEC72796A97D3D59A62700046C
              F23D246A00D7AC59E3DD00CA39A53AEDE3C4777919599476E2842CC3E9794437
              6D22E6B62018E1497FD12725E203D0050021A57D5D824F5C934A0DE0A851A31C
              3EA217D330AFB56CE303B082C51D001F397C504CC3387A44EF37DF7CE303D027
              C6E203D00760854AA507503CF2420320A0F401680EF10480804D0B20A0F401E8
              13A7E203D00760854AA50670E4C8918600E229F5DA13576FAB0154A2A2755E2F
              E093B28BFA993ADABC723FB0F553DB8FC3870F370470EDDAB53E007D622C951A
              C011234638041013D1DF7EFBADCD898B871369DE39E6E8BD669E7AFD7C55172D
              78364F19D3BCE34FBDA080FCD5575F2D26A21D01B86EDD3A1F803E31161F803E
              002B542A3580D75C738D0D8048580B5603A87E64AE164099B71E53F7D327EE89
              A3A76FA981D302281F79AC0650BCF451A53800E0FAF5EB7D00FAC458AA34807C
              827600AA47C23E00CB5F5C0150CF1C238FF7D2991A40BE42EC00946BC178938F
              190144B4F61D77DCE1F0F7B66DDBD2D34F3FEDF4384B972EC56B0ACAE51C5D95
              6BAFBD96264F9E6CB88FBB00464545E9BE311DDFB18533378078D1B2044E6FFE
              CF6625C485D7CC7B42B66CD9420B162C70F87B6507500E4AF4E601D53022E175
              B1A60670F8F0E10A80B25272146C5600E7CF9F2F5EF6EC4800E033CF3CE3F438
              0070D9B265E5728EAECAA449932E0B80EA51304402B861C306730388377A3B5A
              0971340D539E2B21C9C9C9F4F0C30F1BEE535901D45B09515B2EBD9510BC99DD
              07A007E585175EA0DDBB771BEE03009F7DF659A7C75AB2648980B02205F04D99
              32C5709F4A0DE0B061C3ECEE09C189E3257B660370F1E2C52E01D3AE5D3B9700
              74F578E5290070EAD4A986FB780240BC1451BBA00000376EDC686E00D7AC5963
              B81262340AF6E44AC8A2458B5C3697D08073E6CC71BA5F698E595E02133C6DDA
              34C37D1CAD8418CD03CA7E1C3D7AB40F4077042F767EFBEDB7292121C1E5BF01
              8073E7CE75BA1FDE5A6E060D78DD75D719EE53A9011C3A74A81D8048D2070480
              15B112F2E38F3FD29E3D7BC4944B6905003EF7DC734EF78306AC4800E197613E
              73C0800186FBB9B312220144595AF709006EDAB4A96A03082D24E5C8912374F6
              EC593A61BDB1BDAC021FD0150D585E82772D3FF2C82374FEFC7987FB0088D9B3
              67536C6CACD3E3F9002C4700C78F1F5FA6F3371200F8FCF3CF7BFCB8AECABFFE
              F52F8A8F8F37DCE7C5175F74093E48A50670C8902176B76522491F70F5EAD54E
              97E2DC9988AE6C00BEFBEEBB883236DCE7B6DB6EA3B163C7BA7C4C6713D1464B
              7163C68C517C40ED6202A0FCEEBBEFAA3680A5E90857050042C35C6ED9BC7933
              BDF1C61B86FB60CAE5FAEBAF2FD5712B3D80DA80543D005D598A2BCB3C607900
              8841C84B2FBDE4F1E31A09FC3E0C28B255AFEBF2D47995E69E10ED529C118030
              C1551E40F8289E1668C0975F7ED9E3C73512043FECDAB5CBE1EF00E0C30F3FA4
              C8C8C8521FDB076039023872E4C8329DBF9100C0575F7DD5E3C77524ECC8D36B
              AFBD66B80F46C53CE02BD3F12B358083070FD60DC70280302B2B57AE2CF5525C
              6926A267CD9A55AAF37636BA845C4E0011B47BFBEDB78B5983F23A1F57EF09D1
              5B8A1B376E9CD0BA72225A1B8EC57E6BD506B0B482107367820E773618F09420
              38E2FBEFBF37DCE7FDF7DFA7C68D1B97B98C2A0DE08A152BCABC14571ED13088
              6F732670F65F7FFD758F97AD951D3B76380D7C1D3870203DF6D8636E95539679
              400920A6B94C0DE0A041831C0288D077B301883BFD9D0934E09B6FBEE9C2D1DC
              138C7A8D566D30CDF1E9A79F0A1FCC1D7117403CA0DC1180ACBDCD0DE0D75F7F
              6DAABBE2CC0220A26830E96C240832B8F5D65BDD2ECB9D9590091326981F4080
              A60D48CDC9C9312580AE8C24E3E2E2E8ADB7DEF278D96A410895B3B5DEFFFDEF
              7F6E6B3F8827000C0909B10B48C5F73E004B2943860C71BA0F009C376F9EC7CB
              96F2C1071FD0175F7C61B80FB72B3DF5D4531E29AF4A03B87CF9F2725D8A2BAD
              F0A0C9E93E0070BEF55D759E16CC8DC2B41AAD78403EFEF8636AD2A48947CA74
              67296EE2C489E60690476902406D45002046C17A1AB0220184667126F0018D6E
              DB744710C6FFCE3BEF5CD6F2DD01101A10A36000A8ED3700F8C30F3F981B40A9
              01CB6B25A4B482690D67020D585E002284DEC8F783DC73CF3D4EEFF3288DB8B3
              12020DE803D083D2BF7F7FA7FB40032D5CB8D0E3652382DA19D8187CE069129E
              141F802602B05FBF7E4EF781062C0F00EFBAEB2E3A70E080E13E1824B9F25486
              D248A50670C080018600E2D115665A8AEBDBB7AFD37D00A0B339BAD2CADEBD7B
              E95EEB0BBA8D04D1D0B815D293E2CE521C1EFD6104E08F3FFEE803B03472D555
              5739DD0700BEF7DE7B1E2DF7DFFFFEB7083835124CF62232C6D3E203D04400F6
              E9D3C7E93EF0013157E74981697536F582292257EE472EAD546A00D9A9D78D07
              94F380587232D35AB02B0042032202C55382984857EE3199397366A9C3ED5D11
              77D682316A97F3807AF1805BB66CF101581AE9DDBBB7D37DA001117DEC2979F2
              C9279D9A5F089E24865722785A7C009A08C05EBD7A39DD071AD0930062F2DB99
              F9C5AA071E76541E52A901ECD7AF9F5D348C0CC9C7F778728099D6822F3780AB
              56AD72E92677843D3DFEF8E31EAF2FC49DB5603CFA03A0C9907C6D34CC4F3FFD
              E403B034D2B3674FA7FBC004632DD61302DF0F3191CEE489279E10D1C7E5213E
              004D04608F1E3D9CEE03003FF9E4138F940713E6CAA342B046DCBC79738FD717
              52A901ECDBB7AF2E80D207D403B02283112E2780972E5D72E91E14742E1EA654
              5EE24E30020054FB805A007FFEF967EF0050ADF9B4006A412C4F00BB77EFEE74
              1F008850787705A6D795A76C79AA3C47A207A05AF36901949AB0CA010891DFAB
              CAF1686774EBD6CDE93E00E2B3CF3E73BB2C4455BB02D64D37DD440F3CF08047
              EB2945DDBFB26FE476950550CF0FBC1C810890CB09E08D37DEE8D27DC8E509A0
              14BD800423FFCF6B00BCEAAAABEC1E522E01C4F7084152CF036AC1D36A42EBB1
              C567792CC5B902206ECBC4FD18EE0A021FD00ECE04CF7B712552BBACA2B714A7
              56167A20CA7940DCBB02D0D4F3801009E0D6AD5B2B1F80D6E3974B675C2E0D88
              9775BBFA280D4C40B768D1A25CEA2B456B8AAB1C80CE46BF7A105ACBF168475C
              2E00F1B483471F7DD4A57D8D1E4AE4AE68FB570B1FC4D168D82B00ECD3A78FDD
              1352F12901C42374CB3200292F0D78B946C198C8C6C3D15D919D3B77964B5DD5
              A236BFA51988E0062A09A0D662E1FB6DDBB6991B40DC7EA88D88D633BD468310
              4FC2D8B97367A7FB74E8D0C16D0D8811F0471F7DE4743F4C3E236ABC3C446B76
              2146F06941449A3E7DBAF703E86CF5E3720D40205DBB7675BA4FFBF6EDDDD680
              789E8B2BC1A59E28CB15311A88401CAD8A783D809F7FFEB96130AAF558976D10
              E28A090614EEAE05DF72CB2DB47FFFFECB52962BE2681002310A4A457CA2A901
              ECDDBBB72E80B9B9B902409832A3502C47A6B7BC00ACAAE26839CE683E10FB60
              2E13A0050707EB02B87DFB76F303A83D71F5B6F558BAA6D707A16744DDC75AF0
              D4DB5A4D884FAF07108BFA7A235FED88D7A7F92E8F68A193DBDAF940698A6FBE
              F966EF0610FE8D23B3AB07A2EAF815DD57954AF446C4EAFE9279AD39862FEB15
              006AD5B75A031A2DB9B9B206EC83B16CA2D7B78E7C40F5B61A4CB506D45B0B36
              2D80797979024084B63B9A70360A40F541E75971A401E5A7A3096ABC9509A005
              0505791F80988AC113068CB49E23DFCF07A067456F494E7E1A69C31933668829
              18AF03B0A0A0404008538C6DF5EF3E31AFA8010B080810A617F061DBAB008403
              0BF0F2F3F395BCDAE1F5893945C2252398020303057CDA5B6B4D05A07C42AADA
              C1955A10E0A9E1F36941F38A769A0CD02149EDA71E28CA27A49A1A40357C3241
              7C009A53D4BEB94C1242530308132C9770206AE024885A67D727E613EDE0500D
              9E1640FC661613FC2B8F76C3B4030DBD1B5CB4C37F9F984BF41608D4719CDA01
              0A8F8E73184044F8561C80DDBA75FB901DD51EB8115D9A5C881A3ADF08D8BB44
              BB5CAA9E2E932619F732F300F3D75DBB76DD46150860C3BA75EB0E8F8D8D9DCB
              908561DA4542A817EE03F141686ED16A41B92DB52192754E302B3131F1893367
              CE6CE05D4E55048011FC519F53DBA8A8A82BDBB66D3B8D9DD2A6AC9AF1BD9D29
              568B0F42738ADE628076D58A5D2D1E73661C4F484858949696F6077F95C82999
              FB34A34C65BA0160287FD4E2D49253334EB539E13B5C36B2267EAA44AA4F9F98
              5B8A559FC59A3C469278D6DC394EC7381DE6749E39CA2E651942DC0130903F60
              86A105F132DB3A9CA0FD82C8163A221F78DE2AC59A6DA43C4ED0766739FDC5E9
              34A734E628BF2C05B80320341D608B268B26448AE4144C162DE893CA27D07EB9
              9CD2399DB7A6544E79CC5151590EE80E80D06A000D9A308C5338A7104E0164AF
              017DE2FD22356001273CEE219353162768BEA2E23282E40E8072D3DF9A02ACC9
              A7FD2AB740D315585391359579605966007DE2134F880F409F54A8F800F44985
              CAFF0366CBC6A0FB6678170000000049454E44AE426082}
          end>
      end
    end
  end
  object Images: TTMSFNCBitmapContainer
    Left = 621
    Top = 80
    Width = 26
    Height = 26
    Visible = True
    Items = <
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000180000
          00180806000000E0773DF8000000097048597300000EC300000EC301C76FA864
          000000544944415478DA6364A0316084317C9B76FC2746C3E63A0F4662D48D5A
          40BA05C8A0A1A1E13F109364D0D0B180D4A01C380B70693CCB644154D00CBC0F
          4653D1C0C7012E8DA3A968E02D184D450401557C404D0000A2AF7B19FE092F68
          0000000049454E44AE426082}
        Name = 'treeview'
        Tag = 0
      end
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000180000
          00180806000000E0773DF8000000097048597300000EC300000EC301C76FA864
          000000584944415478DA6364A03160A48B050D0D0DFF696138D05CC6510B88B7
          A0BEBE1EABA22D5BB630F8F8F8902CD7D8D838DC2C303636A66AF89F3D7B76B8
          05D1681C0C7C108DC6C1C00711CD2DA06A044001DC025A029A5B00005845C519
          BF67AE720000000049454E44AE426082}
        Name = 'grid'
        Tag = 0
      end
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000180000
          00180806000000E0773DF8000000097048597300000EC300000EC301C76FA864
          000001444944415478DA63FCFFFF3F032D0123C882C6C6469AD8525F5FCF08B7
          00C8A1AAE1403329B7E0FFDF1F0C9F6F2D67F8F3E90198CFC2A7C0C0AB16C9C0
          C8CC411D0B3E5D9F0F371C064096F0692652C7827727B1EB1130286468EE9848
          3B0B84CC1B874810D13C92F1811164C1844D9719F65D7CC6E0A42FC550E0A74B
          5D0B6086C300BA25F82C276801BAE13090EFA7C3E0AC2FCDB0EBFC1386295BAE
          C2C553DC3418FCCCE589B30097E1E89614CC3EC670EFC567B8786B9C2983AEBC
          107E0B08190E7744AA158384202743DEAC630CAF3E7C078B71B1B3304C4AB362
          1013E0C46E01B186C30C6B8B336360646460A85A748AE1EB8F3F607145715E86
          89404BB05AE0D7BC93E85402B3646E9E3DC3C99BAFC08E83814DB5EED4B100E6
          62904F961FBAC3B0E9E443EA5B801C2CD58B4E335C7EF80EB705D404181650D5
          7428805B404B0000DC9B5CE0BA7913B00000000049454E44AE426082}
        Name = 'image'
        Tag = 0
      end>
  end
end
