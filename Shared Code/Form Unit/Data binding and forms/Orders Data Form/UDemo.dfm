inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Orders Data Form'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Data binding and forms'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Orders Data Form'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A grid, a record form and a navigator on one data source, with KPI tiles bound by the data binder'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    Width = 240
    object GridCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 12
      Width = 212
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
      Text = '<b>Grid</b>'
    end
    object IndicatorCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 212
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Record indicator'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AggregatesCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 64
      Width = 212
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Aggregates in the footer'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SearchCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 212
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Find by typing in the grid'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StretchCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 120
      Width = 212
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Stretch the last column'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BooleanCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 148
      Width = 212
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Boolean field as a check box'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MultiCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 176
      Width = 212
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Select several rows (Ctrl+click)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ShareText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 230
      Width = 212
      Height = 100
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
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
      Text = 'The grid, the editors and the navigator share one TDataSource; there is no adapter component. Type in the customer field to search the customers.'
    end
    object OrderCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 344
      Width = 212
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
      Text = '<b>Current order</b>'
    end
    object StatusText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 368
      Width = 212
      Height = 40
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
      Text = ''
    end
    object SelectionCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 422
      Width = 212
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
      Text = '<b>Selected records</b>'
    end
    object SelectionText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 446
      Width = 212
      Height = 24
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
      Text = 'Nothing selected.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FormPanel: TTMSFNCPanel
      Align = alRight
      Left = 524
      Top = 0
      Width = 300
      Height = 616
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object FormCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 12
        Width = 268
        Height = 22
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Order</b>'
      end
      object FormScroll: TTMSFNCScrollBox
        Align = alClient
        Left = 16
        Top = 34
        Width = 268
        Height = 582
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        HorizontalScrolling = False
        Appearance.Fill.Kind = gfkNone
        Appearance.Stroke.Kind = gskNone
        object FormStack: TTMSFNCStackPanel
          Left = 0
          Top = 0
          Width = 268
          Height = 100
          Gap = 2
          SizeToContent = True
          ContentPadding.Top = 4
          ContentPadding.Bottom = 8
          Appearance.Stroke.Kind = gskNone
          object NumberLabel: TTMSFNCHTMLText
            Left = 0
            Top = 2
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Order number'
          end
          object NumberEdit: TTMSFNCEdit
            Left = 0
            Top = 24
            Width = 268
            Height = 28
            AutoSize = False
            DataField = 'Number'
          end
          object CustomerLabel: TTMSFNCHTMLText
            Left = 0
            Top = 56
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Customer (type to search)'
          end
          object CustomerEdit: TTMSFNCEdit
            Left = 0
            Top = 78
            Width = 268
            Height = 28
            AutoSize = False
            Lookup.Enabled = True
            Lookup.ListField = 'Company'
            Lookup.KeyField = 'CustomerID'
            Lookup.MatchMode = elmContains
            Lookup.HighlightMatch = True
            Lookup.EmptyText = 'No customer matches'
            DataField = 'CustomerID'
          end
          object DateLabel: TTMSFNCHTMLText
            Left = 0
            Top = 110
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Order date'
          end
          object DateEdit: TTMSFNCDatePicker
            Left = 0
            Top = 132
            Width = 268
            Height = 28
            DataField = 'OrderDate'
          end
          object CarrierLabel: TTMSFNCHTMLText
            Left = 0
            Top = 164
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Carrier'
          end
          object CarrierCombo: TTMSFNCComboBox
            Left = 0
            Top = 186
            Width = 268
            Height = 28
            Items.Strings = (
              'Post'
              'Courier'
              'Express'
              'Pick-up')
            DataField = 'Carrier'
          end
          object TotalLabel: TTMSFNCHTMLText
            Left = 0
            Top = 218
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Total'
          end
          object TotalEdit: TTMSFNCEdit
            Left = 0
            Top = 240
            Width = 268
            Height = 28
            AutoSize = False
            DataField = 'Total'
          end
          object DoneLabel: TTMSFNCHTMLText
            Left = 0
            Top = 272
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Done'
          end
          object DoneTrack: TTMSFNCTrackBar
            Left = 0
            Top = 294
            Width = 268
            Height = 28
            Max = 100.000000000000000000
            DataField = 'Progress'
          end
          object PaidLabel: TTMSFNCHTMLText
            Left = 0
            Top = 326
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Paid'
          end
          object PaidHolder: TTMSFNCPanel
            Left = 0
            Top = 348
            Width = 268
            Height = 24
            TabStop = False
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Header.Visible = False
            object PaidSwitch: TTMSFNCSwitch
              Align = alLeft
              Left = 0
              Top = 0
              Width = 48
              Height = 24
              DataField = 'Paid'
            end
          end
          object PriorityCheck: TTMSFNCCheckBox
            Left = 0
            Top = 374
            Width = 268
            Height = 28
            Text = 'Priority order'
            ValueChecked = 'Y'
            ValueUnchecked = 'N'
            DataField = 'Priority'
          end
          object NoteLabel: TTMSFNCHTMLText
            Left = 0
            Top = 406
            Width = 268
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 2
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Note (read-only HTML)'
          end
          object NoteText: TTMSFNCHTMLText
            Left = 0
            Top = 428
            Width = 268
            Height = 40
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            DataField = 'Note'
            Text = ''
          end
        end
      end
    end
    object KpiRow: TTMSFNCStackPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 508
      Height = 64
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 8
      Orientation = spnoHorizontal
      Appearance.Stroke.Kind = gskNone
      Appearance.Fill.Kind = gfkNone
      object OrdersTile: TTMSFNCPanel
        Left = 0
        Top = 0
        Width = 160
        Height = 64
        TabStop = False
        Header.Visible = False
        object OrdersTileCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 6
          Width = 128
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Orders'
        end
        object OrdersValue: TTMSFNCHTMLText
          Align = alClient
          Left = 16
          Top = 26
          Width = 128
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 6
          TabStop = False
          Font.Height = -18
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = ''
        end
      end
      object RevenueTile: TTMSFNCPanel
        Left = 168
        Top = 0
        Width = 160
        Height = 64
        TabStop = False
        Header.Visible = False
        object RevenueTileCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 6
          Width = 128
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Revenue'
        end
        object RevenueValue: TTMSFNCHTMLText
          Align = alClient
          Left = 16
          Top = 26
          Width = 128
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 6
          TabStop = False
          Font.Height = -18
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = ''
        end
      end
      object PaidTile: TTMSFNCPanel
        Left = 336
        Top = 0
        Width = 160
        Height = 64
        TabStop = False
        Header.Visible = False
        object PaidTileCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 6
          Width = 128
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Paid'
        end
        object PaidValue: TTMSFNCHTMLText
          Align = alClient
          Left = 16
          Top = 26
          Width = 128
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 6
          TabStop = False
          Font.Height = -18
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = ''
        end
      end
    end
    object Navigator: TTMSFNCDataNavigator
      Align = alTop
      Left = 0
      Top = 72
      Width = 508
      Height = 36
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 8
    end
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 116
      Width = 508
      Height = 500
      OnSelectCell = SelectionChanged
    end
  end
  object Binder: TTMSFNCDataBinder
    Left = 24
    Top = 24
  end
end
