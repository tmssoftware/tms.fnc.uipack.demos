inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Signature Capture'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Signature Capture'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Sign with the mouse, a pen or your finger'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object PenCaption: TTMSFNCHTMLText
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
      Text = '<b>Pen</b>'
    end
    object PenColorLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Pen color'
    end
    object PenColorPicker: TTMSFNCColorPicker
      Align = alTop
      Left = 14
      Top = 56
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Color = clBlack
        end
        item
          Color = clMaroon
        end
        item
          Color = clGreen
        end
        item
          Color = clOlive
        end
        item
          Color = clNavy
        end
        item
          Color = clPurple
        end
        item
          Color = clTeal
        end
        item
          Color = clSilver
        end
        item
          Color = clGray
        end
        item
          Color = clRed
        end
        item
          Color = clLime
        end
        item
          Color = clYellow
        end
        item
          Color = clBlue
        end
        item
          Color = clFuchsia
        end
        item
          Color = clAqua
        end
        item
          Color = clWhite
        end>
      SelectedColor = clTeal
      SelectedItemIndex = 6
      OnColorSelected = PenColorPickerColorSelected
    end
    object PenWidthLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 96
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Pen width (1 to 10)'
    end
    object PenWidthTrackBar: TTMSFNCTrackBar
      Align = alTop
      Left = 14
      Top = 116
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Max = 10
      Min = 1
      Value = 1
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      OnValueChanged = PenWidthTrackBarValueChanged
    end
    object FilesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 162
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
      Text = '<b>Files</b>'
    end
    object SigFileLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Signature file (strokes)'
    end
    object SigFileEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 206
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'demo.txt'
    end
    object SaveButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 240
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save to file'
      OnClick = SaveButtonClick
    end
    object LoadButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Load from file'
      OnClick = LoadButtonClick
    end
    object ImageFileLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 320
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Image file'
    end
    object ImageFileEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 340
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'demo.png'
    end
    object SaveImageButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 374
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save to image'
      OnClick = SaveImageButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Signature: TTMSFNCSignatureCapture
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      ClearSig.Image.Data = {
        0954506E67496D61676589504E470D0A1A0A0000000D49484452000000180000
        00180806000000E0773DF8000000097048597300000EC300000EC301C76FA864
        0000015A4944415478DABD95817183300C456103466004BA01D92099A0648366
        82BA13944E906CD07482B0411881113242BE7A9F9E221B9B5C437CA723912D3D
        FB5B823C5B78E44F0338E74A3C3E6105EC077680EFF248C0371E6B3527C9BFE0
        774B01C6D1C356734F8375C59807BF0F56A23325B2E342481F495CE3F10A6BB8
        A90D7C436E1609444E524DE4D9CAAE4C4CC3C4355D2D7C3B4F221324BABFC720
        DCF11E56D23F70AE0BDE4100523141E834BDF1B7B08FD03D25FB20719AE0AEEF
        021022729C025322D536163BE7046B4A554C2CF12E7E360081D2D96FCA251A8B
        1CB65F5EA64A78AA8A0A4A5299E4BFBDC0D2DCABB98190F425B37A4E4612AFD1
        0290237C9B28606E72B55E008D7249F71E8380C8ABC20B8A403CA93440765E9B
        F81DFC6D961806E2BF2A28CDD9C4256B3C02F9ABAA11E0B2DB6EBD2B3973E8CA
        EBF07FA5015AFF9B23FE032285D13DFC9B4C88A8514AD93EEFA3BFD4B802597A
        AE192BE517620000000049454E44AE426082}
      Pen.Color = clTeal
    end
  end
end
