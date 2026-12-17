inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Toast'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Messages and feedback'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Toast'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Notifications of every kind in every corner, with an action button: a project board that sends them'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SamplerCaption: TTMSFNCHTMLText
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
      Text = '<b>Toasts</b>'
    end
    object SamplerButton: TTMSFNCButton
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
      Text = 'Send all kinds'
      OnClick = SamplerClick
    end
    object CornerCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 82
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
      Text = '<b>Corner</b>'
    end
    object CornerRadio0: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 106
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Corner'
      Text = 'Top left'
      WordWrapping = True
      Tag = 0
      OnChange = CornerChange
    end
    object CornerRadio1: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 134
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Corner'
      Text = 'Top right'
      WordWrapping = True
      Tag = 1
      OnChange = CornerChange
    end
    object CornerRadio2: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 162
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Corner'
      Text = 'Bottom left'
      WordWrapping = True
      Tag = 2
      OnChange = CornerChange
    end
    object CornerRadio3: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 190
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Corner'
      Text = 'Bottom right'
      WordWrapping = True
      Tag = 3
      OnChange = CornerChange
    end
    object ToastNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 232
      Width = 232
      Height = 80
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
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
      Text = 'Completing a task sends a success toast, assigning one an info toast; a task past its due date warns when the demo shows.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object TodoColumn: TTMSFNCPanel
      Align = alLeft
      Left = 16
      Top = 16
      Width = 360
      Height = 584
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object TodoColumnTitle: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 360
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>To Do</b>'
      end
      object TaskCard0: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 28
        Width = 360
        Height = 112
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 0
        object TaskButtons0: TTMSFNCStackPanel
          Align = alBottom
          Left = 8
          Top = 68
          Width = 344
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 8
          Orientation = spnoHorizontal
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object DoneButton0: TTMSFNCButton
            Left = 0
            Top = 0
            Width = 100
            Height = 36
            Text = 'Mark done'
            Tag = 0
            OnClick = DoneClick
          end
          object AssignButton0: TTMSFNCButton
            Left = 108
            Top = 0
            Width = 80
            Height = 36
            Text = 'Assign'
            Tag = 0
            OnClick = AssignClick
          end
        end
      end
      object TaskCard1: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 148
        Width = 360
        Height = 112
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 1
        object TaskButtons1: TTMSFNCStackPanel
          Align = alBottom
          Left = 8
          Top = 68
          Width = 344
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 8
          Orientation = spnoHorizontal
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object DoneButton1: TTMSFNCButton
            Left = 0
            Top = 0
            Width = 100
            Height = 36
            Text = 'Mark done'
            Tag = 1
            OnClick = DoneClick
          end
          object AssignButton1: TTMSFNCButton
            Left = 108
            Top = 0
            Width = 80
            Height = 36
            Text = 'Assign'
            Tag = 1
            OnClick = AssignClick
          end
        end
      end
      object TaskCard2: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 268
        Width = 360
        Height = 112
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 2
        object TaskButtons2: TTMSFNCStackPanel
          Align = alBottom
          Left = 8
          Top = 68
          Width = 344
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 8
          Orientation = spnoHorizontal
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object DoneButton2: TTMSFNCButton
            Left = 0
            Top = 0
            Width = 100
            Height = 36
            Text = 'Mark done'
            Tag = 2
            OnClick = DoneClick
          end
          object AssignButton2: TTMSFNCButton
            Left = 108
            Top = 0
            Width = 80
            Height = 36
            Text = 'Assign'
            Tag = 2
            OnClick = AssignClick
          end
        end
      end
      object TaskCard5: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 388
        Width = 360
        Height = 112
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 5
        object TaskButtons5: TTMSFNCStackPanel
          Align = alBottom
          Left = 8
          Top = 68
          Width = 344
          Height = 36
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 8
          Orientation = spnoHorizontal
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object DoneButton5: TTMSFNCButton
            Left = 0
            Top = 0
            Width = 100
            Height = 36
            Text = 'Mark done'
            Tag = 5
            OnClick = DoneClick
          end
          object AssignButton5: TTMSFNCButton
            Left = 108
            Top = 0
            Width = 80
            Height = 36
            Text = 'Assign'
            Tag = 5
            OnClick = AssignClick
          end
        end
      end
    end
    object DoneColumn: TTMSFNCPanel
      Align = alLeft
      Left = 392
      Top = 16
      Width = 360
      Height = 584
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 16
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object DoneColumnTitle: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 0
        Width = 360
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Done</b>'
      end
      object TaskCard3: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 28
        Width = 360
        Height = 76
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 3
      end
      object TaskCard4: TTMSFNCCardPanel
        Align = alTop
        Left = 0
        Top = 112
        Width = 360
        Height = 76
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Header.Height = 48
        Tag = 4
      end
    end
  end
  object TaskToast: TTMSFNCToast
    Left = 24
    Top = 700
    Host = DemoContent
    Position = tpsBottomRight
    OnActionClick = ToastActionClick
  end
end
