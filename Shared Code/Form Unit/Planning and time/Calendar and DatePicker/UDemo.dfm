inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Calendar and DatePicker'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Planning and time'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Calendar and DatePicker'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Date selection, navigation modes, badges and an own look'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SyncSettingsCaption: TTMSFNCHTMLText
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
      Text = '<b>Left calendar</b>'
    end
    object MultiSelectCheck: TTMSFNCCheckBox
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
      Text = 'Select several dates'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SwipeCheck: TTMSFNCCheckBox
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
      Text = 'Swipe on the header'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NavigationLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 100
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
      Text = 'The arrows move by'
    end
    object NavigationCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 120
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Focused date'
        'Month'
        'Year'
        'Ten years (custom)')
      ItemIndex = 1
      OnChange = SettingChange
    end
    object LookSettingsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 164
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
      Text = '<b>Right calendar</b>'
    end
    object ColorsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 188
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Own colors'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditableCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 216
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Type a date in the picker'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ArrowLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 252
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
      Text = 'Header arrows'
    end
    object ArrowCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 272
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        'Arrow'
        'Triangle'
        'Bitmap'
        'Custom drawn')
      ItemIndex = 0
      OnChange = SettingChange
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object SyncColumn: TTMSFNCPanel
      Align = alLeft
      Left = 16
      Top = 16
      Width = 340
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object SyncCaption: TTMSFNCHTMLText
        Top = 0
        Width = 340
        Height = 22
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        Font.Height = -13
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Calendar and date picker in sync</b>'
      end
      object SyncCalendar: TTMSFNCCalendar
          ParentDoubleBuffered = False
          DoubleBuffered = True
          Header.Arrow.ArrowLeftBitmap = <>
          Header.Arrow.ArrowRightBitmap = <>
          Header.Font.Charset = DEFAULT_CHARSET
          Header.Font.Height = -11
          Header.Font.Name = 'Tahoma'
          Header.Font.Style = []
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Height = -11
          Footer.Font.Name = 'Tahoma'
          Footer.Font.Style = []
          WeekNumberAppearance.Font.Charset = DEFAULT_CHARSET
          WeekNumberAppearance.Font.Height = -11
          WeekNumberAppearance.Font.Name = 'Tahoma'
          WeekNumberAppearance.Font.Style = []
          DayNameAppearance.Font.Charset = DEFAULT_CHARSET
          DayNameAppearance.Font.Height = -11
          DayNameAppearance.Font.Name = 'Tahoma'
          DayNameAppearance.Font.Style = []
          DateAppearance.Font.Charset = DEFAULT_CHARSET
          DateAppearance.Font.Height = -11
          DateAppearance.Font.Name = 'Tahoma'
          DateAppearance.Font.Style = []
          DateAppearance.SelectedFont.Charset = DEFAULT_CHARSET
          DateAppearance.SelectedFont.Height = -11
          DateAppearance.SelectedFont.Name = 'Tahoma'
          DateAppearance.SelectedFont.Style = []
          DateAppearance.DisabledFont.Charset = DEFAULT_CHARSET
          DateAppearance.DisabledFont.Height = -11
          DateAppearance.DisabledFont.Name = 'Tahoma'
          DateAppearance.DisabledFont.Style = []
          DateAppearance.DateBeforeFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateBeforeFont.Height = -11
          DateAppearance.DateBeforeFont.Name = 'Tahoma'
          DateAppearance.DateBeforeFont.Style = []
          DateAppearance.DateAFterFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateAFterFont.Height = -11
          DateAppearance.DateAFterFont.Name = 'Tahoma'
          DateAppearance.DateAFterFont.Style = []
          DateAppearance.TodayFont.Charset = DEFAULT_CHARSET
          DateAppearance.TodayFont.Height = -11
          DateAppearance.TodayFont.Name = 'Tahoma'
          DateAppearance.TodayFont.Style = []
          DateAppearance.BadgeFont.Charset = DEFAULT_CHARSET
          DateAppearance.BadgeFont.Height = -9
          DateAppearance.BadgeFont.Name = 'Tahoma'
          DateAppearance.BadgeFont.Style = []
        Top = 30
        Width = 340
        Height = 280
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        OnSelectDate = SyncCalendarSelectDate
        OnSelectMultiDate = SyncCalendarSelectMultiDate
        OnYearChanged = SyncCalendarYearChanged
        OnMonthChanged = SyncCalendarMonthChanged
        OnCustomNavigation = SyncCalendarCustomNavigation
      end
      object SyncPicker: TTMSFNCDatePicker
          ParentDoubleBuffered = False
          DoubleBuffered = True
          FirstDay = 1
          BadgeSize = 14
          Header.Arrow.ArrowLeftBitmap = <>
          Header.Arrow.ArrowRightBitmap = <>
          Header.Font.Charset = DEFAULT_CHARSET
          Header.Font.Height = -11
          Header.Font.Name = 'Tahoma'
          Header.Font.Style = []
          Footer.Fill.Color = 15000804
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'Tahoma'
          Footer.Font.Style = []
          DropDownWidth = 200.000000000000000000
          DropDownHeight = 180.000000000000000000
          WeekNumberAppearance.Font.Charset = DEFAULT_CHARSET
          WeekNumberAppearance.Font.Color = clWindowText
          WeekNumberAppearance.Font.Height = -11
          WeekNumberAppearance.Font.Name = 'Tahoma'
          WeekNumberAppearance.Font.Style = []
          WeekNumberAppearance.Fill.Color = -1
          DateAppearance.Fill.Color = -1
          DateAppearance.Font.Charset = DEFAULT_CHARSET
          DateAppearance.Font.Color = clWindowText
          DateAppearance.Font.Height = -11
          DateAppearance.Font.Name = 'Tahoma'
          DateAppearance.Font.Style = []
          DateAppearance.SelectedFill.Color = 16748574
          DateAppearance.SelectedFont.Charset = DEFAULT_CHARSET
          DateAppearance.SelectedFont.Height = -11
          DateAppearance.SelectedFont.Name = 'Tahoma'
          DateAppearance.SelectedFont.Style = []
          DateAppearance.SelectedStroke.Color = 16748574
          DateAppearance.DisabledFill.Color = -1
          DateAppearance.DisabledFont.Charset = DEFAULT_CHARSET
          DateAppearance.DisabledFont.Color = 13882323
          DateAppearance.DisabledFont.Height = -11
          DateAppearance.DisabledFont.Name = 'Tahoma'
          DateAppearance.DisabledFont.Style = []
          DateAppearance.DateBeforeFill.Color = -1
          DateAppearance.DateBeforeFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateBeforeFont.Color = clMedGray
          DateAppearance.DateBeforeFont.Height = -11
          DateAppearance.DateBeforeFont.Name = 'Tahoma'
          DateAppearance.DateBeforeFont.Style = []
          DateAppearance.DateAfterFill.Color = -1
          DateAppearance.DateAFterFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateAFterFont.Color = clMedGray
          DateAppearance.DateAFterFont.Height = -11
          DateAppearance.DateAFterFont.Name = 'Tahoma'
          DateAppearance.DateAFterFont.Style = []
          DateAppearance.TodayFill.Color = -1
          DateAppearance.TodayFont.Charset = DEFAULT_CHARSET
          DateAppearance.TodayFont.Color = clRed
          DateAppearance.TodayFont.Height = -11
          DateAppearance.TodayFont.Name = 'Tahoma'
          DateAppearance.TodayFont.Style = []
          DateAppearance.BadgeFill.Color = clRed
          DateAppearance.BadgeFont.Charset = DEFAULT_CHARSET
          DateAppearance.BadgeFont.Height = -9
          DateAppearance.BadgeFont.Name = 'Tahoma'
          DateAppearance.BadgeFont.Style = []
          DateAppearance.BadgeStroke.Color = clRed
          DayNameAppearance.Fill.Color = -1
          DayNameAppearance.Font.Charset = DEFAULT_CHARSET
          DayNameAppearance.Font.Color = clWindowText
          DayNameAppearance.Font.Height = -11
          DayNameAppearance.Font.Name = 'Tahoma'
          DayNameAppearance.Font.Style = []
        Top = 322
        Width = 200
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 140
        Margins.Bottom = 0
        Align = alTop
        OnDateSelected = SyncPickerDateSelected
        OnYearChanged = SyncPickerYearChanged
        OnMonthChanged = SyncPickerMonthChanged
        OnCustomNavigation = SyncPickerCustomNavigation
      end
      object SelectedCaption: TTMSFNCHTMLText
        Top = 370
        Width = 340
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        Font.Height = -13
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Selected dates'
      end
      object SelectedList: TTMSFNCListBox

        Top = 394
        Width = 340
        Height = 140
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
      end
    end
    object LookColumn: TTMSFNCPanel
      Align = alLeft
      Left = 24
      Top = 16
      Width = 340
      Height = 568
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object LookCaption: TTMSFNCHTMLText
        Top = 0
        Width = 340
        Height = 22
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        Font.Height = -13
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Badges and an own look</b>'
      end
      object LookCalendar: TTMSFNCCalendar
          ParentDoubleBuffered = False
          DoubleBuffered = True
          ParentShowHint = False
          Header.Arrow.ArrowLeftBitmap = <
            item
              BitmapName = 'left_32.png'
            end>
          Header.Arrow.ArrowRightBitmap = <
            item
              BitmapName = 'right_32.png'
            end>
          Header.Font.Charset = DEFAULT_CHARSET
          Header.Font.Height = -11
          Header.Font.Name = 'Tahoma'
          Header.Font.Style = []
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Height = -11
          Footer.Font.Name = 'Tahoma'
          Footer.Font.Style = []
          WeekNumberAppearance.Visible = True
          WeekNumberAppearance.Font.Charset = DEFAULT_CHARSET
          WeekNumberAppearance.Font.Height = -11
          WeekNumberAppearance.Font.Name = 'Tahoma'
          WeekNumberAppearance.Font.Style = []
          DayNameAppearance.Font.Charset = DEFAULT_CHARSET
          DayNameAppearance.Font.Height = -11
          DayNameAppearance.Font.Name = 'Tahoma'
          DayNameAppearance.Font.Style = []
          DateAppearance.Font.Charset = DEFAULT_CHARSET
          DateAppearance.Font.Height = -11
          DateAppearance.Font.Name = 'Tahoma'
          DateAppearance.Font.Style = []
          DateAppearance.SelectedFont.Charset = DEFAULT_CHARSET
          DateAppearance.SelectedFont.Height = -11
          DateAppearance.SelectedFont.Name = 'Tahoma'
          DateAppearance.SelectedFont.Style = []
          DateAppearance.DisabledFont.Charset = DEFAULT_CHARSET
          DateAppearance.DisabledFont.Height = -11
          DateAppearance.DisabledFont.Name = 'Tahoma'
          DateAppearance.DisabledFont.Style = []
          DateAppearance.ShowDaysBefore = True
          DateAppearance.ShowDaysAfter = True
          DateAppearance.DateBeforeFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateBeforeFont.Height = -11
          DateAppearance.DateBeforeFont.Name = 'Tahoma'
          DateAppearance.DateBeforeFont.Style = []
          DateAppearance.DateAFterFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateAFterFont.Height = -11
          DateAppearance.DateAFterFont.Name = 'Tahoma'
          DateAppearance.DateAFterFont.Style = []
          DateAppearance.TodayFont.Charset = DEFAULT_CHARSET
          DateAppearance.TodayFont.Height = -11
          DateAppearance.TodayFont.Name = 'Tahoma'
          DateAppearance.TodayFont.Style = []
          DateAppearance.BadgeFont.Charset = DEFAULT_CHARSET
          DateAppearance.BadgeFont.Height = -9
          DateAppearance.BadgeFont.Name = 'Tahoma'
          DateAppearance.BadgeFont.Style = []
        Top = 30
        Width = 340
        Height = 280
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        ShowHint = True
        BitmapContainer = Images
        OnCustomArrowDraw = LookArrowDraw
      end
      object LookPicker: TTMSFNCDatePicker
          ParentDoubleBuffered = False
          DoubleBuffered = True
          ParentShowHint = False
          FirstDay = 1
          BadgeSize = 14
          Header.Arrow.ArrowLeftBitmap = <
            item
              BitmapName = 'left_32.png'
            end>
          Header.Arrow.ArrowRightBitmap = <
            item
              BitmapName = 'right_32.png'
            end>
          Header.Font.Charset = DEFAULT_CHARSET
          Header.Font.Height = -11
          Header.Font.Name = 'Tahoma'
          Header.Font.Style = []
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Height = -11
          Footer.Font.Name = 'Tahoma'
          Footer.Font.Style = []
          DropDownWidth = 200.000000000000000000
          DropDownHeight = 180.000000000000000000
          WeekNumberAppearance.Font.Charset = DEFAULT_CHARSET
          WeekNumberAppearance.Font.Height = -11
          WeekNumberAppearance.Font.Name = 'Tahoma'
          WeekNumberAppearance.Font.Style = []
          DateAppearance.Font.Charset = DEFAULT_CHARSET
          DateAppearance.Font.Height = -11
          DateAppearance.Font.Name = 'Tahoma'
          DateAppearance.Font.Style = []
          DateAppearance.SelectedFont.Charset = DEFAULT_CHARSET
          DateAppearance.SelectedFont.Height = -11
          DateAppearance.SelectedFont.Name = 'Tahoma'
          DateAppearance.SelectedFont.Style = []
          DateAppearance.DisabledFont.Charset = DEFAULT_CHARSET
          DateAppearance.DisabledFont.Height = -11
          DateAppearance.DisabledFont.Name = 'Tahoma'
          DateAppearance.DisabledFont.Style = []
          DateAppearance.ShowDaysBefore = True
          DateAppearance.ShowDaysAfter = True
          DateAppearance.DateBeforeFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateBeforeFont.Height = -11
          DateAppearance.DateBeforeFont.Name = 'Tahoma'
          DateAppearance.DateBeforeFont.Style = []
          DateAppearance.DateAFterFont.Charset = DEFAULT_CHARSET
          DateAppearance.DateAFterFont.Height = -11
          DateAppearance.DateAFterFont.Name = 'Tahoma'
          DateAppearance.DateAFterFont.Style = []
          DateAppearance.TodayFont.Charset = DEFAULT_CHARSET
          DateAppearance.TodayFont.Height = -11
          DateAppearance.TodayFont.Name = 'Tahoma'
          DateAppearance.TodayFont.Style = []
          DateAppearance.BadgeFill.Color = clRed
          DateAppearance.BadgeFont.Charset = DEFAULT_CHARSET
          DateAppearance.BadgeFont.Height = -9
          DateAppearance.BadgeFont.Name = 'Tahoma'
          DateAppearance.BadgeFont.Style = []
          DateAppearance.BadgeStroke.Color = clRed
          DayNameAppearance.Font.Charset = DEFAULT_CHARSET
          DayNameAppearance.Font.Height = -11
          DayNameAppearance.Font.Name = 'Tahoma'
          DayNameAppearance.Font.Style = []
        Top = 322
        Width = 200
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 140
        Margins.Bottom = 0
        Align = alTop
        ShowHint = True
        BitmapContainer = Images
        OnCustomArrowDraw = LookArrowDraw
      end
      object BadgeNote: TTMSFNCHTMLText
        Top = 370
        Width = 340
        Height = 40
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        TextRole = gtrSecondary
        Font.Height = -12
        WordWrapping = True
        VerticalTextAlign = gtaLeading
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Hover a badge for its event: birthdays in red, meetings in yellow.'
      end
    end
  end
  object Images: TTMSFNCBitmapContainer
    Left = 217
    Top = 321
    Width = 26
    Height = 26
    Visible = True
    Items = <
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000200000
          00200806000000737A7AF4000000097048597300000B1200000B1201D2DD7EFC
          00000A4F6943435050686F746F73686F70204943432070726F66696C65000078
          DA9D53675453E9163DF7DEF4424B8880944B6F5215082052428B801491262A21
          09104A8821A1D91551C1114545041BC8A088038E8E808C15512C0C8A0AD807E4
          21A28E83A3888ACAFBE17BA36BD6BCF7E6CDFEB5D73EE7ACF39DB3CF07C0080C
          9648335135800CA9421E11E083C7C4C6E1E42E40810A2470001008B3642173FD
          230100F87E3C3C2B22C007BE000178D30B0800C04D9BC0301C87FF0FEA42995C
          01808401C07491384B08801400407A8E42A600404601809D98265300A0040060
          CB6362E300502D0060277FE6D300809DF8997B01005B94211501A09100201365
          884400683B00ACCF568A450058300014664BC43900D82D00304957664800B0B7
          00C0CE100BB200080C00305188852900047B0060C8232378008499001446F257
          3CF12BAE10E72A00007899B23CB9243945815B082D710757572E1E28CE49172B
          14366102619A402EC27999193281340FE0F3CC0000A0911511E083F3FD78CE0E
          AECECE368EB60E5F2DEABF06FF226262E3FEE5CFAB70400000E1747ED1FE2C2F
          B31A803B06806DFEA225EE04685E0BA075F78B66B20F40B500A0E9DA57F370F8
          7E3C3C45A190B9D9D9E5E4E4D84AC4425B61CA577DFE67C25FC057FD6CF97E3C
          FCF7F5E0BEE22481325D814704F8E0C2CCF44CA51CCF92098462DCE68F47FCB7
          0BFFFC1DD322C44962B9582A14E35112718E449A8CF332A52289429229C525D2
          FF64E2DF2CFB033EDF3500B06A3E017B912DA85D6303F64B27105874C0E2F700
          00F2BB6FC1D4280803806883E1CF77FFEF3FFD47A02500806649927100005E44
          242E54CAB33FC708000044A0812AB0411BF4C1182CC0061CC105DCC10BFC6036
          844224C4C24210420A64801C726029AC82422886CDB01D2A602FD4401D34C051
          688693700E2EC255B80E3D700FFA61089EC128BC81090441C808136121DA8801
          628A58238E08179985F821C14804128B2420C9881451224B91354831528A5420
          55481DF23D720239875C46BA913BC8003282FC86BC47319481B2513DD40CB543
          B9A8371A8446A20BD06474319A8F16A09BD072B41A3D8C36A1E7D0AB680FDA8F
          3E43C730C0E8180733C46C302EC6C342B1382C099363CBB122AC0CABC61AB056
          AC03BB89F563CFB17704128145C0093604774220611E4148584C584ED848A820
          1C243411DA093709038451C2272293A84BB426BA11F9C4186232318758482C23
          D6128F132F107B8843C437241289433227B9900249B1A454D212D246D26E5223
          E92CA99B34481A2393C9DA646BB20739942C202BC885E49DE4C3E433E41BE421
          F25B0A9D624071A4F853E22852CA6A4A19E510E534E5066598324155A39A52DD
          A8A15411358F5A42ADA1B652AF5187A81334759A39CD8316494BA5ADA295D31A
          681768F769AFE874BA11DD951E4E97D057D2CBE947E897E803F4770C0D861583
          C7886728199B18071867197718AF984CA619D38B19C754303731EB98E7990F99
          6F55582AB62A7C1591CA0A954A9526951B2A2F54A9AAA6AADEAA0B55F355CB54
          8FA95E537DAE46553353E3A909D496AB55AA9D50EB531B5367A93BA887AA67A8
          6F543FA47E59FD890659C34CC34F43A451A0B15FE3BCC6200B6319B3782C216B
          0DAB86758135C426B1CDD97C762ABB98FD1DBB8B3DAAA9A13943334A3357B352
          F394663F07E39871F89C744E09E728A797F37E8ADE14EF29E2291BA6344CB931
          655C6BAA96979658AB48AB51AB47EBBD36AEEDA79DA6BD45BB59FB810E41C74A
          275C2747678FCE059DE753D953DDA70AA7164D3D3AF5AE2EAA6BA51BA1BB4477
          BF6EA7EE989EBE5E809E4C6FA7DE79BDE7FA1C7D2FFD54FD6DFAA7F5470C5806
          B30C2406DB0CCE183CC535716F3C1D2FC7DBF151435DC34043A561956197E184
          91B9D13CA3D5468D460F8C69C65CE324E36DC66DC6A326062621264B4DEA4DEE
          9A524DB9A629A63B4C3B4CC7CDCCCDA2CDD699359B3D31D732E79BE79BD79BDF
          B7605A785A2CB6A8B6B86549B2E45AA659EEB6BC6E855A3959A558555A5DB346
          AD9DAD25D6BBADBBA711A7B94E934EAB9ED667C3B0F1B6C9B6A9B719B0E5D806
          DBAEB66DB67D6167621767B7C5AEC3EE93BD937DBA7D8DFD3D070D87D90EAB1D
          5A1D7E73B472143A563ADE9ACE9CEE3F7DC5F496E92F6758CF10CFD833E3B613
          CB29C4699D539BD347671767B97383F3888B894B82CB2E973E2E9B1BC6DDC8BD
          E44A74F5715DE17AD2F59D9BB39BC2EDA8DBAFEE36EE69EE87DC9FCC349F299E
          593373D0C3C843E051E5D13F0B9F95306BDFAC7E4F434F8167B5E7232F632F91
          57ADD7B0B7A577AAF761EF173EF63E729FE33EE33C37DE32DE595FCC37C0B7C8
          B7CB4FC36F9E5F85DF437F23FF64FF7AFFD100A78025016703898141815B02FB
          F87A7C21BF8E3F3ADB65F6B2D9ED418CA0B94115418F82AD82E5C1AD2168C8EC
          90AD21F7E798CE91CE690E85507EE8D6D00761E6618BC37E0C2785878557863F
          8E7088581AD131973577D1DC4373DF44FA449644DE9B67314F39AF2D4A352A3E
          AA2E6A3CDA37BA34BA3FC62E6659CCD5589D58496C4B1C392E2AAE366E6CBEDF
          FCEDF387E29DE20BE37B17982FC85D7079A1CEC2F485A716A92E122C3A96404C
          884E3894F041102AA8168C25F21377258E0A79C21DC267222FD136D188D8435C
          2A1E4EF2482A4D7A92EC91BC357924C533A52CE5B98427A990BC4C0D4CDD9B3A
          9E169A76206D323D3ABD31839291907142AA214D93B667EA67E66676CBAC6585
          B2FEC56E8BB72F1E9507C96BB390AC05592D0AB642A6E8545A28D72A07B26765
          5766BFCD89CA3996AB9E2BCDEDCCB3CADB90379CEF9FFFED12C212E192B6A586
          4B572D1D58E6BDAC6A39B23C7179DB0AE315052B865606AC3CB88AB62A6DD54F
          ABED5797AE7EBD267A4D6B815EC1CA82C1B5016BEB0B550AE5857DEBDCD7ED5D
          4F582F59DFB561FA869D1B3E15898AAE14DB1797157FD828DC78E51B876FCABF
          99DC94B4A9ABC4B964CF66D266E9E6DE2D9E5B0E96AA97E6970E6E0DD9DAB40D
          DF56B4EDF5F645DB2F97CD28DBBB83B643B9A3BF3CB8BC65A7C9CECD3B3F54A4
          54F454FA5436EED2DDB561D7F86ED1EE1B7BBCF634ECD5DB5BBCF7FD3EC9BEDB
          5501554DD566D565FB49FBB3F73FAE89AAE9F896FB6D5DAD4E6D71EDC703D203
          FD07230EB6D7B9D4D51DD23D54528FD62BEB470EC71FBEFE9DEF772D0D360D55
          8D9CC6E223704479E4E9F709DFF71E0D3ADA768C7BACE107D31F761D671D2F6A
          429AF29A469B539AFB5B625BBA4FCC3ED1D6EADE7AFC47DB1F0F9C343C59794A
          F354C969DAE982D39367F2CF8C9D959D7D7E2EF9DC60DBA2B67BE763CEDF6A0F
          6FEFBA1074E1D245FF8BE73BBC3BCE5CF2B874F2B2DBE51357B8579AAF3A5F6D
          EA74EA3CFE93D34FC7BB9CBB9AAEB95C6BB9EE7ABDB57B66F7E91B9E37CEDDF4
          BD79F116FFD6D59E393DDDBDF37A6FF7C5F7F5DF16DD7E7227FDCECBBBD97727
          EEADBC4FBC5FF440ED41D943DD87D53F5BFEDCD8EFDC7F6AC077A0F3D1DC47F7
          068583CFFE91F58F0F43058F998FCB860D86EB9E383E3939E23F72FDE9FCA743
          CF64CF269E17FEA2FECBAE17162F7EF8D5EBD7CED198D1A197F29793BF6D7CA5
          FDEAC0EB19AFDBC6C2C61EBEC97833315EF456FBEDC177DC771DEFA3DF0F4FE4
          7C207F28FF68F9B1F553D0A7FB93199393FF040398F3FC63332DDB0000052A49
          44415478DABD574B6C545518FECEBC5FD276988E81CE50481B42520A94D28901
          1F2546C596443389893B5CB8918D02B23031CAC2B09005918D0B49203E769E85
          313171835182686D2D431F74A82D062B6A1F33403BED4C67EE3D9E739FE77686
          1268E024B7E7CE7FCF39DFF7BF4F09630C0F333EBF56877C1EACA10124E88BE3
          DA5805E224C21F712421C642065D4E006B011F1FF4DED066F230044EFD104F7B
          7DCB941086B7F7DE210F7C80345625C081B4F9957DEF5BB26F2E7D94F67897E9
          5BA95BF8B4AF09479ECE3F3E023A7899F6A43E447EE9575C1EFA9E13C83D1E02
          02DCEDA970F0F7909D3989C6F07EFC32FC238E3E33F7E809F09176B955FA72EA
          08B2B3A7B4388A069FC26FC3FD38F6DCEC232790262E95BED47518E37367F806
          02C683AF2EB01D5746B238D63DF34809A4F9445F481DC2C4EC5923C7B45D087B
          9B3134F60F8EEF9F5E3B81EBCB67AA3E089F33E6A2CF77BD86C9DC171AB09CCB
          7EF77A8C5D2F80782A6BC1AF4D4080ABAA8B76771EC4CDFCD78654AA227CB85D
          01F46C98C44D9C7D28E04D78139F5C6CA92620C02B8A873EBBBB1B53F9EF24B3
          AFE0A1953BE83F0CB738169B9E25D59BC5D644C3015C1CF8C94940032FFBE8DE
          8E2EDCBA73812FB53566069626E17B2C38A283E9D0CC28C1FA3E7136A9A181A2
          700BAC7F11177FFFD92620C0CB253F4DED6AC3F4FCE55A2A5B8A4B4C24AD1D9E
          5DF1DB691DA50C2463DDB83438A01310D15E2A0669E78E66E416328EFD569268
          98BAB6220D2D93386D64692C6D33A9C33016CA25824DF17DB83C3004F2F185C6
          7471314477B537E2F6E2B8A44D2DCDAA62B16A5856AA320231E20128150992F1
          3DE81B9C0039F1ED16D6DE16C242F12F433B7D1D23AB1C06EB2C7BBDC4C0F48E
          1D279263B8B0B8449088EF407F660AE4DD2F3BD29127EED26473012A5B82C7CB
          5620AFAEB2F36B4DD5ABE262A940D014DF8AC1A139907323EB0223832D3DA1C8
          3C4D6E5A84A216E0F3333DA28D9401B1B389C1E97FF3E261AD37ADC3FF3066E6
          917D4311E709021B1A3723335CD083F0DC709D6F34D37230185AA0C964011541
          22A0A256263029D02CFB5AE1C28CD57C85E917B37C327D1601582913C4621B30
          3AA2E8048E7FB51B4D891BF87B6A4B3A105CA489C4BC4582184E95A1B53A60E5
          BB6D62625887392CA693148404F872C905E2628846A3C88EFA9C0422F54A203B
          DCDAE3F72FD1A6E45D5E303889A0BA222988A5C55A467D7D08E3D93A270131C2
          758AEBFA48EBAB5E5F895B22878AB2A4C9FD21D5724671DECDB558133E22EBBC
          98C836561330877087C753A66DDBDD98CBFDA969EE0B291A8352C10D7F584134
          B26B4D24AE6472F726E08F28A1C9B1D6032E7785EE68F762766E52D3DE1754B0
          BCE8C693F16DC85C5DB093DC1A763EC845DC91D0C4EE13F724205BC2E552E8CE
          9D7E4CCF8C5BF2586C0B86AE2ADA71CDAD933EBB0239C87039966BD511A20532
          51EF4BC024C135A21D1D01FC3733A6C9EA1B781A0DFBF47668A49C9575A6B6A6
          C0D1BA99FD1DB8BF0564127CA29DBB83F8777A9407513D4FA306614AA2199C38
          BB25317BBFD9A4CC4E04D8355926B0A73372DFA0E91F5848AB0C34B5278CDCFC
          1F9818DB681DA71D69F505D3EB724C488EB1FBD28311B048282E9A4A85D0D7B7
          E820603B185277922E93720B373A5ECD5B313797C872F1B8F9E39166EDFDD0C9
          6DBDD18DE1CFC459A70F0D24B84C44A3B89D96A559C8D4A3E73BB50060552D52
          B2C02AE06EE35D4473883F5E53DE7B78F3EB5B53B113A7DFE8DF690016F973DB
          20A048337BE77C976A0213D3254639AF458098016A80931564649962E822CFE6
          BB6ACC8CADF2CFC7FFFC04C2648127896A0000000049454E44AE426082}
        Name = 'left_32.png'
        Tag = 0
      end
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000200000
          00200806000000737A7AF4000000097048597300000B1200000B1201D2DD7EFC
          00000A4F6943435050686F746F73686F70204943432070726F66696C65000078
          DA9D53675453E9163DF7DEF4424B8880944B6F5215082052428B801491262A21
          09104A8821A1D91551C1114545041BC8A088038E8E808C15512C0C8A0AD807E4
          21A28E83A3888ACAFBE17BA36BD6BCF7E6CDFEB5D73EE7ACF39DB3CF07C0080C
          9648335135800CA9421E11E083C7C4C6E1E42E40810A2470001008B3642173FD
          230100F87E3C3C2B22C007BE000178D30B0800C04D9BC0301C87FF0FEA42995C
          01808401C07491384B08801400407A8E42A600404601809D98265300A0040060
          CB6362E300502D0060277FE6D300809DF8997B01005B94211501A09100201365
          884400683B00ACCF568A450058300014664BC43900D82D00304957664800B0B7
          00C0CE100BB200080C00305188852900047B0060C8232378008499001446F257
          3CF12BAE10E72A00007899B23CB9243945815B082D710757572E1E28CE49172B
          14366102619A402EC27999193281340FE0F3CC0000A0911511E083F3FD78CE0E
          AECECE368EB60E5F2DEABF06FF226262E3FEE5CFAB70400000E1747ED1FE2C2F
          B31A803B06806DFEA225EE04685E0BA075F78B66B20F40B500A0E9DA57F370F8
          7E3C3C45A190B9D9D9E5E4E4D84AC4425B61CA577DFE67C25FC057FD6CF97E3C
          FCF7F5E0BEE22481325D814704F8E0C2CCF44CA51CCF92098462DCE68F47FCB7
          0BFFFC1DD322C44962B9582A14E35112718E449A8CF332A52289429229C525D2
          FF64E2DF2CFB033EDF3500B06A3E017B912DA85D6303F64B27105874C0E2F700
          00F2BB6FC1D4280803806883E1CF77FFEF3FFD47A02500806649927100005E44
          242E54CAB33FC708000044A0812AB0411BF4C1182CC0061CC105DCC10BFC6036
          844224C4C24210420A64801C726029AC82422886CDB01D2A602FD4401D34C051
          688693700E2EC255B80E3D700FFA61089EC128BC81090441C808136121DA8801
          628A58238E08179985F821C14804128B2420C9881451224B91354831528A5420
          55481DF23D720239875C46BA913BC8003282FC86BC47319481B2513DD40CB543
          B9A8371A8446A20BD06474319A8F16A09BD072B41A3D8C36A1E7D0AB680FDA8F
          3E43C730C0E8180733C46C302EC6C342B1382C099363CBB122AC0CABC61AB056
          AC03BB89F563CFB17704128145C0093604774220611E4148584C584ED848A820
          1C243411DA093709038451C2272293A84BB426BA11F9C4186232318758482C23
          D6128F132F107B8843C437241289433227B9900249B1A454D212D246D26E5223
          E92CA99B34481A2393C9DA646BB20739942C202BC885E49DE4C3E433E41BE421
          F25B0A9D624071A4F853E22852CA6A4A19E510E534E5066598324155A39A52DD
          A8A15411358F5A42ADA1B652AF5187A81334759A39CD8316494BA5ADA295D31A
          681768F769AFE874BA11DD951E4E97D057D2CBE947E897E803F4770C0D861583
          C7886728199B18071867197718AF984CA619D38B19C754303731EB98E7990F99
          6F55582AB62A7C1591CA0A954A9526951B2A2F54A9AAA6AADEAA0B55F355CB54
          8FA95E537DAE46553353E3A909D496AB55AA9D50EB531B5367A93BA887AA67A8
          6F543FA47E59FD890659C34CC34F43A451A0B15FE3BCC6200B6319B3782C216B
          0DAB86758135C426B1CDD97C762ABB98FD1DBB8B3DAAA9A13943334A3357B352
          F394663F07E39871F89C744E09E728A797F37E8ADE14EF29E2291BA6344CB931
          655C6BAA96979658AB48AB51AB47EBBD36AEEDA79DA6BD45BB59FB810E41C74A
          275C2747678FCE059DE753D953DDA70AA7164D3D3AF5AE2EAA6BA51BA1BB4477
          BF6EA7EE989EBE5E809E4C6FA7DE79BDE7FA1C7D2FFD54FD6DFAA7F5470C5806
          B30C2406DB0CCE183CC535716F3C1D2FC7DBF151435DC34043A561956197E184
          91B9D13CA3D5468D460F8C69C65CE324E36DC66DC6A326062621264B4DEA4DEE
          9A524DB9A629A63B4C3B4CC7CDCCCDA2CDD699359B3D31D732E79BE79BD79BDF
          B7605A785A2CB6A8B6B86549B2E45AA659EEB6BC6E855A3959A558555A5DB346
          AD9DAD25D6BBADBBA711A7B94E934EAB9ED667C3B0F1B6C9B6A9B719B0E5D806
          DBAEB66DB67D6167621767B7C5AEC3EE93BD937DBA7D8DFD3D070D87D90EAB1D
          5A1D7E73B472143A563ADE9ACE9CEE3F7DC5F496E92F6758CF10CFD833E3B613
          CB29C4699D539BD347671767B97383F3888B894B82CB2E973E2E9B1BC6DDC8BD
          E44A74F5715DE17AD2F59D9BB39BC2EDA8DBAFEE36EE69EE87DC9FCC349F299E
          593373D0C3C843E051E5D13F0B9F95306BDFAC7E4F434F8167B5E7232F632F91
          57ADD7B0B7A577AAF761EF173EF63E729FE33EE33C37DE32DE595FCC37C0B7C8
          B7CB4FC36F9E5F85DF437F23FF64FF7AFFD100A78025016703898141815B02FB
          F87A7C21BF8E3F3ADB65F6B2D9ED418CA0B94115418F82AD82E5C1AD2168C8EC
          90AD21F7E798CE91CE690E85507EE8D6D00761E6618BC37E0C2785878557863F
          8E7088581AD131973577D1DC4373DF44FA449644DE9B67314F39AF2D4A352A3E
          AA2E6A3CDA37BA34BA3FC62E6659CCD5589D58496C4B1C392E2AAE366E6CBEDF
          FCEDF387E29DE20BE37B17982FC85D7079A1CEC2F485A716A92E122C3A96404C
          884E3894F041102AA8168C25F21377258E0A79C21DC267222FD136D188D8435C
          2A1E4EF2482A4D7A92EC91BC357924C533A52CE5B98427A990BC4C0D4CDD9B3A
          9E169A76206D323D3ABD31839291907142AA214D93B667EA67E66676CBAC6585
          B2FEC56E8BB72F1E9507C96BB390AC05592D0AB642A6E8545A28D72A07B26765
          5766BFCD89CA3996AB9E2BCDEDCCB3CADB90379CEF9FFFED12C212E192B6A586
          4B572D1D58E6BDAC6A39B23C7179DB0AE315052B865606AC3CB88AB62A6DD54F
          ABED5797AE7EBD267A4D6B815EC1CA82C1B5016BEB0B550AE5857DEBDCD7ED5D
          4F582F59DFB561FA869D1B3E15898AAE14DB1797157FD828DC78E51B876FCABF
          99DC94B4A9ABC4B964CF66D266E9E6DE2D9E5B0E96AA97E6970E6E0DD9DAB40D
          DF56B4EDF5F645DB2F97CD28DBBB83B643B9A3BF3CB8BC65A7C9CECD3B3F54A4
          54F454FA5436EED2DDB561D7F86ED1EE1B7BBCF634ECD5DB5BBCF7FD3EC9BEDB
          5501554DD566D565FB49FBB3F73FAE89AAE9F896FB6D5DAD4E6D71EDC703D203
          FD07230EB6D7B9D4D51DD23D54528FD62BEB470EC71FBEFE9DEF772D0D360D55
          8D9CC6E223704479E4E9F709DFF71E0D3ADA768C7BACE107D31F761D671D2F6A
          429AF29A469B539AFB5B625BBA4FCC3ED1D6EADE7AFC47DB1F0F9C343C59794A
          F354C969DAE982D39367F2CF8C9D959D7D7E2EF9DC60DBA2B67BE763CEDF6A0F
          6FEFBA1074E1D245FF8BE73BBC3BCE5CF2B874F2B2DBE51357B8579AAF3A5F6D
          EA74EA3CFE93D34FC7BB9CBB9AAEB95C6BB9EE7ABDB57B66F7E91B9E37CEDDF4
          BD79F116FFD6D59E393DDDBDF37A6FF7C5F7F5DF16DD7E7227FDCECBBBD97727
          EEADBC4FBC5FF440ED41D943DD87D53F5BFEDCD8EFDC7F6AC077A0F3D1DC47F7
          068583CFFE91F58F0F43058F998FCB860D86EB9E383E3939E23F72FDE9FCA743
          CF64CF269E17FEA2FECBAE17162F7EF8D5EBD7CED198D1A197F29793BF6D7CA5
          FDEAC0EB19AFDBC6C2C61EBEC97833315EF456FBEDC177DC771DEFA3DF0F4FE4
          7C207F28FF68F9B1F553D0A7FB93199393FF040398F3FC63332DDB0000056949
          44415478DABD975B6C944514C7FFB3DFF6B6DB82DD5E042C045ACA965E58CAD6
          2A1234FA62E28B0FEB9BD148820FBEA0A878413482784908A00FEA8B0FD490A8
          C154D4520B6A282AC46C5B6E85849822F446E316B6AD6E77BBDBDD3DCE37DF6D
          BEDD2E1A1A98E6EBDCE7FCE6CC3967661911414DBB8EAC1039D42AE319894CFF
          A7D799D98DD5754EC412214C4C804A4BC19E5E3D855B49CC00B8D5F4D1A9857C
          0986D9447E60DBC3A1F63B0EB0FFB7527AAE75149F069720399B1F787CC30E13
          E2DB93BB45CEC16E278087D6373D8AD2A2FBD019DCC921F24C883B02B0EFD732
          BABFF1218C4F1F87B7623B87781FA9A45340DC1180BD27CAE9DEC6168463BF0B
          03F5966FC30FC1FD48A71C015E6DBFFD00DD15B4B6C18BA9990B7C31066284DA
          B22D38DAF30928AD41DC56803DC72BA9A96E31A66707B98F32CD47F99235E59B
          F163B04D1D7253EF607B4E94CD8B80924ED4AD72239EBA618B216A5EED790A3F
          F71CE2F1236DF30E23ADCADF02F6C14F8BE8F98D973184CF6E09601936A373AC
          1AA9F48C8C0523822D2B7D02DD7D1D7038B22104C07BC716D346FF831899E812
          914E9E2CCAA4976D7D64A95B94610F931943AB4A1FC32FA7BBE15492360801F0
          EED125B471DD0318BA710C8A82AC1588FF3166B569219A895E752837224B2ED3
          DBC95A459F85250B1FC1A9333D70E6254C0801B0BBAB8A3634FB317CBD1B4A5E
          06BA6D19A3CF6642D6385DB2A188EC35089525EB113C7B11790571012100DE39
          B294D6FB9B30143AC93B489BA66F4FDBBF740273B49860421B4C67219395650C
          F314FBD0777E10058531E11D6C57C7726A6DAEC170A89737EAB3C44219BB956E
          C39C692EA5D9B4A195EF72D5E26CFF380A5DD100DBF9FD0A6AF1556124741E85
          456469131A8375BEA696AD25254E62730399B649D2789E17172E45FFC528D8DB
          DF555373531946437FA0C84DF6D959AAB66F33E786B3C65A24C95906072BC2F0
          A01B917F1604D85B875792AFD18DB1F1AB02C03278C30BD4B91ABE15E8485888
          394CB6035D556493AB8D4FC41914871BC3432E4423258186E6CB9DECCDF65AAA
          6F5070FDFA1877111286A85B14E4A791FAE860B2564C23370C4E77D91C1E9098
          71C0A90A1F7623162D0ED4FB2E776C6A9C4AB01D5F7BC95B9F40381CE6970743
          7E415A40907E6066AC9199328C4AB4E8C1887481A62624E12323259889B902F7
          545D691F1D59813D4F9E067BE3D06AAAF54E6172328AF9244B7B6433FA44CCC1
          039C1BA3C30B108F1705BC8D039D914965C60478FDAB7AAAF18E23F2F7ECBC00
          280D1496A44CA5C7A30E0D4C29E23BF7F03763416055C3C0E1E92925ADB69B00
          AF7DD9406B7D9E79090F47CE223EADA0C09D12BB4F4415A18232CF725CBC9042
          329927D42ECF31015EFDA289CC784F998198A4BA6184198EC70FDFB7A6187F85
          2E21DF95E22A57C488F2B26A9CEF9FE52F2367A0BA6EA02B1E51A273027CDC53
          E2E4178A83588E4802E4732989EC66C2E040B5DA4E4D6B542FBA62765756D4E2
          DCB938D269256BE75900DB0EFAECFB62C675AB9755FD30C9A1E41F2C9A6B507D
          6302931363A2FFEE8A3A9C3933A36A2CA7701BC0CB07D71A926D9E653CD59814
          7AE4DB4EBCFFB4A3E36E3CC18D78128B2AEBD1773AA64EBBA9701BC04B9FAFD3
          769671FF487150AFEB56907D4F514DDD35784A5622D83BCDC32C022DFEE2FFFC
          85D4DB17D1005E6CF35B378521DABC7DA4C391634F86A1B4B6BA100C46E150D2
          FF4BB80D60EB01BF5D802E5C65DAF74CAFEACCEAA7FA9553CA8DB2636B9B7F44
          9D17BE36FD6CDBF64B1DBC2DC9BF5929E7BE8934E5787EB3170EB4E80A605634
          E7F50F37F5C8C215BDCC3D022EFEE519ED5B0FB45CBADA1F7EE59BBD7F1ED505
          AAAFD3491D2025E52A433A0B20D7EF02A63D048DCFA1E7328CDC96D2F527E746
          39ADE7349716FE05B179C312A5F6AB040000000049454E44AE426082}
        Name = 'right_32.png'
        Tag = 0
      end>
  end
end
