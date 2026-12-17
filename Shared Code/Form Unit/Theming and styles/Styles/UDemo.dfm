inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Styles'
  OnCreate = FormCreate
  OnResize = FormResize
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Theming and styles'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Platform styles'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Choose a style to compare standard and TMS FNC controls side by side'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object StyleCaption: TTMSFNCHTMLText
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
      Text = '<b>Platform style</b>'
    end
    object StylePicker: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      OnChange = StylePickerChange
    end
    object StyleNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 70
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
      Text = 'A dark application theme picks a dark style; a light theme picks the light style chosen before.'
    end
    object AdaptCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 160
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
      Text = '<b>Adapt to style</b>'
    end
    object AdaptNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 184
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
      Text = 'The FNC check box, combo box, tree view and grid use AdaptToStyle (VCL: the button too).'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object NativeColumn: TTMSFNCPanel
      Align = alLeft
      Left = 24
      Top = 16
      Width = 260
      Height = 552
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 8
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object NativeCaption: TTMSFNCHTMLText
        Align = alTop
        Top = 24
        Width = 280
        Height = 24
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -15
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Standard controls</b>'
      end
      object NativeEdit: TEdit
        Align = alTop
        Top = 64
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Design workspace'
      end
      object NativeButton: TButton
        Align = alTop
        Top = 104
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Caption = 'Create workspace'
      end
      object NativeCheck: TCheckBox
        Align = alTop
        Top = 140
        Width = 280
        Height = 28
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Checked = True
        State = cbChecked
        Caption = 'Keep me updated'
      end
      object NativeCombo: TComboBox
        Align = alTop
        Top = 180
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
      object NativeList: TListBox
        Align = alClient
        Top = 388
        Width = 280
        Height = 200
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
    object FNCColumn: TTMSFNCPanel
      Align = alClient
      Left = 300
      Top = 16
      Width = 440
      Height = 552
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 8
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object FNCCaption: TTMSFNCHTMLText
        Align = alTop
        Top = 24
        Width = 280
        Height = 24
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -15
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>TMS FNC controls</b>'
      end
      object FNCEdit: TTMSFNCEdit
        Align = alTop
        Top = 64
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Design workspace'
      end
      object FNCButton: TTMSFNCButton
        Align = alTop
        Top = 104
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Create workspace'
      end
      object FNCCheck: TTMSFNCCheckBox
        Align = alTop
        Top = 140
        Width = 280
        Height = 28
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AdaptToStyle = True
        Checked = True
        Text = 'Keep me updated'
      end
      object FNCCombo: TTMSFNCComboBox
        Align = alTop
        Top = 180
        Width = 280
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AdaptToStyle = True
      end
      object FNCTree: TTMSFNCTreeView
        Align = alLeft
        Top = 388
        Width = 180
        Height = 200
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AdaptToStyle = True
      end
      object FNCGrid: TTMSFNCGrid
        Align = alClient
        Top = 596
        Width = 200
        Height = 200
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AdaptToStyle = True
        FixedColumns = 0
      end
    end
  end
end
