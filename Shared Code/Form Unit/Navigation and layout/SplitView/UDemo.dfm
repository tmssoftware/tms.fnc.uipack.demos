inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SplitView'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'SplitView'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A navigation pane with icons and badges: docked or overlay, compact rail or collapsed'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ModeCaption: TTMSFNCHTMLText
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
      Text = '<b>Display mode</b>'
    end
    object DockedRadio: TTMSFNCRadioButton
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
      GroupName = 'Mode'
      Text = 'Docked next to the content'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OverlayRadio: TTMSFNCRadioButton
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
      GroupName = 'Mode'
      Text = 'Overlay over the content'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClosedCaption: TTMSFNCHTMLText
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
      Text = '<b>When closed</b>'
    end
    object CompactRadio: TTMSFNCRadioButton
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
      GroupName = 'Close'
      Text = 'Compact rail of icons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CollapseRadio: TTMSFNCRadioButton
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
      GroupName = 'Close'
      Text = 'Collapse completely'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PlacementCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 200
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
      Text = '<b>Placement</b>'
    end
    object LeftRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 224
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Side'
      Text = 'Left'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RightRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 252
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Side'
      Text = 'Right'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BehaviourCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 294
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
    object HamburgerCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 318
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Hamburger button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DismissCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 346
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Light dismiss (overlay)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AnimateCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 374
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Animate'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ToggleButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 412
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open or close the pane'
      OnClick = ToggleClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object MailCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object MailSplit: TTMSFNCSplitView
        Align = alLeft
        Left = 0
        Top = 0
        Width = 220
        Height = 616
        Title = 'Mail'
        OpenedWidth = 220
        Items = <
          item
            Text = 'Inbox'
            IconName = 'Folder'
            Badge = '12'
          end
          item
            Text = 'Starred'
            IconName = 'Star'
          end
          item
            Text = 'Sent'
            IconName = 'Send'
          end
          item
            Text = 'Drafts'
            IconName = 'Document'
            Badge = '3'
          end
          item
            Text = 'Workspace'
            Kind = svikHeader
          end
          item
            Text = 'Calendar'
            IconName = 'Calendar'
          end
          item
            Text = 'People'
            IconName = 'People'
          end
          item
            Text = 'Archive'
            IconName = 'Folder'
            Enabled = False
            Hint = 'Not available offline'
          end
          item
            Kind = svikSeparator
          end
          item
            Text = 'Settings'
            IconName = 'Settings'
            InFooter = True
          end>
        ItemIndex = 0
        OnItemIndexChanged = ItemIndexChanged
        OnOpened = PaneOpened
        OnClosed = PaneClosed
      end
      object MailText: TTMSFNCHTMLText
        Align = alClient
        Left = 236
        Top = 16
        Width = 552
        Height = 584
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
        Text = '<b>Inbox</b><br><br>Quarterly report ready for review<br>Team lunch moved to Friday<br>Build 1284 passed all checks<br>Invoice 2026-118 paid<br><br>12 unread messages.'
      end
    end
  end
end
