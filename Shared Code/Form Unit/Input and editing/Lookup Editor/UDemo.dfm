inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Lookup Editor'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Lookup Editor'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Type to find a person in a grid cell and in an edit: matching, a second line, a New link'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object GridCaption: TTMSFNCHTMLText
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
      Text = '<b>Assignee column of the grid</b>'
    end
    object DetailCheck: TTMSFNCCheckBox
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
      Text = 'Team and city under every name'
      WordWrapping = True
      OnChange = SettingChange
    end
    object NewCheck: TTMSFNCCheckBox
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
      Text = 'New link when nobody matches'
      WordWrapping = True
      OnChange = SettingChange
    end
    object EditCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 106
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
      Text = '<b>Assignee edit below the grid</b>'
    end
    object StartsRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 130
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Match'
      Text = 'Names that start with the text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ContainsRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 158
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Match'
      Text = 'Names that contain the text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HighlightCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Mark the typed text'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RecentCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 214
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Recent choices first'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TryCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 256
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
      Text = '<b>Try</b>'
    end
    object TryText: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 280
      Width = 232
      Height = 120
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
      Text = 'Select an Assignee cell and press F2 or just type: the list of people opens. Type a name that is not there and choose New.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 372
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 12
    end
    object EditPanel: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 384
      Width = 804
      Height = 232
      TabStop = False
      Header.Visible = False
      object EditTitle: TTMSFNCHTMLText
        Left = 16
        Top = 12
        Width = 500
        Height = 22
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Assignee of the selected ticket</b>'
      end
      object TicketText: TTMSFNCHTMLText
        Left = 16
        Top = 42
        Width = 760
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object AssigneeEdit: TTMSFNCEdit
        Left = 16
        Top = 72
        Width = 320
        Height = 32
        Lookup.Enabled = True
        Lookup.ListField = 'Name'
        Lookup.KeyField = 'PersonID'
        Lookup.HighlightMatch = True
        Lookup.EmptyText = 'Nobody matches'
        DataField = 'AssigneeID'
      end
      object KeyText: TTMSFNCHTMLText
        Left = 352
        Top = 78
        Width = 420
        Height = 22
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object EditNote: TTMSFNCHTMLText
        Left = 16
        Top = 120
        Width = 760
        Height = 44
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'The edit stores the key of the person in the ticket and shows the name, as a lookup combo box does; a text that is no person is refused.'
      end
    end
  end
end
