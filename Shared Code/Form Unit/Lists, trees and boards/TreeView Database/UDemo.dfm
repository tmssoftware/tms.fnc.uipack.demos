inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - TreeView Database'
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Lists, trees and boards'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'TreeView Database'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'A tree bound to a data source: a catalog table with parent keys, customers and orders as levels'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object OptionsCaption: TTMSFNCHTMLText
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
      Text = '<b>DataOptions.Options</b>'
    end
    object EditCheck: TTMSFNCCheckBox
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
      Text = 'Edit in place (taoEdit)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CheckCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 64
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Check box writes Active (taoCheck)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReparentCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 108
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Drag onto a node moves it (taoReparent)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ReorderCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 152
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Drag between siblings reorders (taoReorder)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SyncCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 196
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Selection follows the record (taoSyncSelection)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object LoadingCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 254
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
      Text = '<b>Loading</b>'
    end
    object OnExpandCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 278
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Load children when a node expands'
      WordWrapping = True
      OnChange = SettingChange
    end
    object CollapsedRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 322
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Expand'
      Text = 'Collapsed'
      WordWrapping = True
      OnChange = SettingChange
    end
    object FirstLevelRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 350
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      GroupName = 'Expand'
      Text = 'Expand the first level'
      WordWrapping = True
      OnChange = SettingChange
    end
    object AllRadio: TTMSFNCRadioButton
      Align = alTop
      Left = 14
      Top = 378
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      GroupName = 'Expand'
      Text = 'Expand everything'
      WordWrapping = True
      OnChange = SettingChange
    end
    object HeadersCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 406
      Width = 232
      Height = 44
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Checked = True
      Text = 'Caption row per level (LevelHeaders)'
      WordWrapping = True
      OnChange = SettingChange
    end
    object SettingsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 458
      Width = 232
      Height = 80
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
      Text = 'Deleting a category moves its products to its parent (DeleteChildrenMode of the internal adapter).'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object ContentTabs: TTMSFNCTabSet
      Align = alTop
      Left = 0
      Top = 0
      Width = 804
      Height = 40
      Tabs = <
        item
          Text = 'Catalog'
        end
        item
          Text = 'Customers and orders'
        end>
      ActiveTabIndex = 0
      OnChangeTab = TabChange
    end
    object CatalogPage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 40
      Width = 804
      Height = 576
      TabStop = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object CatalogNavigator: TTMSFNCDataNavigator
        Align = alBottom
        Left = 0
        Top = 540
        Width = 804
        Height = 36
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        VisibleButtons = [dnbFirst, dnbPrior, dnbNext, dnbLast, dnbDelete]
      end
      object CatalogBar: TTMSFNCPanel
        Align = alTop
        Left = 0
        Top = 0
        Width = 804
        Height = 40
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 4
        TabStop = False
        Header.Visible = False
        Fill.Kind = gfkNone
        Stroke.Kind = gskNone
        object AddChildButton: TTMSFNCButton
          Align = alLeft
          Left = 0
          Top = 4
          Width = 120
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 8
          Margins.Bottom = 4
          Text = 'Add a child'
          OnClick = AddChildClick
        end
        object AddRootButton: TTMSFNCButton
          Align = alLeft
          Left = 128
          Top = 4
          Width = 170
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 8
          Margins.Bottom = 4
          Text = 'Add a root category'
          OnClick = AddRootClick
        end
        object DeleteButton: TTMSFNCButton
          Align = alLeft
          Left = 306
          Top = 4
          Width = 190
          Height = 32
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 8
          Margins.Bottom = 4
          Text = 'Delete the selected node'
          OnClick = DeleteClick
        end
      end
      object CatalogTree: TTMSFNCTreeView
        Align = alClient
        Left = 0
        Top = 52
        Width = 804
        Height = 480
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
      end
    end
    object OrdersPage: TTMSFNCPanel
      Align = alClient
      Left = 0
      Top = 40
      Width = 804
      Height = 576
      TabStop = False
      Visible = False
      Header.Visible = False
      Fill.Kind = gfkNone
      Stroke.Kind = gskNone
      object LinesGrid: TTMSFNCDataGrid
        Align = alRight
        Left = 504
        Top = 8
        Width = 300
        Height = 568
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Options.Editing.Enabled = False
      end
      object OrdersTree: TTMSFNCTreeView
        Align = alClient
        Left = 0
        Top = 8
        Width = 488
        Height = 568
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 8
        Margins.Bottom = 0
      end
    end
  end
end
