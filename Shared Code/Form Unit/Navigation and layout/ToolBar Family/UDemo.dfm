inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ToolBar Family'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ToolBar Family'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Tool bars in a dock above a rich editor: ready-made bars, a bar with pickers and a pop-up bar'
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
    object ClassicRadio: TTMSFNCRadioButton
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
      GroupName = 'Look'
      Text = 'Classic'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ModernRadio: TTMSFNCRadioButton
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
      Checked = True
      GroupName = 'Look'
      Text = 'Modern'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BarsCaption: TTMSFNCHTMLText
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
      Text = '<b>Editor tool bars</b>'
    end
    object FontCheck: TTMSFNCCheckBox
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
      Text = 'Font'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ParagraphCheck: TTMSFNCCheckBox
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
      Text = 'Paragraph'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClipboardCheck: TTMSFNCCheckBox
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
      Text = 'Clipboard'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InsertCheck: TTMSFNCCheckBox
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
      Text = 'Insert'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FileCheck: TTMSFNCCheckBox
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
      Text = 'File'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ButtonsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 284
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
      Text = '<b>Buttons</b>'
    end
    object TextCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 308
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Title of the View tool bar'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DockNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 350
      Width = 232
      Height = 64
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
      Text = 'A tool bar that does not fit shows an overflow button; a dragged tool bar docks where it is dropped.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object PopupBar: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 568
      Width = 804
      Height = 48
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object PopupTarget: TTMSFNCButton
        Align = alLeft
        Left = 0
        Top = 8
        Width = 200
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Text = 'Show the pop-up tool bar'
        OnClick = PopupTargetClick
      end
    end
    object ToolDock: TTMSFNCDockPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 132
      object FontBar: TTMSFNCFontToolBar
        Left = 0
        Top = 2
        Width = 130
        Height = 36
        Control = EditorBox
        Look = lkModern
      end
      object ParagraphBar: TTMSFNCParagraphToolBar
        Left = 415
        Top = 2
        Width = 130
        Height = 36
        Control = EditorBox
        Look = lkModern
      end
      object ClipboardBar: TTMSFNCClipboardToolBar
        Left = 633
        Top = 2
        Width = 130
        Height = 36
        Control = EditorBox
        Look = lkModern
      end
      object InsertBar: TTMSFNCInsertToolBar
        Left = 0
        Top = 86
        Width = 130
        Height = 36
        Control = EditorBox
        Look = lkModern
        Visible = False
      end
      object FileBar: TTMSFNCFileIOToolBar
        Left = 134
        Top = 86
        Width = 130
        Height = 36
        Control = EditorBox
        Look = lkModern
        Visible = False
      end
      object CustomBar: TTMSFNCToolBar
        Left = 0
        Top = 44
        Width = 780
        Height = 36
        Look = lkModern
        object ZoomInButton: TTMSFNCToolBarButton
          Left = 0
          Top = 4
          Width = 56
          Height = 28
          Text = 'Zoom in'
          OnClick = ButtonClick
        end
        object ZoomOutButton: TTMSFNCToolBarButton
          Left = 56
          Top = 4
          Width = 64
          Height = 28
          Text = 'Zoom out'
          OnClick = ButtonClick
        end
        object FirstSeparator: TTMSFNCToolBarSeparator
          Left = 120
          Top = 4
          Width = 8
          Height = 28
        end
        object ZoomPicker: TTMSFNCToolBarItemPicker
          Left = 128
          Top = 4
          Width = 70
          Height = 28
          Items.Strings = (
            '50%'
            '75%'
            '100%'
            '125%'
            '150%'
            '200%')
          SelectedItemIndex = 2
          OnItemSelected = ZoomChanged
        end
        object SecondSeparator: TTMSFNCToolBarSeparator
          Left = 198
          Top = 4
          Width = 8
          Height = 28
        end
        object NamePicker: TTMSFNCToolBarFontNamePicker
          Left = 206
          Top = 4
          Width = 120
          Height = 28
        end
        object SizePicker: TTMSFNCToolBarFontSizePicker
          Left = 326
          Top = 4
          Width = 50
          Height = 28
        end
        object ThirdSeparator: TTMSFNCToolBarSeparator
          Left = 376
          Top = 4
          Width = 8
          Height = 28
        end
        object HighlightPicker: TTMSFNCToolBarColorPicker
          Left = 384
          Top = 4
          Width = 96
          Height = 28
          OnColorSelected = ColorChanged
        end
        object PicturePicker: TTMSFNCToolBarBitmapPicker
          Left = 480
          Top = 4
          Width = 80
          Height = 28
        end
      end
    end
    object EditorBox: TTMSFNCRichEditor
      Align = alClient
      Left = 0
      Top = 140
      Width = 804
      Height = 420
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
    end
  end
  object ReplyPopup: TTMSFNCToolBarPopup
    Left = 760
    Top = 560
    PlacementControl = PopupTarget
    Placement = ppTop
    Buttons = <
      item
        Text = 'Reply'
      end
      item
        Text = 'Forward'
      end
      item
        Text = 'Archive'
      end
      item
        Text = 'Delete'
      end>
    OnButtonClick = PopupButtonClick
  end
end
