inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - Memo Sources'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / Input and editing'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'Memo Sources'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Open source files in tabs, load a file and save it back'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object FilesCaption: TTMSFNCHTMLText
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
      Text = '<b>Files</b>'
    end
    object OpenButton: TTMSFNCButton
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
      Text = 'Open a file...'
      OnClick = OpenButtonClick
    end
    object SaveButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 76
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Save the active file as...'
      OnClick = SaveButtonClick
    end
    object TabsCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 122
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
      Text = '<b>Tabs</b>'
    end
    object TabsNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 146
      Width = 232
      Height = 112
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
      Text = 'Each tab is one source of the memo, with its own text, language and caret. The + tab adds an empty source, the cross closes one.'
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object FileTabs: TTMSFNCTabSet
      Align = alTop
      Left = 16
      Top = 8
      Width = 752
      Height = 36
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Options.CloseMode = tcmTab
      Options.CloseAction = ttcaFree
      Options.InsertMode = timTab
      Tabs = <
        item
          Text = 'Invoice.pas'
        end
        item
          Text = 'settings.json'
        end
        item
          Text = 'index.html'
        end>
      OnBeforeCloseTab = FileTabsBeforeCloseTab
      OnChangeTab = FileTabsChangeTab
      OnInsertTab = FileTabsInsertTab
    end
    object Editor: TTMSFNCMemo
      Align = alClient
      Left = 16
      Top = 44
      Width = 752
      Height = 540
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 16
      Options.WordWrap = wwtOff
      ActiveSource = 0
      Sources = <
        item
          Name = 'Invoice.pas'
          Language = mlPascal
          Lines.Strings = (
            'unit Invoice;'
            ''
            'interface'
            ''
            'type'
            '  TInvoiceLine = record'
            '    Article: string;'
            '    Quantity: Integer;'
            '    UnitPrice: Currency;'
            '    function Total: Currency;'
            '  end;'
            ''
            'implementation'
            ''
            'function TInvoiceLine.Total: Currency;'
            'begin'
            '  Result := Quantity * UnitPrice;'
            'end;'
            ''
            'end.')
        end
        item
          Name = 'settings.json'
          Language = mlJSON
          Lines.Strings = (
            '{'
            '  "theme": "Fluent",'
            '  "mode": "dark",'
            '  "autosave": true,'
            '  "recentFiles": ['
            '    "Invoice.pas",'
            '    "index.html"'
            '  ]'
            '}')
        end
        item
          Name = 'index.html'
          Language = mlHtml
          Lines.Strings = (
            '<!DOCTYPE html>'
            '<html>'
            '  <head>'
            '    <title>Invoices</title>'
            '  </head>'
            '  <body>'
            '    <h1>Open invoices</h1>'
            '    <p>Three invoices wait for approval.</p>'
            '  </body>'
            '</html>')
        end>
    end
  end
end
