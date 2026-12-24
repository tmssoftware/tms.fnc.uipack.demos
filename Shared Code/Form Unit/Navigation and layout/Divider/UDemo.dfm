inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Divider'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Divider'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Dividers between blocks and columns: text at the start, centre or end, dashed, indented or fading'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object TextCaption: TTMSFNCHTMLText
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
      Text = '<b>Text</b>'
    end
    object TextCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 40
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Show the text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StartRadio: TTMSFNCRadioButton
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
      GroupName = 'Position'
      Text = 'Start'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CenterRadio: TTMSFNCRadioButton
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
      Checked = True
      GroupName = 'Position'
      Text = 'Centre'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EndRadio: TTMSFNCRadioButton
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
      GroupName = 'Position'
      Text = 'End'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LineCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 162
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
      Text = '<b>Line</b>'
    end
    object DashCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Dashed'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FadeCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 210
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Fade the ends'
      WordWrapping = True
      OnChange = SettingChange
    end
    object IndentCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 238
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Indent 24 px'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SettingsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 88
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The line colour comes from the theme; the text uses the secondary text colour. A divider without text is a plain rule.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ReleaseText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 0
      Width = 772
      Height = 56
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Release notes</b><br>Version 8.0 brings themes to every control, a set of new controls and data binding without adapter components.'
    end
    object NewDivider: TTMSFNCDivider
      Align = alTop
      Left = 0
      Top = 56
      Width = 804
      Height = 32
      Text = 'New controls'
    end
    object ControlsText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 88
      Width = 772
      Height = 56
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Avatar, Breadcrumb, CardPanel, Repeater, Divider, GroupBox, HeaderControl, Knob, ListView, MaskEdit, MenuBar, NumberBox, ScrollBox, Skeleton, SplitView, StackPanel, Stepper, TagEdit and Toast.'
    end
    object DataDivider: TTMSFNCDivider
      Align = alTop
      Left = 0
      Top = 144
      Width = 804
      Height = 32
      Text = 'Data'
    end
    object DataText: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 176
      Width = 772
      Height = 40
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'A DataSource on the grid, the tree view, the planner and the editors binds them to any TDataSet; the data navigator drives them all.'
    end
    object PlainDivider: TTMSFNCDivider
      Align = alTop
      Left = 0
      Top = 216
      Width = 804
      Height = 32
    end
    object ColumnsPanel: TTMSFNCPanel
      Align = alTop
      Left = 16
      Top = 256
      Width = 772
      Height = 150
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object DesktopPanel: TTMSFNCPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 300
        Height = 150
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
          object DesktopText: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 0
            Width = 300
            Height = 120
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Desktop</b><br>Windows and macOS with FireMonkey, Windows with the VCL. Every demo is one form unit shared by the frameworks.'
          end
        end
      object OrDivider: TTMSFNCDivider
        Align = alLeft
        Left = 300
        Top = 0
        Width = 32
        Height = 150
        Orientation = dvoVertical
        Text = 'or'
      end
      object WebPanel: TTMSFNCPanel
        Align = alClient
        Left = 332
        Top = 0
        Width = 440
        Height = 150
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
          object WebText: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 0
            Width = 440
            Height = 120
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Web</b><br>The same unit compiled with TMS WEB Core runs in the browser; the theme manager colours the page as it colours the window.'
          end
        end
    end
  end
end
