inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Memo Language and Theme'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Languages and themes'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Add a custom language or a custom colour theme to the code editor'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object LanguageCaption: TTMSFNCHTMLText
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
      Text = '<b>Language</b>'
    end
    object LanguageNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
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
      Text = 'A Monarch tokenizer for a C-like language: keywords, types, operators, annotations, numbers, strings and comments.'
    end
    object LanguageButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Use the custom language'
      OnClick = LanguageButtonClick
    end
    object ThemeCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 166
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
      Text = '<b>Theme</b>'
    end
    object ThemeNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
      Width = 232
      Height = 58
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
      Text = 'A dark colour theme with its own colours for the editor and the tokens of the language.'
    end
    object ThemeButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 256
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Use the custom theme'
      OnClick = ThemeButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Editor: TTMSFNCMemo
      Align = alClient
      Left = 16
      Top = 8
      Width = 752
      Height = 576
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 16
      Lines.Strings = (
        '// Type source code in your language here...'
        'class MyClass {'
        '  @attribute'
        '  void main() {'
        '    Console.writeln( "Hello Monarch world\n");'
        '  }'
        '}')
      Options.RenderLineHighlight = hlAll
      Options.RenderLineHighlightOnlyWhenFocus = True
      Options.WordWrap = wwtOff
      Options.BracketPairColorization = False
    end
  end
  object MyLanguage: TTMSFNCMemoCustomLanguage
    Left = 344
    Top = 648
    Width = 26
    Height = 26
  end
  object MyTheme: TTMSFNCMemoCustomTheme
    Left = 384
    Top = 648
    Width = 26
    Height = 26
  end
end
