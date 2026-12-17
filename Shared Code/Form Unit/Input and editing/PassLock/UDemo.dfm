inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - PassLock'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'PassLock'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Enter the code 1456, or try the options'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object KeypadSettingsCaption: TTMSFNCHTMLText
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
      Text = '<b>Keypad lock</b>'
    end
    object ShowEntryCheck: TTMSFNCCheckBox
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
      Text = 'Show the entry'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ShowLengthCheck: TTMSFNCCheckBox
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
      Text = 'Show the password length'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ShowOkCheck: TTMSFNCCheckBox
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
      Text = 'Show an OK button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ShowClearCheck: TTMSFNCCheckBox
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
      Text = 'Show a clear entry button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object KeyboardCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Keyboard input'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LearnCheck: TTMSFNCCheckBox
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
      Text = 'Learn a new code'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClearButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 212
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Clear the entry'
      OnClick = ClearButtonClick
    end
    object PatternSettingsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 258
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
      Text = '<b>Pattern lock</b>'
    end
    object LockButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 282
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Lock the page again'
      OnClick = LockButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Columns: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 600
      TabStop = False
      ChildLayout = pclEqualColumns
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object KeypadGroup: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 392
        Height = 600
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object KeypadCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 16
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Keypad lock</b>'
        end
        object CodeText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Code: 1456'
        end
        object EntryText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Entry:'
        end
        object StatusText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Status: enter the code'
        end
        object StatusBar: TTMSFNCPanel
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 8
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
        end
        object Keypad: TTMSFNCPassLock
          Align = alClient
          Left = 16
          Top = 0
          Width = 360
          Height = 400
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 16
          PasswordValue = '1456'
          ButtonAppearance.MaxSize = 50
          ButtonAppearance.PatternLine.Width = 6
          ButtonAppearance.Spacing = 6
          EntryAppearance.MaxSize = 10
          EntryAppearance.Spacing = 6
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          OnBeforeDrawEntry = KeypadBeforeDrawEntry
          OnPasswordCheck = KeypadPasswordCheck
          OnLearnPassword = KeypadLearnPassword
          OnConfirmPassword = KeypadConfirmPassword
          OnPasswordEntryChanged = KeypadPasswordEntryChanged
        end
      end
      object PatternGroup: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 392
        Height = 600
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object PatternCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 16
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Pattern lock</b>'
        end
        object PatternText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 40
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          WordWrapping = True
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Draw top left, one down, one right and one down (1458) to unlock the page.'
        end
        object LockedPage: TTMSFNCPanel
          Align = alClient
          Left = 16
          Top = 0
          Width = 360
          Height = 400
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 16
          TabStop = False
          Header.Visible = False
          object PageText: TTMSFNCHTMLText
            Align = alClient
            Left = 0
            Top = 0
            Width = 360
            Height = 400
            Visible = False
            TabStop = False
            Font.Height = -14
            HorizontalTextAlign = gtaCenter
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Unlocked</b><br>This page was behind the pattern lock.'
          end
          object PatternLock: TTMSFNCPassLock
            Align = alClient
            Left = 0
            Top = 0
            Width = 360
            Height = 400
            PasswordValue = '1458'
            ButtonAppearance.Shape = plbsRoundedRectangle
            Options.LockType = pltPattern
            ButtonAppearance.MaxSize = 50
            ButtonAppearance.PatternLine.Width = 6
            ButtonAppearance.Spacing = 6
            EntryAppearance.MaxSize = 10
            EntryAppearance.Spacing = 6
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            OnPasswordCheck = PatternLockPasswordCheck
          end
        end
      end
    end
  end
end
