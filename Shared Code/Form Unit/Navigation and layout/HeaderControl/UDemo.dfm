inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - HeaderControl'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Navigation and layout'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'HeaderControl'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Column headers to resize, move, sort and size to their content, with a fixed first section'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object SortCaption: TTMSFNCHTMLText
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
      Text = '<b>Sorting on click</b>'
    end
    object NoSortRadio: TTMSFNCRadioButton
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
      GroupName = 'Sort'
      Text = 'None'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SortRadio: TTMSFNCRadioButton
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
      GroupName = 'Sort'
      Text = 'Ascending, descending'
      WordWrapping = True
      OnChange = SettingChange
    end
    object TriStateRadio: TTMSFNCRadioButton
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
      GroupName = 'Sort'
      Text = 'Ascending, descending, none'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SectionsCaption: TTMSFNCHTMLText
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
      Text = '<b>Sections</b>'
    end
    object ResizeCheck: TTMSFNCCheckBox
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
      Text = 'Resize by dragging the border'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MoveCheck: TTMSFNCCheckBox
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
      Text = 'Move by dragging the section'
      WordWrapping = True
      OnChange = SettingChange
    end
    object StretchCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Stretch the last section'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FixedCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Fixed first section in the table'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ScrollLeftButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 296
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Scroll the table left'
      OnClick = ScrollLeftClick
    end
    object ScrollRightButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 336
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Scroll the table right'
      OnClick = ScrollRightClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FilesCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 8
      Width = 772
      Height = 22
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      Font.Height = -14
      HorizontalTextAlign = gtaLeading
      Trimming = gttCharacter
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = '<b>Files</b>'
    end
    object FilesHeader: TTMSFNCHeaderControl
      Align = alTop
      Left = 16
      Top = 36
      Width = 772
      Height = 34
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 6
      Margins.Right = 16
      Margins.Bottom = 0
      Sections = <
        item
          Text = 'Name'
          Width = 220
          SortIndicator = hsiAscending
        end
        item
          Text = 'Date modified'
          Width = 150
        end
        item
          Text = 'Type'
          Width = 120
        end
        item
          Text = 'Size'
          Width = 100
          Alignment = gtaTrailing
        end>
      SortMode = hsmSingle
      StretchLastSection = True
      OnSectionClick = SectionClick
      OnSectionResized = SectionResized
      OnSectionMoved = SectionMoved
      OnSortChanged = SortChanged
      OnSectionAutoSize = SectionAutoSize
    end
    object FilesRows: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 78
      Width = 772
      Height = 100
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'Budget 2026.xlsx &nbsp; 28/10/2026 &nbsp; Spreadsheet &nbsp; 48 KB<br>Contract draft.pdf &nbsp; 30/10/2026 &nbsp; PDF &nbsp; 1.4 MB<br>Logo.png &nbsp; 14/10/2026 &nbsp; Image &nbsp; 126 KB<br>Release notes.docx &nbsp; 05/11/2026 &nbsp; Document &nbsp; 212 KB<br>'
    end
    object TableCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 194
      Width = 772
      Height = 22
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
      Text = '<b>Table wider than its window</b>'
    end
    object TableHeader: TTMSFNCHeaderControl
      Align = alTop
      Left = 16
      Top = 222
      Width = 772
      Height = 34
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 6
      Margins.Right = 16
      Margins.Bottom = 0
      Sections = <
        item
          Text = '#'
          Width = 48
          Alignment = gtaCenter
          AllowMove = False
          Fixed = True
        end
        item
          Text = 'Customer'
          Width = 220
        end
        item
          Text = 'City'
          Width = 160
        end
        item
          Text = 'Country'
          Width = 140
        end
        item
          Text = 'Revenue'
          Width = 140
          Alignment = gtaTrailing
          SortIndicator = hsiDescending
        end
        item
          Text = 'Orders'
          Width = 100
          Alignment = gtaTrailing
        end
        item
          Text = 'Notes'
          Width = 240
        end>
      SortMode = hsmSingle
      StretchLastSection = True
      OnSectionClick = SectionClick
      OnSectionResized = SectionResized
      OnSectionMoved = SectionMoved
      OnSortChanged = SortChanged
    end
    object TableNote: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 268
      Width = 772
      Height = 44
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 12
      Margins.Right = 16
      Margins.Bottom = 0
      TabStop = False
      TextRole = gtrSecondary
      Font.Height = -13
      HorizontalTextAlign = gtaLeading
      VerticalTextAlign = gtaLeading
      WordWrapping = True
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      Text = 'The scroll buttons on the left change OffsetX: an application sets it from the horizontal scroll position of the grid or list under the header.'
    end
  end
end
