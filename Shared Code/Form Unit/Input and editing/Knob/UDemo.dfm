inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Knob'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Knob'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Ticks, labels and value formats, pointer styles and drag modes; turn a knob or use the keyboard'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object PointerCaption: TTMSFNCHTMLText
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
      Text = '<b>Pointer</b>'
    end
    object PointerSegmented: TTMSFNCSegmentedControl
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
      Items = <
        item
          Text = 'Dot'
          Selected = True
        end
        item
          Text = 'Line'
        end
        item
          Text = 'None'
        end>
      OnChange = SettingChange
    end
    object DragCaption: TTMSFNCHTMLText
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
      Text = '<b>Drag mode</b>'
    end
    object RotaryRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 106
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'DragMode'
      Text = 'Rotary: follow the pointer around the knob'
      WordWrapping = True
      OnChange = SettingChange
    end
    object VerticalRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 150
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'DragMode'
      Text = 'Vertical: drag up and down'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ScaleCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 192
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
      Text = '<b>Scale</b>'
    end
    object TicksCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Ticks'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LabelsCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 244
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Labels at the major ticks'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ValueCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 272
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Value in the centre'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReadOnlyCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 300
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Read only'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ResetButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 342
      Width = 100
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 146
      Margins.Bottom = 0
      Text = 'Reset all'
      OnClick = ResetButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object MixerPanel: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 616
      TabStop = False
      Header.Visible = False
      object MixerHeader: TTMSFNCPanel
        Align = alTop
        Left = 16
        Top = 0
        Width = 772
        Height = 40
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object MixerChannel: TTMSFNCHTMLText
          Align = alRight
          Left = 572
          Top = 0
          Width = 200
          Height = 40
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Studio A, channel 3'
        end
        object MixerCaption: TTMSFNCHTMLText
          Align = alClient
          Left = 0
          Top = 0
          Width = 572
          Height = 40
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Mixer</b>'
        end
      end
      object MainRow: TTMSFNCPanel
        Align = alTop
        Left = 8
        Top = 44
        Width = 788
        Height = 256
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        TabStop = False
        ChildLayout = pclEqualColumns
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object VolumeGroup: TTMSFNCPanel
          Align = alLeft
          Left = 0
          Top = 0
          Width = 197
          Height = 256
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object VolumeKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 200
            Hint = 'Volume'
            Min = 0
            Max = 100
            Value = 72
            ResetValue = 72
            ValueFormat = '%.0f %%'
            ShowLabels = True
            TickCount = 11
            OnChange = KnobChange
          end
          object VolumeName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 204
            Width = 197
            Height = 22
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Volume</b>'
          end
          object VolumeRange: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 226
            Width = 197
            Height = 18
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '0 to 100 %'
          end
        end
        object GainGroup: TTMSFNCPanel
          Align = alLeft
          Left = 197
          Top = 0
          Width = 197
          Height = 256
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object GainKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 200
            Hint = 'Gain'
            Min = -20
            Max = 20
            Value = 6
            Step = 0.5
            ResetValue = 6
            Decimals = 1
            ValueFormat = '%.1f dB'
            ShowLabels = True
            TickCount = 9
            MinorTickCount = 1
            ArcOrigin = kaoCenter
            OnChange = KnobChange
            OnGetValueText = GainValueText
            OnGetLabelText = GainValueText
          end
          object GainName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 204
            Width = 197
            Height = 22
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Gain</b>'
          end
          object GainRange: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 226
            Width = 197
            Height = 18
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '-20 to +20 dB, from the centre'
          end
        end
        object BalanceGroup: TTMSFNCPanel
          Align = alLeft
          Left = 394
          Top = 0
          Width = 197
          Height = 256
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object BalanceKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 200
            Hint = 'Balance'
            Min = -50
            Max = 50
            Value = -10
            ResetValue = -10
            ShowLabels = True
            TickCount = 5
            MinorTickCount = 4
            ArcOrigin = kaoCenter
            OnChange = KnobChange
            OnGetValueText = BalanceValueText
            OnGetLabelText = BalanceValueText
          end
          object BalanceName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 204
            Width = 197
            Height = 22
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Balance</b>'
          end
          object BalanceRange: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 226
            Width = 197
            Height = 18
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'L 50 to R 50'
          end
        end
        object RoomGroup: TTMSFNCPanel
          Align = alLeft
          Left = 591
          Top = 0
          Width = 197
          Height = 256
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object RoomKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 200
            Hint = 'Room'
            Min = 10
            Max = 30
            Value = 21.5
            Step = 0.5
            ResetValue = 21.5
            Decimals = 1
            ValueFormat = '%.1f '#176'C'
            ShowLabels = True
            TickCount = 5
            MinorTickCount = 1
            OnChange = KnobChange
          end
          object RoomName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 204
            Width = 197
            Height = 22
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Room</b>'
          end
          object RoomRange: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 226
            Width = 197
            Height = 18
            TabStop = False
            TextRole = gtrSecondary
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '10 to 30 '#176'C'
          end
        end
      end
      object EffectsHeader: TTMSFNCPanel
        Align = alTop
        Left = 16
        Top = 300
        Width = 772
        Height = 36
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object EffectsSend: TTMSFNCHTMLText
          Align = alRight
          Left = 572
          Top = 0
          Width = 200
          Height = 36
          TabStop = False
          TextRole = gtrSecondary
          Font.Height = -13
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = 'Effects send'
        end
        object EffectsCaption: TTMSFNCHTMLText
          Align = alClient
          Left = 0
          Top = 0
          Width = 572
          Height = 36
          TabStop = False
          Font.Height = -14
          HorizontalTextAlign = gtaLeading
          Trimming = gttCharacter
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          Text = '<b>Compact</b>'
        end
      end
      object EffectsRow: TTMSFNCPanel
        Align = alTop
        Left = 104
        Top = 344
        Width = 596
        Height = 160
        AlignWithMargins = True
        Margins.Left = 104
        Margins.Top = 0
        Margins.Right = 104
        Margins.Bottom = 0
        TabStop = False
        ChildLayout = pclEqualColumns
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object ReverbGroup: TTMSFNCPanel
          Align = alLeft
          Left = 0
          Top = 0
          Width = 149
          Height = 160
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ReverbKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 128
            Hint = 'Reverb'
            Min = 0
            Max = 100
            Value = 40
            ResetValue = 40
            ShowLabels = True
            TickCount = 5
            OnChange = KnobChange
          end
          object ReverbName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 132
            Width = 149
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Reverb'
          end
        end
        object DelayGroup: TTMSFNCPanel
          Align = alLeft
          Left = 149
          Top = 0
          Width = 149
          Height = 160
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object DelayKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 128
            Hint = 'Delay'
            Min = 0
            Max = 100
            Value = 15
            ResetValue = 15
            ShowLabels = True
            TickCount = 5
            OnChange = KnobChange
          end
          object DelayName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 132
            Width = 149
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Delay'
          end
        end
        object ChorusGroup: TTMSFNCPanel
          Align = alLeft
          Left = 298
          Top = 0
          Width = 149
          Height = 160
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object ChorusKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 128
            Hint = 'Chorus'
            Min = 0
            Max = 100
            Value = 65
            ResetValue = 65
            ShowLabels = True
            TickCount = 5
            OnChange = KnobChange
          end
          object ChorusName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 132
            Width = 149
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Chorus'
          end
        end
        object FlangerGroup: TTMSFNCPanel
          Align = alLeft
          Left = 447
          Top = 0
          Width = 149
          Height = 160
          TabStop = False
          Header.Visible = False
          Fill.Kind = gfkNone
          Stroke.Kind = gskNone
          object FlangerKnob: TTMSFNCKnob
            Align = alTop
            Left = 0
            Top = 0
            Width = 180
            Height = 128
            Hint = 'Flanger'
            Min = 0
            Max = 100
            Value = 0
            ResetValue = 0
            ShowLabels = True
            TickCount = 5
            OnChange = KnobChange
          end
          object FlangerName: TTMSFNCHTMLText
            Align = alTop
            Left = 0
            Top = 132
            Width = 149
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -12
            HorizontalTextAlign = gtaCenter
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Flanger'
          end
        end
      end
      object HintText: TTMSFNCHTMLText
        Align = alBottom
        Left = 16
        Top = 578
        Width = 772
        Height = 34
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Hover a knob and use the mouse wheel, or focus it and use the arrow keys; a double click resets it.'
      end
    end
  end
end
