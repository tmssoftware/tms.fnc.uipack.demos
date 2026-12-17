inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ListBox'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ListBox'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A mail client: folders with badges, a message list with search, sort and lookup, checked labels'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object FoldersCaption: TTMSFNCHTMLText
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
      Text = '<b>Folders</b>'
    end
    object FolderList: TTMSFNCListBox
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 214
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Header.Visible = False
      Look = lkModern
      ItemsAppearance.TintBitmaps = True
      Interaction.DragDropMode = ldmMove
      OnItemSelected = FolderSelected
      OnBeforeDropItem = FolderBeforeDrop
    end
    object SearchCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 264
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
      Top = 288
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowClearButton = True
      TextHint = 'Sender, subject or text'
      OnChange = SearchChange
    end
    object SortCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 334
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
      Text = '<b>Sort</b>'
    end
    object SortSegments: TTMSFNCSegmentedControl
      Align = alTop
      Left = 14
      Top = 358
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Items = <
        item
          Text = 'Newest'
        end
        item
          Text = 'Sender'
        end
        item
          Text = 'Subject'
        end>
      ItemIndex = 0
      OnChange = SortChange
    end
    object MailNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 404
      Width = 232
      Height = 60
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
      Text = 'Type a letter in the message list to jump to a sender. Drag a message onto a folder to move it.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ReaderPanel: TTMSFNCPanel
      Align = alRight
      Left = 488
      Top = 16
      Width = 300
      Height = 584
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 16
      Margins.Bottom = 16
      TabStop = False
      Header.Visible = False
      object ReadSubject: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 16
        Width = 268
        Height = 52
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -16
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>No message</b>'
      end
      object ReadBody: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 72
        Width = 268
        Height = 150
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = ''
      end
      object LabelsCaption: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 230
        Width = 268
        Height = 20
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        Font.Height = -13
        HorizontalTextAlign = gtaLeading
        Trimming = gttCharacter
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = '<b>Labels</b>'
      end
      object LabelList: TTMSFNCCheckedListBox
        Align = alTop
        Left = 16
        Top = 254
        Width = 268
        Height = 138
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 0
        Header.Visible = False
        Items = <
          item
            Text = 'Work'
          end
          item
            Text = 'Travel'
          end
          item
            Text = 'Invoices'
          end
          item
            Text = 'Family'
          end>
        OnItemCheckChanged = LabelCheckChange
      end
      object LabelsNote: TTMSFNCHTMLText
        Align = alTop
        Left = 16
        Top = 400
        Width = 268
        Height = 40
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        TabStop = False
        TextRole = gtrSecondary
        Font.Height = -12
        HorizontalTextAlign = gtaLeading
        VerticalTextAlign = gtaLeading
        WordWrapping = True
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        Text = 'Check a label to tag the message: the first label shows as a badge in the list.'
      end
    end
    object MessageList: TTMSFNCListBox
      Align = alClient
      Left = 16
      Top = 16
      Width = 460
      Height = 584
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 16
      Margins.Right = 12
      Margins.Bottom = 16
      Header.HorizontalTextAlign = gtaLeading
      Look = lkModern
      ItemsAppearance.HeightMode = lihmVariable
      Interaction.Lookup.Enabled = True
      Interaction.DragDropMode = ldmMove
      OnItemSelected = MessageSelected
      OnBeforeDropItem = ListBeforeDrop
    end
  end
end
