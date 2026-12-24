inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - SearchList'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'SearchList and SearchEdit'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Type to filter the lists, with a result limit and filtering on the description'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object DictionarySettingsCaption: TTMSFNCHTMLText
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
      Text = '<b>Dictionary</b>'
    end
    object LimitCheck: TTMSFNCCheckBox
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
      Text = 'Limit the results per letter'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LimitLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 72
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
      Text = 'Results per letter'
    end
    object LimitCombo: TTMSFNCComboBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Items.Strings = (
        '5'
        '10'
        '20')
      ItemIndex = 1
      OnChange = SettingChange
    end
    object CarSettingsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 136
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
      Text = '<b>Cars</b>'
    end
    object DescriptionCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 160
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Filter the descriptions too'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HighlightLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 196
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
      Text = 'Color of the matched text'
    end
    object HighlightPicker: TTMSFNCToolBarColorPicker
      Font.Name = 'Segoe UI'
      AutoOptionsMenuText = 'Color'
      DropDownKind = ddkDropDownButton
      DropDownHeight = 125.000000000000000000
      DropDownWidth = 175.000000000000000000
      Bitmaps = <>
      DisabledBitmaps = <>
      BitmapSize = 24.000000000000000000
      SelectedColor = clRed
      SelectedItemIndex = 16
      Items = <
        item
          Color = clBlack
        end
        item
          Color = 10040064
        end
        item
          Color = 3355392
        end
        item
          Color = 13056
        end
        item
          Color = 13158
        end
        item
          Color = clNavy
        end
        item
          Color = 3355445
        end
        item
          Color = 3355443
        end
        item
          Color = clMaroon
        end
        item
          Color = 26367
        end
        item
          Color = clOlive
        end
        item
          Color = clGreen
        end
        item
          Color = clTeal
        end
        item
          Color = clBlue
        end
        item
          Color = 10053222
        end
        item
          Color = clGray
        end
        item
          Color = clRed
        end
        item
          Color = 39423
        end
        item
          Color = 52377
        end
        item
          Color = 6723891
        end
        item
          Color = 13421619
        end
        item
          Color = 16737843
        end
        item
          Color = clPurple
        end
        item
          Color = 10066329
        end
        item
          Color = clFuchsia
        end
        item
          Color = 52479
        end
        item
          Color = clYellow
        end
        item
          Color = clLime
        end
        item
          Color = clAqua
        end
        item
          Color = 16763904
        end
        item
          Color = 6697881
        end
        item
          Color = clSilver
        end
        item
          Color = 13408767
        end
        item
          Color = 10079487
        end
        item
          Color = 10092543
        end
        item
          Color = 13434828
        end
        item
          Color = 16777164
        end
        item
          Color = 16764057
        end
        item
          Color = 16751052
        end
        item
          Color = clWhite
        end>
      Align = alTop
      Left = 14
      Top = 216
      Width = 58
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 174
      Margins.Bottom = 0
      OnColorSelected = HighlightPickerColorSelected
    end
    object SearchNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 252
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
      Text = 'The dictionary shows the matches per letter with their count; the car list filters on the model name, or on its description too.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object DictionaryColumn: TTMSFNCPanel
      Align = alLeft
      Left = 16
      Top = 16
      Width = 300
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object DictionaryCaption: TTMSFNCHTMLText
        Top = 0
        Width = 300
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
        Text = '<b>Dictionary</b>'
      end
      object DictionarySearchLabel: TTMSFNCHTMLText
        Top = 30
        Width = 300
        Height = 18
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        TextRole = gtrSecondary
        Font.Height = -12
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Search edit: the matches drop down as you type'
      end
      object DictionarySearch: TTMSFNCSearchEdit
        Appearance.CategoryControlFont = False
        Appearance.CategoryFont.Charset = DEFAULT_CHARSET
        Appearance.CategoryFont.Height = -11
        Appearance.CategoryFont.Style = []
        Appearance.DescriptionFont.Charset = DEFAULT_CHARSET
        Appearance.DescriptionFont.Height = -11
        Appearance.DescriptionFont.Style = []
        Appearance.DescriptionControlFont = False
        Appearance.FilterCountFont.Charset = DEFAULT_CHARSET
        Appearance.FilterCountFont.Height = -11
        Appearance.FilterCountFont.Style = []
        Appearance.FilterCountFormat = '(%d)'
        Appearance.ItemCategoryFont.Charset = DEFAULT_CHARSET
        Appearance.ItemCategoryFont.Height = -11
        Appearance.ItemCategoryFont.Style = []
        Appearance.ItemCategoryFormat = 'in %s'
        Categories = <>
        CategoryButton.Appearance.Rounding = 0.000000000000000000
        CategoryButton.Appearance.NormalFill.Kind = gfkGradient
        CategoryButton.Appearance.HoverFill.Kind = gfkGradient
        CategoryButton.Appearance.DownFill.Kind = gfkGradient
        CategoryButton.Bitmaps = <>
        CategoryButton.Visible = False
        Columns = <
          item
            ControlFont = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
          end>
        DropDownWidth = 250.000000000000000000
        EmptyText = 'Search ...'
        FilterCondition.AutoSelect = True
        ItemHeight = 20
        Items = <
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item A'
              end>
          end
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item B'
              end>
          end
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item C'
              end>
          end>
        SearchButton.Appearance.Rounding = 0.000000000000000000
        SearchButton.Appearance.NormalFill.Kind = gfkGradient
        SearchButton.Appearance.HoverFill.Kind = gfkGradient
        SearchButton.Appearance.DownFill.Kind = gfkGradient
        SearchButton.Text = '...'
        SearchButton.Bitmaps = <>
        SearchButton.Visible = False
        Top = 52
        Width = 300
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
      end
      object DictionaryFilterLabel: TTMSFNCHTMLText
        Top = 96
        Width = 300
        Height = 18
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        TextRole = gtrSecondary
        Font.Height = -12
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Filter for the list below'
      end
      object DictionaryFilter: TTMSFNCEdit
        AutoSize = False

        Top = 118
        Width = 300
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        OnChange = DictionaryFilterChangeTracking
      end
      object DictionaryList: TTMSFNCSearchList
        HorzScrollBar.Tracking = True
        VertScrollBar.Range = 20
        VertScrollBar.Tracking = True
        ReadOnly = True
        Appearance.CategoryControlFont = False
        Appearance.CategoryFont.Charset = DEFAULT_CHARSET
        Appearance.CategoryFont.Height = -11
        Appearance.CategoryFont.Style = []
        Appearance.DescriptionFont.Charset = DEFAULT_CHARSET
        Appearance.DescriptionFont.Height = -11
        Appearance.DescriptionFont.Style = []
        Appearance.DescriptionControlFont = False
        Appearance.FilterCountFont.Charset = DEFAULT_CHARSET
        Appearance.FilterCountFont.Height = -11
        Appearance.FilterCountFont.Style = []
        Appearance.FilterCountFormat = '(%d)'
        Appearance.ItemCategoryFont.Charset = DEFAULT_CHARSET
        Appearance.ItemCategoryFont.Height = -11
        Appearance.ItemCategoryFont.Style = []
        Appearance.ItemCategoryFormat = 'in %s'
        FilterCondition.AutoSelect = False
        Categories = <>
        Columns = <
          item
            ControlFont = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
          end>
        Items = <>
        Align = alClient
        Width = 300
        Height = 300
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
    object CarColumn: TTMSFNCPanel
      Align = alClient
      Left = 24
      Top = 16
      Width = 432
      Height = 568
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Header.Visible = False
      object CarCaption: TTMSFNCHTMLText
        Top = 0
        Width = 300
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
        Text = '<b>Cars</b>'
      end
      object CarSearchLabel: TTMSFNCHTMLText
        Top = 30
        Width = 300
        Height = 18
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        TextRole = gtrSecondary
        Font.Height = -12
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Search edit: the matches drop down as you type'
      end
      object CarSearch: TTMSFNCSearchEdit
        Appearance.CategoryControlFont = False
        Appearance.CategoryFont.Charset = DEFAULT_CHARSET
        Appearance.CategoryFont.Height = -11
        Appearance.CategoryFont.Style = []
        Appearance.DescriptionFont.Charset = DEFAULT_CHARSET
        Appearance.DescriptionFont.Height = -11
        Appearance.DescriptionFont.Style = []
        Appearance.DescriptionControlFont = False
        Appearance.FilterCountFont.Charset = DEFAULT_CHARSET
        Appearance.FilterCountFont.Height = -11
        Appearance.FilterCountFont.Style = []
        Appearance.FilterCountFormat = '(%d)'
        Appearance.ItemCategoryFont.Charset = DEFAULT_CHARSET
        Appearance.ItemCategoryFont.Height = -11
        Appearance.ItemCategoryFont.Style = []
        Appearance.ItemCategoryFormat = 'in %s'
        Categories = <>
        CategoryButton.Appearance.Rounding = 0.000000000000000000
        CategoryButton.Appearance.NormalFill.Kind = gfkGradient
        CategoryButton.Appearance.HoverFill.Kind = gfkGradient
        CategoryButton.Appearance.DownFill.Kind = gfkGradient
        CategoryButton.Bitmaps = <>
        CategoryButton.Visible = False
        Columns = <
          item
            ControlFont = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
          end>
        DropDownWidth = 250.000000000000000000
        EmptyText = 'Search ...'
        FilterCondition.AutoSelect = True
        ItemHeight = 20
        Items = <
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item A'
              end>
          end
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item B'
              end>
          end
          item
            CategoryID = 0
            Columns = <
              item
                Caption = 'Item C'
              end>
          end>
        SearchButton.Appearance.Rounding = 0.000000000000000000
        SearchButton.Appearance.NormalFill.Kind = gfkGradient
        SearchButton.Appearance.HoverFill.Kind = gfkGradient
        SearchButton.Appearance.DownFill.Kind = gfkGradient
        SearchButton.Text = '...'
        SearchButton.Bitmaps = <>
        SearchButton.Visible = False
        Top = 52
        Width = 300
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
      end
      object CarFilterLabel: TTMSFNCHTMLText
        Top = 96
        Width = 300
        Height = 18
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        TextRole = gtrSecondary
        Font.Height = -12
        TabStop = False
        HorizontalTextAlign = gtaLeading
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Filter for the list below'
      end
      object CarFilter: TTMSFNCEdit
        AutoSize = False

        Top = 118
        Width = 300
        Height = 32
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 4
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alTop
        OnChange = CarFilterChangeTracking
      end
      object CarList: TTMSFNCSearchList
        HorzScrollBar.Tracking = True
        VertScrollBar.Range = 20
        VertScrollBar.Tracking = True
        ReadOnly = True
        Appearance.CategoryControlFont = False
        Appearance.CategoryFont.Charset = DEFAULT_CHARSET
        Appearance.CategoryFont.Height = -11
        Appearance.CategoryFont.Style = []
        Appearance.DescriptionFont.Charset = DEFAULT_CHARSET
        Appearance.DescriptionFont.Height = -11
        Appearance.DescriptionFont.Style = []
        Appearance.DescriptionControlFont = False
        Appearance.FilterCountFont.Charset = DEFAULT_CHARSET
        Appearance.FilterCountFont.Height = -11
        Appearance.FilterCountFont.Style = []
        Appearance.FilterCountFormat = '(%d)'
        Appearance.ItemCategoryFont.Charset = DEFAULT_CHARSET
        Appearance.ItemCategoryFont.Height = -11
        Appearance.ItemCategoryFont.Style = []
        Appearance.ItemCategoryFormat = 'in %s'
        FilterCondition.AutoSelect = False
        Categories = <>
        Columns = <
          item
            ControlFont = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
          end>
        Items = <>
        Align = alClient
        Width = 300
        Height = 300
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
  end
end
