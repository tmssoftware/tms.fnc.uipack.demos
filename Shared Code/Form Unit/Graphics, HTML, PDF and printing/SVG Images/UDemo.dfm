inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SVG'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'SVG images'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Compare a vector (SVG) image with its PNG: pick an icon on either side'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object CompareCaption: TTMSFNCHTMLText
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
      Text = '<b>Compare</b>'
    end
    object CompareNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 166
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
      Text = 'Pick an icon on the PNG side or on the SVG side. Both draw the same picture in the same size: the SVG is drawn from its vectors and stays sharp, the PNG is a bitmap that gets blurred when it is scaled. Change the theme or the DPI of the screen to see the difference grow.'
    end
  end
  inherited LastActionPanel: TTMSFNCPanel
    Visible = False
  end
  inherited DemoContent: TTMSFNCPanel
  end
end
