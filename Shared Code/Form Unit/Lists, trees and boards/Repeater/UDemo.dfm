inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Repeater'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Repeater'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'One template of controls repeated for every item: a list or a grid of tiles, thousands of items'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object LayoutCaption: TTMSFNCHTMLText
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
      Text = '<b>Layout</b>'
    end
    object ListRadio: TTMSFNCRadioButton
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
      GroupName = 'Layout'
      Text = 'List: one item per row'
      WordWrapping = True
      OnChange = SettingChange
    end
    object GridRadio: TTMSFNCRadioButton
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
      GroupName = 'Layout'
      Text = 'Grid: tiles that wrap'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BehaviourCaption: TTMSFNCHTMLText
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
      Text = '<b>Behaviour</b>'
    end
    object HoverCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Highlight the item under the mouse'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SmoothCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 174
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Smooth scrolling'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BorderCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 202
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Border and rounding per item'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MoreButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 240
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add 500 items'
      OnClick = MoreClick
    end
    object SettingsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 286
      Width = 232
      Height = 88
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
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
      Text = 'Click an item to select it; the switch of an item toggles its active state. The list holds only a count, so thousands of items cost nothing.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ContactsList: TTMSFNCRepeater
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      ItemHeight = 60
      ItemWidth = 220
      ItemCount = 500
      ItemIndex = 1
      OnBeforeDrawItem = ItemDraw
      OnItemClick = ItemClick
      OnItemIndexChanged = ItemIndexChange
      object ContactAvatar: TTMSFNCAvatar
        Left = 14
        Top = 14
        AvatarSize = avzSmall
      end
      object ContactName: TTMSFNCHTMLText
        Left = 62
        Top = 9
        Width = 200
        Height = 22
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Name'
      end
      object ContactMail: TTMSFNCHTMLText
        Left = 62
        Top = 30
        Width = 200
        Height = 20
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'name@example.com'
      end
      object ContactSwitch: TTMSFNCSwitch
        Left = 300
        Top = 18
        Width = 48
        Height = 24
      end
    end
  end
end
