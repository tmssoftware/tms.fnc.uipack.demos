inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Breadcrumb'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Breadcrumb'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Drop-downs per segment, a home icon, an editable path and segments that collapse'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SeparatorCaption: TTMSFNCHTMLText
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
      Text = '<b>Separator</b>'
    end
    object ChevronRadio: TTMSFNCRadioButton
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
      GroupName = 'Separator'
      Text = 'Chevron'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SlashRadio: TTMSFNCRadioButton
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
      GroupName = 'Separator'
      Text = 'Slash'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TextRadio: TTMSFNCRadioButton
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
      GroupName = 'Separator'
      Text = 'Text (>)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BehaviourCaption: TTMSFNCHTMLText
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
      Text = '<b>Behaviour</b>'
    end
    object EditCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Click the free space to type a path'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TruncateCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 202
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'A click on a segment drops what follows'
      WordWrapping = True
      OnChange = SettingChange
    end
    object KeepFirstCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 246
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Keep the first segment when collapsing'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FramedCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 290
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Framed like an address bar'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DeeperButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 328
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Go one level deeper'
      OnClick = DeeperButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object PathsPanel: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object FoldersCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 12
        Width = 772
        Height = 22
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Folders</b>'
      end
      object ExplorerBreadcrumb: TTMSFNCBreadcrumb
        Align = alTop
        Left = 16
        Top = 40
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 6
        Margins.Right = 16
        Margins.Bottom = 0
        Items = <
          item
            Text = 'This PC'
            IconName = 'Folder'
            DropDownItems.Strings = (
              'Desktop'
              'Documents'
              'Downloads'
              'Music'
              'Pictures')
          end
          item
            Text = 'Documents'
            DropDownItems.Strings = (
              'Invoices'
              'Projects'
              'Templates')
          end
          item
            Text = 'Projects'
            DropDownItems.Strings = (
              'TMS FNC Chart'
              'TMS FNC UI Pack'
              'TMS WEB Core')
          end
          item
            Text = 'TMS FNC UI Pack'
          end>
        SeparatorText = '>'
        OnItemClick = BreadcrumbItemClick
        OnPathChanged = BreadcrumbPathChanged
        OnDropDownItemClick = ExplorerBreadcrumbDropDownItemClick
        OnPathEdit = ExplorerBreadcrumbPathEdit
      end
      object NarrowCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 100
        Width = 772
        Height = 22
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 24
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Narrow: the middle collapses</b>'
      end
      object NarrowRow: TTMSFNCPanel
        Align = alTop
        Left = 16
        Top = 128
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 6
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object NarrowBreadcrumb: TTMSFNCBreadcrumb
          Align = alLeft
          Left = 0
          Top = 0
          Width = 320
          Height = 36
          Items = <
            item
              Text = 'C:'
              IconName = 'Folder'
            end
            item
              Text = 'Users'
            end
            item
              Text = 'Public'
            end
            item
              Text = 'Documents'
            end
            item
              Text = 'Reports'
            end
            item
              Text = '2026'
            end
            item
              Text = 'November'
            end>
          SeparatorText = '>'
          OnPathChanged = BreadcrumbPathChanged
        end
      end
      object KeyboardNote: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 188
        Width = 772
        Height = 38
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 24
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Keyboard: Tab into the breadcrumb, move with the arrow keys, Enter opens a drop-down or follows a segment, F4 or Ctrl+L edits the path.'
      end
    end
  end
end
