inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ScrollBox'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ScrollBox'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Themed overlay scroll bars, drag and inertia, a sticky header, and content that scrolls both ways'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object BarsCaption: TTMSFNCHTMLText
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
      Text = '<b>Scroll bars</b>'
    end
    object AutoHideRadio: TTMSFNCRadioButton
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
      GroupName = 'Bars'
      Text = 'Overlay, hidden when idle'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AlwaysRadio: TTMSFNCRadioButton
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
      GroupName = 'Bars'
      Text = 'Always visible'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NeverRadio: TTMSFNCRadioButton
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
      GroupName = 'Bars'
      Text = 'Never (wheel and drag only)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ScrollingCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 134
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
      Text = '<b>Scrolling</b>'
    end
    object DragCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Drag the content'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InertiaCheck: TTMSFNCCheckBox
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
      Text = 'Inertia after a drag'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SmoothCheck: TTMSFNCCheckBox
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
      Text = 'Smooth wheel scrolling'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StickyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Header stays at the top'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TopButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Scroll the form to the top'
      OnClick = TopClick
    end
    object LastButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Bring the last field into view'
      OnClick = LastClick
    end
    object PositionCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 366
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
      Text = '<b>Position</b>'
    end
    object PositionText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 390
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Form: 0 of 0<br>Tiles: 0, 0 of 0, 0'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FormBox: TTMSFNCScrollBox
      Align = alLeft
      Left = 0
      Top = 0
      Width = 320
      Height = 616
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      StickyControl = FormHeader
      Appearance.Fill.Kind = gfkSolid
      Appearance.Stroke.Kind = gskSolid
      Appearance.Rounding = 8
      OnScroll = BoxScroll
      object FormHeader: TTMSFNCHeaderControl
        Left = 1
        Top = 1
        Width = 300
        Height = 32
        Sections = <
          item
            Text = 'Setting'
            Width = 200
          end
          item
            Text = 'Value'
            Width = 100
          end>
        SortMode = hsmNone
        StretchLastSection = True
      end
      object FormStack: TTMSFNCStackPanel
        Left = 1
        Top = 33
        Width = 300
        Height = 1098
        Gap = 6
        SizeToContent = True
        object Field1Caption: TTMSFNCHTMLText
          Left = 12
          Top = 12
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 12
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Automatic updates</b>'
        end
        object Field1Edit: TTMSFNCEdit
          Left = 12
          Top = 38
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 1'
        end
        object Field2Caption: TTMSFNCHTMLText
          Left = 12
          Top = 80
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Download over metered connections</b>'
        end
        object Field2Edit: TTMSFNCEdit
          Left = 12
          Top = 106
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 2'
        end
        object Field3Caption: TTMSFNCHTMLText
          Left = 12
          Top = 148
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Restart notifications</b>'
        end
        object Field3Edit: TTMSFNCEdit
          Left = 12
          Top = 174
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 3'
        end
        object Field4Caption: TTMSFNCHTMLText
          Left = 12
          Top = 216
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Delivery optimisation</b>'
        end
        object Field4Edit: TTMSFNCEdit
          Left = 12
          Top = 242
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 4'
        end
        object Field5Caption: TTMSFNCHTMLText
          Left = 12
          Top = 284
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Active hours</b>'
        end
        object Field5Edit: TTMSFNCEdit
          Left = 12
          Top = 310
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 5'
        end
        object Field6Caption: TTMSFNCHTMLText
          Left = 12
          Top = 352
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Optional updates</b>'
        end
        object Field6Edit: TTMSFNCEdit
          Left = 12
          Top = 378
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 6'
        end
        object Field7Caption: TTMSFNCHTMLText
          Left = 12
          Top = 420
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Pause updates</b>'
        end
        object Field7Edit: TTMSFNCEdit
          Left = 12
          Top = 446
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 7'
        end
        object Field8Caption: TTMSFNCHTMLText
          Left = 12
          Top = 488
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Insider programme</b>'
        end
        object Field8Edit: TTMSFNCEdit
          Left = 12
          Top = 514
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 8'
        end
        object Field9Caption: TTMSFNCHTMLText
          Left = 12
          Top = 556
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Notifications</b>'
        end
        object Field9Edit: TTMSFNCEdit
          Left = 12
          Top = 582
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 9'
        end
        object Field10Caption: TTMSFNCHTMLText
          Left = 12
          Top = 624
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Focus assist</b>'
        end
        object Field10Edit: TTMSFNCEdit
          Left = 12
          Top = 650
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 10'
        end
        object Field11Caption: TTMSFNCHTMLText
          Left = 12
          Top = 692
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Clipboard history</b>'
        end
        object Field11Edit: TTMSFNCEdit
          Left = 12
          Top = 718
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 11'
        end
        object Field12Caption: TTMSFNCHTMLText
          Left = 12
          Top = 760
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Nearby sharing</b>'
        end
        object Field12Edit: TTMSFNCEdit
          Left = 12
          Top = 786
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 12'
        end
        object Field13Caption: TTMSFNCHTMLText
          Left = 12
          Top = 828
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Storage sense</b>'
        end
        object Field13Edit: TTMSFNCEdit
          Left = 12
          Top = 854
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 13'
        end
        object Field14Caption: TTMSFNCHTMLText
          Left = 12
          Top = 896
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Battery saver</b>'
        end
        object Field14Edit: TTMSFNCEdit
          Left = 12
          Top = 922
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 14'
        end
        object Field15Caption: TTMSFNCHTMLText
          Left = 12
          Top = 964
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Night light</b>'
        end
        object Field15Edit: TTMSFNCEdit
          Left = 12
          Top = 990
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 0
          Text = 'Value 15'
        end
        object Field16Caption: TTMSFNCHTMLText
          Left = 12
          Top = 1032
          Width = 276
          Height = 20
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 4
          Margins.Right = 12
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Default browser</b>'
        end
        object Field16Edit: TTMSFNCEdit
          Left = 12
          Top = 1058
          Width = 276
          Height = 32
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 0
          Margins.Right = 12
          Margins.Bottom = 8
          Text = 'Value 16'
        end
      end
    end
    object TilesBox: TTMSFNCScrollBox
      Align = alClient
      Left = 336
      Top = 0
      Width = 468
      Height = 616
      Appearance.Fill.Kind = gfkSolid
      Appearance.Stroke.Kind = gskSolid
      Appearance.Rounding = 8
      OnScroll = BoxScroll
      object TilesFlow: TTMSFNCFlowPanel
        Left = 12
        Top = 12
        Width = 900
        Height = 840
        SizeToContent = True
        HorizontalGap = 12
        VerticalGap = 12
        object Tile1Card: TTMSFNCCardPanel
          Left = 0
          Top = 0
          Width = 210
          Height = 130
          Header.Text = 'Tile 1'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile2Card: TTMSFNCCardPanel
          Left = 222
          Top = 0
          Width = 210
          Height = 130
          Header.Text = 'Tile 2'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile3Card: TTMSFNCCardPanel
          Left = 444
          Top = 0
          Width = 210
          Height = 130
          Header.Text = 'Tile 3'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile4Card: TTMSFNCCardPanel
          Left = 666
          Top = 0
          Width = 210
          Height = 130
          Header.Text = 'Tile 4'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile5Card: TTMSFNCCardPanel
          Left = 0
          Top = 142
          Width = 210
          Height = 130
          Header.Text = 'Tile 5'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile6Card: TTMSFNCCardPanel
          Left = 222
          Top = 142
          Width = 210
          Height = 130
          Header.Text = 'Tile 6'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile7Card: TTMSFNCCardPanel
          Left = 444
          Top = 142
          Width = 210
          Height = 130
          Header.Text = 'Tile 7'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile8Card: TTMSFNCCardPanel
          Left = 666
          Top = 142
          Width = 210
          Height = 130
          Header.Text = 'Tile 8'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile9Card: TTMSFNCCardPanel
          Left = 0
          Top = 284
          Width = 210
          Height = 130
          Header.Text = 'Tile 9'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile10Card: TTMSFNCCardPanel
          Left = 222
          Top = 284
          Width = 210
          Height = 130
          Header.Text = 'Tile 10'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile11Card: TTMSFNCCardPanel
          Left = 444
          Top = 284
          Width = 210
          Height = 130
          Header.Text = 'Tile 11'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile12Card: TTMSFNCCardPanel
          Left = 666
          Top = 284
          Width = 210
          Height = 130
          Header.Text = 'Tile 12'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile13Card: TTMSFNCCardPanel
          Left = 0
          Top = 426
          Width = 210
          Height = 130
          Header.Text = 'Tile 13'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile14Card: TTMSFNCCardPanel
          Left = 222
          Top = 426
          Width = 210
          Height = 130
          Header.Text = 'Tile 14'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile15Card: TTMSFNCCardPanel
          Left = 444
          Top = 426
          Width = 210
          Height = 130
          Header.Text = 'Tile 15'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile16Card: TTMSFNCCardPanel
          Left = 666
          Top = 426
          Width = 210
          Height = 130
          Header.Text = 'Tile 16'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile17Card: TTMSFNCCardPanel
          Left = 0
          Top = 568
          Width = 210
          Height = 130
          Header.Text = 'Tile 17'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile18Card: TTMSFNCCardPanel
          Left = 222
          Top = 568
          Width = 210
          Height = 130
          Header.Text = 'Tile 18'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile19Card: TTMSFNCCardPanel
          Left = 444
          Top = 568
          Width = 210
          Height = 130
          Header.Text = 'Tile 19'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile20Card: TTMSFNCCardPanel
          Left = 666
          Top = 568
          Width = 210
          Height = 130
          Header.Text = 'Tile 20'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile21Card: TTMSFNCCardPanel
          Left = 0
          Top = 710
          Width = 210
          Height = 130
          Header.Text = 'Tile 21'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile22Card: TTMSFNCCardPanel
          Left = 222
          Top = 710
          Width = 210
          Height = 130
          Header.Text = 'Tile 22'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile23Card: TTMSFNCCardPanel
          Left = 444
          Top = 710
          Width = 210
          Height = 130
          Header.Text = 'Tile 23'
          Header.Description = 'Scrolls in both directions'
        end
        object Tile24Card: TTMSFNCCardPanel
          Left = 666
          Top = 710
          Width = 210
          Height = 130
          Header.Text = 'Tile 24'
          Header.Description = 'Scrolls in both directions'
        end
      end
    end
  end
end
