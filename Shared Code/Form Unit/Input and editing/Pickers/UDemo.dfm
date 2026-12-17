inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Pickers'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Pickers'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Time, fill and stroke, colour, date and font pickers and the selectors that show their choices inline'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object TimeSettings: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 260
      Height = 468
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object PickerCaption: TTMSFNCHTMLText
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
        Text = '<b>Drop-down pickers</b>'
      end
      object EditableCheck: TTMSFNCCheckBox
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
        Text = 'Type the time in the picker'
        WordWrapping = True
        OnChange = EditableChange
      end
      object OfficeCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 64
        Width = 232
        Height = 44
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Digital picker: office hours only'
        WordWrapping = True
        OnChange = RangeChange
      end
      object FormatCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 122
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
        Text = '<b>Time format</b>'
      end
      object FormatMinutesRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 146
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        GroupName = 'Format'
        Text = 'Hours and minutes'
        WordWrapping = True
        OnChange = FormatChange
      end
      object FormatSecondsRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 174
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Checked = True
        GroupName = 'Format'
        Text = 'With seconds'
        WordWrapping = True
        OnChange = FormatChange
      end
      object FormatMillisRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 202
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        GroupName = 'Format'
        Text = 'With milliseconds'
        WordWrapping = True
        OnChange = FormatChange
      end
      object SelectorCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 244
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
        Text = '<b>Selectors</b>'
      end
      object SecondsCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 268
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Second hand follows the clock'
        WordWrapping = True
        OnChange = ClockChange
      end
      object ReadOnlyCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 296
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Clock is read only'
        WordWrapping = True
        OnChange = ClockChange
      end
      object BlackWhiteCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 324
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Black and white clock'
        WordWrapping = True
        OnChange = ClockChange
      end
      object UnitCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 366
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
        Text = '<b>Digital selector interval (5)</b>'
      end
      object UnitSecondsRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 390
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        GroupName = 'Unit'
        Text = 'Seconds'
        WordWrapping = True
        OnChange = UnitChange
      end
      object UnitMinutesRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 418
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Checked = True
        GroupName = 'Unit'
        Text = 'Minutes'
        WordWrapping = True
        OnChange = UnitChange
      end
      object UnitHoursRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 446
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        GroupName = 'Unit'
        Text = 'Hours'
        WordWrapping = True
        OnChange = UnitChange
      end
    end
    object FillSettings: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 468
      Width = 260
      Height = 140
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object FillHelpCaption: TTMSFNCHTMLText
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
        Text = '<b>Kinds</b>'
      end
      object FillHelpNote: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 36
        Width = 232
        Height = 80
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
        Text = 'The selectors and the drop-down pickers show the same choice: pick a fill kind or a stroke kind in either and the card on the right follows.'
      end
    end
    object ColorSettings: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 608
      Width = 260
      Height = 220
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object PaletteCaption: TTMSFNCHTMLText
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
        Text = '<b>Palette of the selector and picker</b>'
      end
      object PaletteSimpleRadio: TTMSFNCRadioButton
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
        GroupName = 'Palette'
        Text = 'Simple'
        WordWrapping = True
        OnChange = PaletteChange
      end
      object PaletteExtendedRadio: TTMSFNCRadioButton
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
        GroupName = 'Palette'
        Text = 'Extended'
        WordWrapping = True
        OnChange = PaletteChange
      end
      object PaletteMoreRadio: TTMSFNCRadioButton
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
        GroupName = 'Palette'
        Text = 'Extended, more colours'
        WordWrapping = True
        OnChange = PaletteChange
      end
      object PaletteThemeRadio: TTMSFNCRadioButton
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
        GroupName = 'Palette'
        Text = 'Colours of the theme'
        WordWrapping = True
        OnChange = PaletteChange
      end
    end
    object DateSettings: TTMSFNCPanel
      Align = alTop
      Left = 0
      Top = 828
      Width = 260
      Height = 250
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object DateCaption: TTMSFNCHTMLText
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
        Text = '<b>Date and time picker</b>'
      end
      object DateEditableCheck: TTMSFNCCheckBox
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
        Text = 'Type the date in the picker'
        WordWrapping = True
        OnChange = DateEditableChange
      end
      object ClockCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 78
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
        Text = '<b>Time part</b>'
      end
      object ClockAnalogRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 102
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        GroupName = 'Clock'
        Text = 'Analog clock'
        WordWrapping = True
        OnChange = ClockModeChange
      end
      object ClockDigitalRadio: TTMSFNCRadioButton
        Align = alTop
        Left = 14
        Top = 130
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Checked = True
        GroupName = 'Clock'
        Text = 'Digital list'
        WordWrapping = True
        OnChange = ClockModeChange
      end
      object FontCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 14
        Top = 172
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
        Text = '<b>Font</b>'
      end
      object BoldCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 196
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 4
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Bold'
        WordWrapping = True
        OnChange = FontStyleChange
      end
      object ItalicCheck: TTMSFNCCheckBox
        Align = alTop
        Left = 14
        Top = 224
        Width = 232
        Height = 28
        AlignWithMargins = True
        Margins.Left = 14
        Margins.Top = 0
        Margins.Right = 14
        Margins.Bottom = 0
        Text = 'Italic'
        WordWrapping = True
        OnChange = FontStyleChange
      end
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ContentTabs: TTMSFNCSegmentedControl
      Align = alTop
      Left = 0
      Top = 0
      Width = 480
      Height = 32
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 324
      Margins.Bottom = 12
      Items = <
        item
          Text = 'Time'
          Selected = True
        end
        item
          Text = 'Fill and stroke'
        end
        item
          Text = 'Colour'
        end
        item
          Text = 'Date and font'
        end>
      OnChange = TabChange
    end
    object TimePage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 44
      Width = 804
      Height = 572
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object TimePickersCaption: TTMSFNCHTMLText
        Left = 0
        Top = 8
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Drop-down pickers</b>'
      end
      object AnalogPicker: TTMSFNCAnalogTimePicker
        Left = 0
        Top = 38
        Width = 150
        Height = 32
        DropDownWidth = 200
        DropDownHeight = 200
        TimeFormat = 'hh:nn:ss'
        OnTimeSelected = TimePicked
      end
      object DigitalPicker: TTMSFNCDigitalTimePicker
        Left = 166
        Top = 38
        Width = 150
        Height = 32
        DropDownWidth = 240
        DropDownHeight = 190
        TimeFormat = 'hh:nn:ss'
        OnTimeSelected = TimePicked
      end
      object PickedTime: TTMSFNCHTMLText
        Left = 340
        Top = 44
        Width = 420
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'No time picked yet'
      end
      object TimeSelectorsCaption: TTMSFNCHTMLText
        Left = 0
        Top = 98
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Selectors</b>'
      end
      object AnalogSelector: TTMSFNCAnalogTimeSelector
        Left = 0
        Top = 128
        Width = 220
        Height = 220
        OnTimeChanged = ClockChanged
      end
      object DigitalSelector: TTMSFNCDigitalTimeSelector
        Left = 252
        Top = 128
        Width = 300
        Height = 220
        TimeFormat = 'hh:nn:ss'
        TimeInterval = 5
        IntervalUnit = tsuMinutes
        OnTimeSelected = TimePicked
      end
      object ClockTime: TTMSFNCHTMLText
        Left = 0
        Top = 364
        Width = 220
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Clock: 12:00:00'
      end
    end
    object FillPage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 44
      Width = 804
      Height = 572
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object FillKindCaption: TTMSFNCHTMLText
        Left = 0
        Top = 8
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Fill kind</b>'
      end
      object FillSelector: TTMSFNCFillKindSelector
        Left = 0
        Top = 38
        Width = 130
        Height = 130
        Columns = 1
        Items = <
          item
            Name = 'None'
          end
          item
            Kind = gfkSolid
            Name = 'Solid'
          end
          item
            Kind = gfkGradient
            Name = 'Gradient'
          end
          item
            Kind = gfkTexture
            Name = 'Texture'
          end>
        OnFillKindSelected = FillKindSelected
      end
      object FillPicker: TTMSFNCFillKindPicker
        Left = 150
        Top = 38
        Width = 150
        Height = 32
        DropDownWidth = 150
        DropDownHeight = 130
        Columns = 1
        Items = <
          item
            Name = 'None'
          end
          item
            Kind = gfkSolid
            Name = 'Solid'
          end
          item
            Kind = gfkGradient
            Name = 'Gradient'
          end
          item
            Kind = gfkTexture
            Name = 'Texture'
          end>
        OnFillKindSelected = FillKindSelected
      end
      object StrokeKindCaption: TTMSFNCHTMLText
        Left = 0
        Top = 190
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Stroke kind</b>'
      end
      object StrokeSelector: TTMSFNCStrokeKindSelector
        Left = 0
        Top = 220
        Width = 150
        Height = 170
        Columns = 1
        Rows = 6
        Items = <
          item
          end
          item
            Kind = gskSolid
          end
          item
            Kind = gskDash
          end
          item
            Kind = gskDot
          end
          item
            Kind = gskDashDot
          end
          item
            Kind = gskDashDotDot
          end>
        OnStrokeKindSelected = StrokeKindSelected
      end
      object StrokePicker: TTMSFNCStrokeKindPicker
        Left = 170
        Top = 220
        Width = 150
        Height = 32
        DropDownWidth = 150
        Columns = 1
        Rows = 6
        Items = <
          item
          end
          item
            Kind = gskSolid
          end
          item
            Kind = gskDash
          end
          item
            Kind = gskDot
          end
          item
            Kind = gskDashDot
          end
          item
            Kind = gskDashDotDot
          end>
        OnStrokeKindSelected = StrokeKindSelected
      end
      object PreviewCard: TTMSFNCPanel
        Left = 360
        Top = 38
        Width = 400
        Height = 360
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkSolid
        Fill.Color = 16444644
        Fill.ColorTo = 14196606
        Stroke.Kind = gskSolid
        Stroke.Color = 11755311
        Stroke.Width = 3
      end
      object PreviewNote: TTMSFNCHTMLText
        Left = 360
        Top = 408
        Width = 400
        Height = 20
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'The card shows the fill kind and the stroke kind you picked.'
      end
    end
    object ColorPage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 44
      Width = 804
      Height = 572
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object WheelCaption: TTMSFNCHTMLText
        Left = 0
        Top = 8
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Colour wheel</b>'
      end
      object Wheel: TTMSFNCColorWheel
        Left = 0
        Top = 38
        Width = 380
        Height = 260
        OnSelectedColorChanged = ColorSelected
      end
      object Swatch: TTMSFNCPanel
        Left = 0
        Top = 316
        Width = 380
        Height = 40
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkSolid
        Fill.Color = 16777215
        Stroke.Kind = gskSolid
      end
      object SwatchText: TTMSFNCHTMLText
        Left = 0
        Top = 364
        Width = 380
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Selected colour: none yet'
      end
      object ColorPickerCaption: TTMSFNCHTMLText
        Left = 420
        Top = 8
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Colour picker</b>'
      end
      object ColorDropDown: TTMSFNCColorPicker
        Left = 420
        Top = 38
        Width = 150
        Height = 32
        OnColorSelected = ColorSelected
      end
      object ColorSelectorCaption: TTMSFNCHTMLText
        Left = 420
        Top = 98
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Colour selector</b>'
      end
      object ColorGrid: TTMSFNCColorSelector
        Left = 420
        Top = 128
        Width = 220
        Height = 200
        OnColorSelected = ColorSelected
      end
    end
    object DatePage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 44
      Width = 804
      Height = 572
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Visible = False
      object DateTimeCaption: TTMSFNCHTMLText
        Left = 0
        Top = 8
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Date and time</b>'
      end
      object DatePicker: TTMSFNCDateTimePicker
        Left = 0
        Top = 38
        Width = 240
        Height = 32
        OnDateTimeChanged = DateChanged
      end
      object DateText: TTMSFNCHTMLText
        Left = 260
        Top = 44
        Width = 480
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object FontNameCaption: TTMSFNCHTMLText
        Left = 0
        Top = 110
        Width = 300
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Font</b>'
      end
      object FontPicker: TTMSFNCFontNamePicker
        Left = 0
        Top = 140
        Width = 240
        Height = 32
        ShowSearch = True
        OnFontNameSelected = FontPicked
      end
      object FontDialogButton: TTMSFNCButton
        Left = 260
        Top = 140
        Width = 150
        Height = 32
        Text = 'Font dialog...'
        OnClick = FontDialogClick
      end
      object FontSample: TTMSFNCHTMLText
        Left = 0
        Top = 196
        Width = 760
        Height = 110
        TabStop = False
        Font.Height = -28
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Pack my box with five dozen liquor jugs'
      end
    end
  end
end
