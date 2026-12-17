inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - MaskEdit'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'MaskEdit'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Input masks for a phone number, a date, an IBAN, a postal code, a time and a product key'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object MaskCaption: TTMSFNCHTMLText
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
      Text = '<b>Mask characters</b>'
    end
    object FocusedRadio: TTMSFNCRadioButton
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
      GroupName = 'MaskVisibility'
      Text = 'Shown while the field has the focus'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AlwaysRadio: TTMSFNCRadioButton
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
      GroupName = 'MaskVisibility'
      Text = 'Always shown'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClearCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 100
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Clear button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FillButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 142
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Fill in sample values'
      OnClick = FillButtonClick
    end
    object ClearButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 182
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Clear all'
      OnClick = ClearButtonClick
    end
    object ValuesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 228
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
      Text = '<b>Values</b>'
    end
    object ValuesText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 252
      Width = 232
      Height = 180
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
      Text = ''
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FieldsCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object LeftColumn: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 392
        Height = 560
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object PhoneCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 16
          Width = 360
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
          Text = 'Phone'
        end
        object PhoneEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 40
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '!\(999\) 000-0000;1;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Placeholder = '(555) 123-4567'
          Hint = '!\(999\) 000-0000;1;_'
          OnChange = EditChange
        end
        object DateCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 88
          Width = 360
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
          Text = 'Date of birth (dd/mm/yyyy, past)'
        end
        object DateEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 112
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '!99/99/0000;1;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Placeholder = 'dd/mm/yyyy'
          Hint = '!99/99/0000;1;_'
          OnChange = EditChange
          OnValidate = DateValidate
        end
        object IbanCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 160
          Width = 360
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
          Text = 'IBAN'
        end
        object IbanEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 184
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '>LL00 AAAA 0000 0000 00;0;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Placeholder = 'NL00 BANK 0000 0000 00'
          Hint = '>LL00 AAAA 0000 0000 00;0;_'
          OnChange = EditChange
        end
      end
      object RightColumn: TTMSFNCPanel
        Align = alLeft
        Left = 392
        Top = 0
        Width = 392
        Height = 560
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object PostalCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 16
          Width = 360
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
          Text = 'Postal code'
        end
        object PostalEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 40
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '0000 >LL;1;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Placeholder = '1234 AB'
          Hint = '0000 >LL;1;_'
          OnChange = EditChange
        end
        object StartTimeCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 88
          Width = 360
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
          Text = 'Start time'
        end
        object StartTimeEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 112
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '!90:00;1;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Placeholder = 'hh:mm'
          Hint = '!90:00;1;_'
          OnChange = EditChange
        end
        object ProductKeyCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 160
          Width = 360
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
          Text = 'Product key'
        end
        object ProductKeyEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 184
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '>AAAAA-AAAAA-AAAAA;1;_'
          MaskVisibility = memvFocused
          ShowClearButton = True
          Hint = '>AAAAA-AAAAA-AAAAA;1;_'
          Text = 'X7K2P9QW4MT6RZ8'
          OnChange = EditChange
        end
        object LicenceCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 232
          Width = 360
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
          Text = 'Licence (read only)'
        end
        object LicenceEdit: TTMSFNCMaskEdit
          Align = alTop
          Left = 16
          Top = 256
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          EditMask = '>AAAA-0000;1;_'
          MaskVisibility = memvFocused
          ReadOnly = True
          Hint = '>AAAA-0000;1;_'
          Text = 'TMSF2026'
          OnChange = EditChange
        end
      end
      object HintText: TTMSFNCHTMLText
        Align = alBottom
        Left = 16
        Top = 568
        Width = 772
        Height = 44
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Tab through the fields. The date accepts only a past date; a field left half filled is marked as an error when it loses the focus, a complete one as valid.'
      end
    end
  end
end
