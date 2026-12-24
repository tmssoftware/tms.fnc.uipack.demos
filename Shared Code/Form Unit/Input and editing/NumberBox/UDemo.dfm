inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - NumberBox'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'NumberBox'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Integers, decimals, currency and percentages with spin buttons, limits, units and expressions'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SpinCaption: TTMSFNCHTMLText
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
      Text = '<b>Spin buttons</b>'
    end
    object NoneRadio: TTMSFNCRadioButton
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
      GroupName = 'Spin'
      Text = 'No spin buttons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object InlineRadio: TTMSFNCRadioButton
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
      GroupName = 'Spin'
      Text = 'Inline, at the right edge'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StackedRadio: TTMSFNCRadioButton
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
      GroupName = 'Spin'
      Text = 'Stacked up and down'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SidesRadio: TTMSFNCRadioButton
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
      GroupName = 'Spin'
      Text = 'One on each side'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ClearCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 156
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Clear button'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SpinNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 192
      Width = 232
      Height = 84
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
      Text = 'Spin with the buttons, the arrow keys or the mouse wheel; Shift steps by the large step. Enter confirms an expression, Escape restores the value.'
    end
    object OrderCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 290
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
      Text = '<b>Order</b>'
    end
    object OrderText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 314
      Width = 232
      Height = 80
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
    object BoxesCard: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object OrderColumn: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 560
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object QuantityCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 16
          Width = 328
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
          Text = 'Quantity (1 to 99)'
        end
        object QuantityBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 40
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          ValueType = nbvtInteger
          MinValue = 1
          MaxValue = 99
          Value = 3
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
        object PriceCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 72
          Width = 328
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
          Text = 'Unit price'
        end
        object PriceBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 96
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          ValueType = nbvtCurrency
          CurrencySymbol = 'EUR'
          Value = 249.5
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
        object DiscountCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 128
          Width = 328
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
          Text = 'Discount'
        end
        object DiscountBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 152
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          ValueType = nbvtPercentage
          Decimals = 1
          SmallStep = 0.5
          MaxValue = 50
          Value = 12.5
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
        object TotalCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 184
          Width = 328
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
          Text = 'Total (read only)'
        end
        object TotalBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 208
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          ValueType = nbvtCurrency
          CurrencySymbol = 'EUR'
          ReadOnly = True
          SpinButtons = nbsbNone
          OnChange = BoxChange
        end
      end
      object UnitColumn: TTMSFNCPanel
        Align = alLeft
        Left = 360
        Top = 0
        Width = 360
        Height = 560
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object WeightCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 16
          Width = 328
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
          Text = 'Weight (up to 200 kg)'
        end
        object WeightBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 40
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Suffix = 'kg'
          Decimals = 1
          MaxValue = 200
          Value = 72.5
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
        object TemperatureCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 72
          Width = 328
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
          Text = 'Temperature (OnValidate warns above 38)'
        end
        object TemperatureBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 96
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Prefix = 'Body'
          Suffix = #176'C'
          Decimals = 1
          SmallStep = 0.1
          MinValue = 30
          MaxValue = 45
          Value = 36.6
          SpinButtons = nbsbInline
          OnValidate = TemperatureValidate
          OnChange = BoxChange
        end
        object OptionalCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 128
          Width = 328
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
          Text = 'Optional (empty allowed)'
        end
        object OptionalBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 152
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          AllowEmpty = True
          Placeholder = 'Type a number or 12*3'
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
        object DisabledCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 184
          Width = 328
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
          Text = 'Disabled'
        end
        object DisabledBox: TTMSFNCNumberBox
          Align = alTop
          Left = 16
          Top = 208
          Width = 328
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 4
          Margins.Right = 16
          Margins.Bottom = 0
          Value = 7.5
          Enabled = False
          SpinButtons = nbsbInline
          OnChange = BoxChange
        end
      end
    end
  end
end
