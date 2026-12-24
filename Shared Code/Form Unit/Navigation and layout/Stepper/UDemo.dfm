inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Stepper'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Stepper'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A checkout in five steps: markers as numbers, icons or dots, step states and a vertical stepper'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object MarkerCaption: TTMSFNCHTMLText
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
      Text = '<b>Markers</b>'
    end
    object NumberRadio: TTMSFNCRadioButton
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
      GroupName = 'Marker'
      Text = 'Numbers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object IconRadio: TTMSFNCRadioButton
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
      GroupName = 'Marker'
      Text = 'Icons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object DotRadio: TTMSFNCRadioButton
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
      GroupName = 'Marker'
      Text = 'Dots'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LabelCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 134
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
      Text = '<b>Labels</b>'
    end
    object BelowRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Labels'
      Text = 'Below the markers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RightRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 186
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Labels'
      Text = 'Next to the markers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BehaviourCaption: TTMSFNCHTMLText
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
      Text = '<b>Behaviour</b>'
    end
    object ClickCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 252
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Click a finished step to go back'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AnimateCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Animate the progress line'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ErrorCheck: TTMSFNCCheckBox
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
      Text = 'Payment step in error'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SideNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 366
      Width = 232
      Height = 64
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
      Text = 'The stepper on the right is vertical and shows the same steps with their descriptions; its last step is disabled.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object SidePanel: TTMSFNCPanel
      Align = alRight
      Left = 564
      Top = 0
      Width = 240
      Height = 616
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      object ProgressCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 12
        Width = 208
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
        Text = '<b>Progress</b>'
      end
      object SideStepper: TTMSFNCStepper
        Align = alClient
        Left = 16
        Top = 34
        Width = 208
        Height = 566
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 16
        Orientation = stoVertical
        Steps = <
          item
            Text = 'Cart'
            Description = '3 items'
          end
          item
            Text = 'Account'
            Description = 'Signed in'
          end
          item
            Text = 'Shipping'
            Description = 'Where to deliver'
          end
          item
            Text = 'Payment'
            Description = 'How to pay'
          end
          item
            Text = 'Review'
            Description = 'Not available yet'
            State = sstDisabled
          end>
        ActiveStep = 1
        ClickMode = stcmNone
      end
    end
    object CheckoutStepper: TTMSFNCStepper
      Align = alTop
      Left = 0
      Top = 0
      Width = 548
      Height = 84
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 8
      Steps = <
        item
          Text = 'Cart'
          Description = '3 items'
          IconName = 'Folder'
        end
        item
          Text = 'Account'
          Description = 'Signed in'
          IconName = 'People'
        end
        item
          Text = 'Shipping'
          Description = 'Where to deliver'
          IconName = 'Send'
        end
        item
          Text = 'Payment'
          Description = 'How to pay'
          IconName = 'Document'
        end
        item
          Text = 'Review'
          Description = 'Check and order'
          IconName = 'Star'
        end>
      ActiveStep = 1
      ClickMode = stcmDone
      OnActiveStepChanged = StepChanged
    end
    object NavBar: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 568
      Width = 548
      Height = 48
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object NextButton: TTMSFNCButton
        Align = alRight
        Left = 428
        Top = 8
        Width = 120
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 8
        Text = 'Next'
        Default = True
        OnClick = NextClick
      end
      object BackButton: TTMSFNCButton
        Align = alRight
        Left = 292
        Top = 8
        Width = 120
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Text = 'Back'
        OnClick = BackClick
      end
    end
    object PageText: TTMSFNCHTMLText
      Align = alClient
      Left = 16
      Top = 100
      Width = 516
      Height = 460
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Account</b><br><br>You are signed in as ada@example.com. The order confirmation goes to this address.'
    end
  end
end
