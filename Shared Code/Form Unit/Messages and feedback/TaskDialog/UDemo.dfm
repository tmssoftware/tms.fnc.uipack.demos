inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - TaskDialog'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Messages and feedback'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'TaskDialog'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Show a ready-made dialog, or design one part by part'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ReadyCaption: TTMSFNCHTMLText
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
      Text = '<b>Ready-made dialogs</b>'
    end
    object RadioDialogButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'With radio buttons'
      OnClick = ReadyButtonClick
    end
    object LinksDialogButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 76
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'With command links'
      OnClick = ReadyButtonClick
    end
    object FooterDialogButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 116
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'With footer and verify box'
      OnClick = ReadyButtonClick
    end
    object ResultNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 152
      Width = 232
      Height = 94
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
      Text = 'The button you click in a dialog, the radio button you choose, the verify box and the input show below as the last action.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DesignCaption: TTMSFNCHTMLText
      Top = 16
      Width = 756
      Height = 22
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Design a dialog: tick the parts it shows</b>'
    end
    object TitleRow: TTMSFNCPanel
      Top = 46
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object TitleCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Title'
        OnChange = SettingChange
      end
      object TitleEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'TMS FNC TaskDialog'
      end
    end
    object InstructionRow: TTMSFNCPanel
      Top = 84
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object InstructionCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Checked = True
        Text = 'Instruction'
        OnChange = SettingChange
      end
      object InstructionEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Do you like the task dialog?'
      end
    end
    object IconRow: TTMSFNCPanel
      Top = 122
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object IconCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Checked = True
        Text = 'Icon'
        OnChange = SettingChange
      end
      object IconCombo: TTMSFNCComboBox
        Align = alLeft
        Left = 188
        Width = 200
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Style = csDropDownList
        Items.Strings = (
          'Question'
          'Shield'
          'Error')
        ItemIndex = 0
      end
    end
    object ContentRow: TTMSFNCPanel
      Top = 160
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ContentCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Checked = True
        Text = 'Content'
        OnChange = SettingChange
      end
      object ContentEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'This is the content area of the task dialog. It supports <b><i>HTML formatting</i></b> too!'
      end
    end
    object InputRow: TTMSFNCPanel
      Top = 198
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object InputCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Input field'
        OnChange = SettingChange
      end
      object InputCombo: TTMSFNCComboBox
        Align = alLeft
        Left = 188
        Width = 200
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Style = csDropDownList
        Items.Strings = (
          'Text'
          'Date'
          'Color wheel')
        ItemIndex = 0
      end
    end
    object RadioRow: TTMSFNCPanel
      Top = 236
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object RadioCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Radio buttons'
        OnChange = SettingChange
      end
      object RadioEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Radio button 1;Radio button 2'
      end
    end
    object ButtonsRow: TTMSFNCPanel
      Top = 274
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ButtonsCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Custom buttons'
        OnChange = SettingChange
      end
      object ButtonsEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Custom 1;Custom 2;Custom 3'
      end
    end
    object LinksRow: TTMSFNCPanel
      Top = 312
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object LinksCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 440
        Height = 30
        Text = 'Custom buttons as command links'
        OnChange = SettingChange
      end
    end
    object ExpandRow: TTMSFNCPanel
      Top = 350
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ExpandCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Expandable text'
        OnChange = SettingChange
      end
      object ExpandEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'This is the expandable text area. It also supports HTML formatting! <img src="Flag-Green.png"/>'
      end
    end
    object VerifyRow: TTMSFNCPanel
      Top = 388
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object VerifyCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Verify box'
        OnChange = SettingChange
      end
      object VerifyEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Don'#39't show again'
      end
    end
    object FooterRow: TTMSFNCPanel
      Top = 426
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object FooterCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Footer'
        OnChange = SettingChange
      end
      object FooterEdit: TTMSFNCEdit
        Align = alClient
        Left = 188
        Width = 568
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Text = 'Brought to Delphi by <a href="https://www.tmssoftware.com/">TMS Software</a>'
      end
    end
    object FooterIconRow: TTMSFNCPanel
      Top = 464
      Width = 756
      Height = 30
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object FooterIconCheck: TTMSFNCCheckBox
        Align = alLeft
        Width = 180
        Height = 30
        Text = 'Footer icon'
        OnChange = SettingChange
      end
      object FooterIconCombo: TTMSFNCComboBox
        Align = alLeft
        Left = 188
        Width = 200
        Height = 30
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Style = csDropDownList
        Items.Strings = (
          'About'
          'Information'
          'Warning')
        ItemIndex = 0
      end
    end
    object ShowRow: TTMSFNCPanel
      Top = 510
      Width = 756
      Height = 32
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object ShowButton: TTMSFNCButton
        Align = alLeft
        Width = 180
        Height = 32
        Text = 'Show the dialog'
        OnClick = ShowButtonClick
      end
    end
    object ColorWheel: TTMSFNCColorWheel
      Left = 400
      Top = 520
      Width = 350
      Height = 175
      Visible = False
    end
  end
  object TaskDialog: TTMSFNCTaskDialog
    BitmapContainer = Images
    OnDialogResult = TaskDialogDialogResult
  end
  object Images: TTMSFNCBitmapContainer
    Left = 264
    Top = 8
    Width = 26
    Height = 26
    Visible = True
    Items = <
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000200000
          00200806000000737A7AF4000000097048597300000EC300000EC301C76FA864
          000000844944415478DAEDD5A11180300C8561322623B0003A5816C0E2180B36
          2915C5726DF24280CB33EDD5FC9F2B75CEA3570398399593C66DD9F3759AFB61
          F502A4F27C202112C0350844038040100015040910412C004D104B4015E4D780
          DBB025A02A6C01680A2301A23002A00A6B0090B004E0FB1D23A3010840000210
          80EF009E983BE0043A37CE219645C7AA0000000049454E44AE426082}
        Name = 'Flag-Green.png'
        Tag = 0
      end>
  end
end
