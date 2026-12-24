inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Touch Keyboard'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Touch Keyboard'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Six on-screen keyboard layouts typing into the focused control, plus a pop-up keyboard'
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
    object QwertyRadio: TTMSFNCRadioButton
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
      GroupName = 'Type'
      Tag = 0
      Text = 'QWERTY'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AzertyRadio: TTMSFNCRadioButton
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
      GroupName = 'Type'
      Tag = 1
      Text = 'AZERTY'
      WordWrapping = True
      OnChange = SettingChange
    end
    object QwertzRadio: TTMSFNCRadioButton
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
      GroupName = 'Type'
      Tag = 2
      Text = 'QWERTZ'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DvorakRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Type'
      Tag = 3
      Text = 'DVORAK'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NumericRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 148
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Type'
      Tag = 4
      Text = 'Numeric pad'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PhoneRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 176
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Type'
      Tag = 5
      Text = 'Phone'
      WordWrapping = True
      OnChange = SettingChange
    end
    object OptionsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 218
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
      Text = '<b>Options</b>'
    end
    object CapsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Highlight Caps Lock and AltGr'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ZoomCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 270
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Keys scale with the control'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PopupCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 312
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
      Text = '<b>Pop-up keyboard</b>'
    end
    object PopupButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 336
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Show the pop-up keyboard'
      OnClick = PopupButtonClick
    end
    object PopupNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 376
      Width = 232
      Height = 58
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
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
      Text = 'The amount field opens the numeric pop-up by itself when it gets the focus.'
    end
    object KeyCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 434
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
      Text = '<b>Last key</b>'
    end
    object KeyText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 458
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Click a key on the keyboard.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object KeysCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object FieldsColumn: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 0
        Width = 804
        Height = 300
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object NameCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 16
          Width = 260
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 16
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Name'
        end
        object NameEdit: TTMSFNCEdit
          Align = alTop
          Left = 16
          Top = 40
          Width = 260
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Click here, then type on the keyboard'
        end
        object AmountCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 80
          Width = 260
          Height = 20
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
          Text = 'Amount (numeric pop-up)'
        end
        object AmountEdit: TTMSFNCEdit
          Align = alTop
          Left = 16
          Top = 104
          Width = 260
          Height = 32
          AutoSize = False
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          OnEnter = AmountEnter
        end
        object NotesCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 144
          Width = 260
          Height = 20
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
          Text = 'Notes'
        end
        object NotesMemo: TTMSFNCMemo
          Align = alTop
          Left = 16
          Top = 168
          Width = 260
          Height = 96
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Lines.Strings = (
            'Enter, Backspace and the arrow keys work as on a real keyboard.')
        end
      end
      object Keyboard: TTMSFNCTouchKeyboard
        Align = alClient
        Left = 0
        Top = 300
        Width = 600
        Height = 210
        OnKeyClick = KeyClick
      end
    end
  end
  object KeyboardPopup: TTMSFNCPopupTouchKeyboard
    KeyboardType = ktNUMERIC
    OnClose = PopupClosed
  end
end
