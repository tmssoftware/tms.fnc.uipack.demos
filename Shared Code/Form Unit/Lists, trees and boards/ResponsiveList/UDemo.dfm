inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ResponsiveList'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ResponsiveList'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Resize the window: the number of columns follows its width'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ColumnsCaption: TTMSFNCHTMLText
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
      Text = '<b>Columns</b>'
    end
    object ColumnsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 58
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
      Text = 'One column below 250 pixels, two up to 500, three up to 750, four above. Resize the window.'
    end
    object SearchCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 108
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
      Text = '<b>Search</b>'
    end
    object SearchEdit: TTMSFNCEdit
      Align = alTop
      Left = 14
      Top = 134
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
      OnChange = SearchEditChange
    end
    object CountText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 172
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
      Text = ''
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object CarList: TTMSFNCResponsiveList
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      Font.Height = -14
      Conditions = <
        item
          Columns = 1
          HeightFrom = -1
          ItemHeight = 150
          Margins.Left = 3
          Margins.Top = 3
          Margins.Right = 3
          Margins.Bottom = 3
          WidthTo = 250
          Tag = 0
        end
        item
          Columns = 2
          HeightFrom = -1
          ItemHeight = 150
          Margins.Left = 3
          Margins.Top = 3
          Margins.Right = 3
          Margins.Bottom = 3
          WidthFrom = 250
          WidthTo = 500
          Tag = 0
        end
        item
          Columns = 3
          HeightFrom = -1
          ItemHeight = 150
          Margins.Left = 3
          Margins.Top = 3
          Margins.Right = 3
          Margins.Bottom = 3
          WidthFrom = 500
          WidthTo = 750
          Tag = 0
        end
        item
          Columns = 4
          HeightFrom = -1
          ItemHeight = 150
          Margins.Left = 3
          Margins.Top = 3
          Margins.Right = 3
          Margins.Bottom = 3
          WidthFrom = 750
          Tag = 0
        end>
    end
  end
end
