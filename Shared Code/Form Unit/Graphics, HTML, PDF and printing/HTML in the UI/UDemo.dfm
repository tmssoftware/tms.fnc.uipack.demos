inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - HTML in the UI'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'HTML in the UI'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'HTML with CSS in an HTML text, list box items, grid cells and Kanban cards; theme colours in the markup'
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
      Text = '<b>HTML text</b>'
    end
    object ArticleRadio: TTMSFNCRadioButton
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
      GroupName = 'Sample'
      Text = 'Article with styles and links'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TableRadio: TTMSFNCRadioButton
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
      GroupName = 'Sample'
      Text = 'Table'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ListRadio: TTMSFNCRadioButton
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
      GroupName = 'Sample'
      Text = 'Lists'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ListBoxCaption: TTMSFNCHTMLText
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
      Text = '<b>List box</b>'
    end
    object BadgesCheck: TTMSFNCCheckBox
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
      Text = 'Badges with a status kind'
      WordWrapping = True
      OnChange = SettingChange
    end
    object BadgesNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 190
      Width = 232
      Height = 64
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
      Text = 'Every list box item is HTML; the badge and its kind (success, warning, ...) are item properties coloured by the theme.'
    end
    object EditorCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 268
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
      Text = '<b>HTML editor</b>'
    end
    object EditButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 292
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Edit the HTML text...'
      OnClick = EditClick
    end
    object EditorNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 332
      Width = 232
      Height = 64
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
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
      Text = 'The editor shows the markup of the text with its tool bar; ExtendedMarkup allows the CSS of the engine.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object LeftColumn: TTMSFNCPanel
      Align = alLeft
      Left = 0
      Top = 0
      Width = 420
      Height = 616
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object HtmlTextCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 8
        Width = 404
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>HTML text</b>'
      end
      object ArticleText: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 28
        Width = 404
        Height = 260
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 16
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        OnAnchorClick = AnchorClick
      end
      object ListCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 304
        Width = 404
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>List box items</b>'
      end
      object TaskList: TTMSFNCListBox
        Align = alClient
        Left = 16
        Top = 332
        Width = 404
        Height = 268
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 16
      end
    end
    object RightColumn: TTMSFNCPanel
      Align = alClient
      Left = 436
      Top = 0
      Width = 368
      Height = 616
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object GridCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 8
        Width = 352
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Grid cells</b>'
      end
      object OrdersGrid: TTMSFNCDataGrid
        Align = alTop
        Left = 0
        Top = 36
        Width = 352
        Height = 230
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Options.Column.Stretching.Enabled = True
        Options.Column.Stretching.Mode = gstmIndex
        Options.Column.Stretching.Index = 1
        OnCellAnchorClick = CellAnchorClick
      end
      object BoardCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 0
        Top = 282
        Width = 352
        Height = 20
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -14
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Kanban cards</b>'
      end
      object CardBoard: TTMSFNCKanbanBoard
        Align = alClient
        Left = 0
        Top = 310
        Width = 352
        Height = 290
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 16
      end
    end
  end
  object HtmlEditor: TTMSFNCHTMLEditor
    Left = 24
    Top = 700
    ExtendedMarkup = True
  end
end
