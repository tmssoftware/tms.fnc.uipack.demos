inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Chat Client'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Messages and feedback'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Chat client'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Connect to the chat server and exchange messages with the other clients'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ServerCaption: TTMSFNCHTMLText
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
      Text = '<b>Server</b>'
    end
    object HostLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 18
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -12
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Host'
    end
    object HostEdit: TTMSFNCEdit
      AutoSize = False
      Align = alTop
      Left = 14
      Top = 56
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'localhost'
    end
    object PortLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 94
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
      Text = 'Port'
    end
    object PortEdit: TTMSFNCEdit
      AutoSize = False
      Align = alTop
      Left = 14
      Top = 114
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '8888'
    end
    object NameLabel: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 152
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
      Text = 'Your name'
    end
    object NameEdit: TTMSFNCEdit
      AutoSize = False
      Align = alTop
      Left = 14
      Top = 172
      Width = 232
      Height = 30
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
    end
    object ConnectButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 206
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Connect'
      OnClick = ConnectButtonClick
    end
    object ServerNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 242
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
      Text = 'Start the Chat Server demo first (for the WEB client: the WEB Chat Server); it listens on port 8888. Open two clients to chat.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Chat: TTMSFNCChat
      Align = alClient
      Left = 16
      Top = 16
      Width = 752
      Height = 568
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      Header.Visible = False
      Footer.Visible = False
      OnAfterSendMessage = ChatAfterSendMessage
    end
  end
end
