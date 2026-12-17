inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - MenuBar'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'MenuBar'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Drop-down menus with accelerator keys, keyboard navigation and themed drop-downs'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object AcceleratorCaption: TTMSFNCHTMLText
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
      Text = '<b>Accelerator keys</b>'
    end
    object DefaultRadio: TTMSFNCRadioButton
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
      GroupName = 'Accel'
      Text = 'Platform default'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AltRadio: TTMSFNCRadioButton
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
      GroupName = 'Accel'
      Text = 'Alt + letter'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ItemsCaption: TTMSFNCHTMLText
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
      Text = '<b>Items</b>'
    end
    object ViewEnabledCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'View menu enabled'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FocusCheck: TTMSFNCCheckBox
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
      Text = 'Show the keyboard focus'
      WordWrapping = True
      OnChange = SettingChange
    end
    object KeyboardNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 200
      Width = 232
      Height = 100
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
      Text = 'Press Alt+F, then the arrow keys, Enter and Escape. A menu item with its own OnClick handles the click itself; the bar''s OnItemClick reports which top item was used.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DocumentCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object EditorMenuBar: TTMSFNCMenuBar
        Align = alTop
        Left = 1
        Top = 1
        Width = 802
        Height = 32
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Items = <
          item
            Text = '&File'
          end
          item
            Text = '&Edit'
          end
          item
            Text = '&View'
            Hint = 'How the document is shown'
          end
          item
            Text = '&Help'
          end>
        OnItemClick = BarItemClick
      end
      object DocumentText: TTMSFNCHTMLText
        Align = alClient
        Left = 16
        Top = 49
        Width = 772
        Height = 551
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 16
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Untitled document</b><br><br>The menu bar above belongs to this document. Its drop-downs follow the theme: switch to Dark in the header and open a menu. View > Word wrap toggles the wrapping of this text, the other items only report to the Last action line on the left.'
      end
    end
  end
end
