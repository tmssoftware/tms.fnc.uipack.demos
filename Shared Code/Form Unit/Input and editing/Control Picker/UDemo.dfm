inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Control Picker'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Control Picker'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Pick values from any control: a tree view, a list editor, a native list box or a button'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object HowCaption: TTMSFNCHTMLText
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
      Text = '<b>How it works</b>'
    end
    object HowNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 166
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
      Text = 'TTMSFNCControlPicker shows any control in its drop-down. FNC lists and trees report the picked item by themselves; another control reports it through OnSetContent and CallItemClicked, or through the ITMSFNCControlPickerBase interface.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Columns: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 600
      TabStop = False
      ChildLayout = pclEqualColumns
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object LeftGroup: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 392
        Height = 600
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object TreeCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 16
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Tree view</b>'
        end
        object TreeText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Pick a car from a TTMSFNCTreeView with columns'
        end
        object TreePicker: TTMSFNCControlPicker
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Pick a car'
          Control = Cars
          DropDownControlHeight = 200
          DropDownControlWidth = 320
          DropDownHeightMode = chmControl
          DropDownWidthMode = cwmControl
          OnItemSelected = PickerItemSelected
        end
        object ListEditorCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 24
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>List editor</b>'
        end
        object ListEditorText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Pick a number from a TTMSFNCListEditor'
        end
        object ListEditorPicker: TTMSFNCControlPicker
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Pick a number'
          Control = Numbers
          DropDownControlHeight = 150
          DropDownControlWidth = 150
          OnItemSelected = PickerItemSelected
        end
      end
      object RightGroup: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 392
        Height = 600
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object ListBoxCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 16
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Native list box</b>'
        end
        object ListBoxText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'A control without picker support, wired with events'
        end
        object ListBoxPicker: TTMSFNCControlPicker
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Pick a word'
          Control = Words
          DropDownControlHeight = 150
          DropDownControlWidth = 150
          OnAdjustDropDownHeight = ListBoxPickerAdjustDropDownHeight
          OnSetContent = ListBoxPickerSetContent
          OnItemSelected = PickerItemSelected
        end
        object ButtonCaption: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 28
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 24
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Own control</b>'
        end
        object ButtonText: TTMSFNCHTMLText
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 20
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 0
          Margins.Right = 16
          Margins.Bottom = 0
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -12
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'A button that tells the picker its text (ITMSFNCControlPickerBase)'
        end
        object ButtonPicker: TTMSFNCControlPicker
          Align = alTop
          Left = 16
          Top = 0
          Width = 360
          Height = 32
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 6
          Margins.Right = 16
          Margins.Bottom = 0
          Text = 'Click the button'
          DropDownControlHeight = 40
          DropDownControlWidth = 150
          DropDownHeightMode = chmControl
          OnItemSelected = PickerItemSelected
        end
      end
    end
  end
  object Cars: TTMSFNCTreeView
    Left = 16
    Top = 300
    Width = 320
    Height = 200
    Columns = <
      item
        Text = 'Model'
        Width = 120
      end
      item
        Text = 'Year'
        Width = 80
      end
      item
        Text = 'Miles'
        Width = 100
      end>
    Nodes = <
      item
        Values = <
          item
            Text = 'Audi'
          end>
        Expanded = True
        Nodes = <
          item
            Values = <
              item
                Text = 'A3'
              end
              item
                Text = '2010'
              end
              item
                Text = '32,300'
              end>
            Expanded = True
          end
          item
            Values = <
              item
                Text = 'A5 series'
              end>
            Expanded = True
            Nodes = <
              item
                Values = <
                  item
                    Text = 'S5'
                  end
                  item
                    Text = '2016'
                  end
                  item
                    Text = '40,000'
                  end>
                Expanded = True
              end
              item
                Values = <
                  item
                    Text = 'RS5'
                  end
                  item
                    Text = '2012'
                  end
                  item
                    Text = '15,000'
                  end>
                Expanded = True
              end>
          end
          item
            Values = <
              item
                Text = 'A8'
              end
              item
                Text = '2005'
              end
              item
                Text = '80,000'
              end>
            Expanded = True
          end>
      end
      item
        Values = <
          item
            Text = 'Mercedes'
          end>
        Expanded = True
        Nodes = <
          item
            Values = <
              item
                Text = 'SLS'
              end
              item
                Text = '2000'
              end
              item
                Text = '300,000'
              end>
            Expanded = True
          end
          item
            Values = <
              item
                Text = 'SLK'
              end
              item
                Text = '2010'
              end
              item
                Text = '20,000'
              end>
            Expanded = True
          end
          item
            Values = <
              item
                Text = 'GLA'
              end
              item
                Text = '2012'
              end
              item
                Text = '14,500'
              end>
            Expanded = True
          end>
      end>
  end
  object Numbers: TTMSFNCListEditor
    Left = 16
    Top = 520
    Width = 288
    Height = 80
    Items = <
      item
        Text = 'One'
      end
      item
        Text = 'Two'
      end
      item
        Text = 'Three'
      end
      item
        Text = 'Four'
      end
      item
        Text = 'Five'
      end
      item
        Text = 'Six'
      end>
  end
  object Words: TListBox
    Left = 408
    Top = 300
    Width = 240
    Height = 200
    ItemHeight = 20
    Items.Strings = (
      'One'
      'Two'
      'Three'
      'Four'
      'Five'
      'Six'
      'Seven'
      'Eight'
      'Nine'
      'Ten')
    OnClick = WordsClick
  end
end
