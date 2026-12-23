inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - ListView'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'ListView'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Files in four views with groups, check boxes and rename, and a virtual list of a million rows'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ViewCaption: TTMSFNCHTMLText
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
      Text = '<b>View</b>'
    end
    object IconRadio: TTMSFNCRadioButton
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
      GroupName = 'View'
      Text = 'Large icons'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SmallIconRadio: TTMSFNCRadioButton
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
      GroupName = 'View'
      Text = 'Small icons'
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
      GroupName = 'View'
      Text = 'List'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReportRadio: TTMSFNCRadioButton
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
      Checked = True
      GroupName = 'View'
      Text = 'Report'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FilesCaption: TTMSFNCHTMLText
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
      Text = '<b>Files</b>'
    end
    object GroupsCheck: TTMSFNCCheckBox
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
      Checked = True
      Text = 'Groups'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ChecksCheck: TTMSFNCCheckBox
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
      Text = 'Check boxes'
      WordWrapping = True
      OnChange = SettingChange
    end
    object MultiCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 242
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Select several (Ctrl+click, Shift+click)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object RenameCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 270
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Rename with F2 or a second click'
      WordWrapping = True
      OnChange = SettingChange
    end
    object GridCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 314
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Grid lines in the report'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SortButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 350
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sort by size, largest first'
      OnClick = SortSizeClick
    end
    object AddButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 390
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Add a file'
      OnClick = AddFileClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FilesTitle: TTMSFNCHTMLText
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
    object FilesList: TTMSFNCListView
      Align = alTop
      Left = 16
      Top = 34
      Width = 772
      Height = 290
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 0
      Columns = <
        item
          Text = 'Name'
          Width = 240
        end
        item
          Text = 'Type'
          Width = 120
        end
        item
          Text = 'Size'
          Width = 100
          Alignment = gtaTrailing
        end
        item
          Text = 'Modified'
          Width = 120
        end>
      Groups = <
        item
          Text = 'Folders'
        end
        item
          Text = 'Documents'
        end
        item
          Text = 'Images'
        end>
      Items = <
        item
          Text = 'Projects'
          SubItems.Strings = (
            'Folder'
            ''
            '02/11/2026')
          IconName = 'Folder'
          Group = 0
        end
        item
          Text = 'Invoices'
          SubItems.Strings = (
            'Folder'
            ''
            '28/10/2026')
          IconName = 'Folder'
          Group = 0
        end
        item
          Text = 'Budget 2026.xlsx'
          SubItems.Strings = (
            'Spreadsheet'
            '48 KB'
            '28/10/2026')
          IconName = 'Document'
          Group = 1
        end
        item
          Text = 'Release notes.docx'
          SubItems.Strings = (
            'Document'
            '212 KB'
            '05/11/2026')
          IconName = 'Document'
          Group = 1
          Checked = True
        end
        item
          Text = 'Contract draft.pdf'
          SubItems.Strings = (
            'PDF'
            '1.4 MB'
            '30/10/2026')
          IconName = 'Document'
          Group = 1
        end
        item
          Text = 'Readme.txt'
          SubItems.Strings = (
            'Text'
            '2 KB'
            '06/11/2026')
          IconName = 'Document'
          Group = 1
        end
        item
          Text = 'Logo.png'
          SubItems.Strings = (
            'Image'
            '126 KB'
            '14/10/2026')
          IconName = 'Image'
          Group = 2
        end
        item
          Text = 'Team photo.jpg'
          SubItems.Strings = (
            'Image'
            '3.2 MB'
            '01/09/2026')
          IconName = 'Image'
          Group = 2
        end
        item
          Text = 'Banner.svg'
          SubItems.Strings = (
            'Image'
            '18 KB'
            '22/10/2026')
          IconName = 'Image'
          Group = 2
          Enabled = False
        end>
      ViewStyle = lvvsReport
      ShowGroups = True
      ShowCheckBoxes = True
      MultiSelect = True
      AllowRename = True
      OnSelectionChanged = FilesSelectionChange
      OnItemCheckChanged = FilesCheckChange
      OnBeforeUpdateItem = FilesBeforeUpdate
    end
    object OrdersTitle: TTMSFNCHTMLText
      Align = alTop
      Left = 16
      Top = 336
      Width = 772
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
      Text = '<b>Orders: a virtual list of 1,000,000 rows</b>'
    end
    object OrdersList: TTMSFNCListView
      Align = alClient
      Left = 16
      Top = 362
      Width = 772
      Height = 238
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 4
      Margins.Right = 16
      Margins.Bottom = 16
      Columns = <
        item
          Text = 'Order'
          Width = 150
        end
        item
          Text = 'City'
          Width = 130
        end
        item
          Text = 'Amount'
          Width = 110
          Alignment = gtaTrailing
        end
        item
          Text = 'Date'
          Width = 120
        end>
      VirtualMode = True
      VirtualItemCount = 1000000
      ItemIndex = 499999
      OnGetItemData = OrdersData
      OnItemIndexChanged = OrdersItemIndexChange
    end
  end
end
