inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - PageSlider'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'PageSlider'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Pages that slide, with headers, footers, arrow keys, swipe and a page that can refuse'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object BehaviourCaption: TTMSFNCHTMLText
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
      Text = '<b>Behaviour</b>'
    end
    object AnimateCheck: TTMSFNCCheckBox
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
      Text = 'Animate the slide'
      WordWrapping = True
      OnChange = SettingChange
    end
    object KeyboardCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Arrow keys, Home and End'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LockCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 92
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'The terms must be accepted to pass page 3'
      WordWrapping = True
      OnChange = SettingChange
    end
    object PagesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 150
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
      Text = '<b>Pages</b>'
    end
    object HeadersCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 174
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Headers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FootersCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Footers'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FirstButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 240
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'First page'
      OnClick = FirstClick
    end
    object LastButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Last page'
      OnClick = LastClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object NavBar: TTMSFNCPanel
      Align = alBottom
      Left = 0
      Top = 568
      Width = 804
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
        Left = 684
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
        Left = 548
        Top = 8
        Width = 120
        Height = 32
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 8
        Text = 'Back'
        Enabled = False
        OnClick = BackClick
      end
      object TourProgress: TTMSFNCProgressBar
        Align = alLeft
        Left = 16
        Top = 14
        Width = 240
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 14
        Margins.Right = 16
        Margins.Bottom = 14
        Maximum = 100
        Value = 25
      end
    end
    object TourSlider: TTMSFNCPageSlider
      Align = alClient
      Left = 0
      Top = 0
      Width = 804
      Height = 560
      ActivePageIndex = 0
      Pages = <
        item
        end
        item
        end
        item
        end
        item
        end>
      OnPageChange = PageChange
      OnPageChanging = PageChanging
      object WelcomePage: TTMSFNCPageSliderContainer
        Left = 0
        Top = 0
        Width = 804
        Height = 560
        Header.Text = 'Welcome'
        Footer.Text = 'Page 1 of 4'
        PageIndex = 0
        object WelcomePageStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 48
          Width = 772
          Height = 464
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 48
          Margins.Right = 16
          Margins.Bottom = 48
          Gap = 6
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object WelcomeText: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 772
            Height = 80
            TabStop = False
            TextRole = gtrPrimary
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>A short tour</b><br>Four pages slide through this control. Use the buttons below, the arrow keys while the slider has the focus, or drag a page sideways.'
          end
          object WelcomeNote: TTMSFNCHTMLText
            Left = 0
            Top = 86
            Width = 772
            Height = 40
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'Each page is a container: put any controls on it, as on a panel.'
          end
        end
      end
      object DetailsPage: TTMSFNCPageSliderContainer
        Left = 804
        Top = 0
        Width = 804
        Height = 560
        Header.Text = 'Your details'
        Footer.Text = 'Page 2 of 4'
        PageIndex = 1
        object DetailsPageStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 48
          Width = 772
          Height = 464
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 48
          Margins.Right = 16
          Margins.Bottom = 48
          Gap = 6
          Alignment = lpaStart
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object NameLabel: TTMSFNCHTMLText
            Left = 0
            Top = 4
            Width = 772
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>Name</b>'
          end
          object NameEdit: TTMSFNCEdit
            Left = 0
            Top = 30
            Width = 280
            Height = 32
            Text = 'Anna Lee'
          end
          object MailLabel: TTMSFNCHTMLText
            Left = 0
            Top = 72
            Width = 772
            Height = 20
            AlignWithMargins = True
            Margins.Left = 0
            Margins.Top = 4
            Margins.Right = 0
            Margins.Bottom = 0
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            Trimming = gttCharacter
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>E-mail</b>'
          end
          object MailEdit: TTMSFNCEdit
            Left = 0
            Top = 98
            Width = 280
            Height = 32
            Text = 'anna@example.com'
          end
        end
      end
      object TermsPage: TTMSFNCPageSliderContainer
        Left = 1608
        Top = 0
        Width = 804
        Height = 560
        Header.Text = 'Terms'
        Footer.Text = 'Page 3 of 4'
        PageIndex = 2
        object TermsPageStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 48
          Width = 772
          Height = 464
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 48
          Margins.Right = 16
          Margins.Bottom = 48
          Gap = 6
          Alignment = lpaStart
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object TermsText: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 772
            Height = 60
            TabStop = False
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = 'The demo licence: use it, change it, ship it with your application. Accept the terms to continue; OnPageChanging refuses the move until you do.'
          end
          object AgreeCheck: TTMSFNCCheckBox
            Left = 0
            Top = 66
            Width = 280
            Height = 28
            Text = 'I accept the terms'
          end
        end
      end
      object DonePage: TTMSFNCPageSliderContainer
        Left = 2412
        Top = 0
        Width = 804
        Height = 560
        Header.Text = 'Done'
        Footer.Text = 'Page 4 of 4'
        PageIndex = 3
        object DonePageStack: TTMSFNCStackPanel
          Align = alClient
          Left = 16
          Top = 48
          Width = 772
          Height = 464
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 48
          Margins.Right = 16
          Margins.Bottom = 48
          Gap = 6
          Appearance.Fill.Kind = gfkNone
          Appearance.Stroke.Kind = gskNone
          object DoneText: TTMSFNCHTMLText
            Left = 0
            Top = 0
            Width = 772
            Height = 80
            TabStop = False
            TextRole = gtrPrimary
            Font.Height = -13
            HorizontalTextAlign = gtaLeading
            VerticalTextAlign = gtaLeading
            WordWrapping = True
            Fill.Kind = gfkNone
            Stroke.Kind = gskNone
            Text = '<b>That is the tour.</b><br>Home and End jump to the first and last page; the page index is a property the application can set at any time.'
          end
        end
      end
    end
  end
end
