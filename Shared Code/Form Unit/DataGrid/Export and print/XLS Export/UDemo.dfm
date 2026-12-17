inherited Form1: TForm1
  Caption = 'TMS FNC UI Pack - DataGrid Excel import and export'
  OnCreate = FormCreate
  inherited DemoHeader: TTMSFNCPanel
    inherited DemoTexts: TTMSFNCPanel
      inherited DemoCrumb: TTMSFNCHTMLText
        Text = 'UI Pack / DataGrid / Export and print'
      end
      inherited DemoTitle: TTMSFNCHTMLText
        Text = 'XLS Export'
      end
      inherited DemoDescription: TTMSFNCHTMLText
        Text = 'Import an Excel file into the grid or export the grid to Excel, with colours, alignment, merged cells and images'
      end
    end
  end
  inherited SettingsPanel: TTMSFNCPanel
    object ImportCaption: TTMSFNCHTMLText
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
      Text = '<b>Import</b>'
    end
    object ImportNote: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 36
      Width = 232
      Height = 40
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
      Text = 'CARS.xls, next to the application, with its cell properties.'
    end
    object ImportButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 84
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Import CARS.xls'
      OnClick = ImportButtonClick
    end
    object SampleButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 124
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Sample cells'
      OnClick = SampleButtonClick
    end
    object ExportCaption: TTMSFNCHTMLText
      Align = alTop
      Left = 14
      Top = 170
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
      Text = '<b>Export</b>'
    end
    object OpenFileCheck: TTMSFNCCheckBox
      Align = alTop
      Left = 14
      Top = 194
      Width = 232
      Height = 28
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Open the file after the export'
      WordWrapping = True
      OnChange = SettingChange
    end
    object ExportButton: TTMSFNCButton
      Align = alTop
      Left = 14
      Top = 230
      Width = 232
      Height = 32
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Export to gridexport.xls'
      OnClick = ExportButtonClick
    end
  end
  inherited DemoContent: TTMSFNCPanel
    object Grid: TTMSFNCDataGrid
      Align = alClient
      Left = 0
      Top = 0
      Width = 784
      Height = 616
      BitmapContainer = BitmapContainer
      OnGetCellLayout = GridGetCellLayout
    end
  end
  object BitmapContainer: TTMSFNCBitmapContainer
    Left = 344
    Top = 648
    Width = 26
    Height = 26
    Visible = True
    Items = <
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000100000
          001008060000001FF3FF610000000473424954080808087C0864880000027C49
          44415478DAA5935B48936118C77FDF7461936999563298207553DEA462654208
          6B14DD94B0B08B4028221483704911911181690661A79B20946E122C8892402C
          82305D276786599E66C3633A6B1EDAE9EDFDBE4D37CAAE7AE1E1E37B0EFFE7FF
          FCDFE755F8CFA3FCE9D87F951C7F80EA90C02222093A1DC4EB685514CE3CB1F3
          F69F00D65A6EAE4B4C2A3DB2FB385B33B2F0FBBD7816C618F7B8700E7EC0F1B5
          47FA824D8FED1CFA0B606F0D0F4C29E9B61B471B71BA1BE81A6E201092093223
          4E5A823E13EF8291E7CE6EE67F856E492665CB002A6D6382E1CDF5638DB4F596
          31ED1DD3682B312D8408DB8C270547DF34FE20B9EA385AD8524D5B49E1E1C28D
          691E7AC75BB48E6A6735A8EAA032F105E05481A0B64DA17F045C13BC68A9A450
          03B05623AA8A2B714ED6B0E80B174BD1D0C96F50222CFAA1A240684CEA5F2B8C
          7C834FC32019281AC01E0970D67682EEA93B9CCC0B27D6B52BE825882F08F67C
          B12CF46D49DA258B9D03F0F47404C07A0551BAAF0897AF99F29C68F2E5570AE7
          7645FFAF7528181360B01FBA6201E40D085BFE4EFCC676BC72848ADC68D1D2A9
          732818F4A08F832F9F157A8645CC0817E9C8D9B23ECF6CF6A1183CCCA920D951
          903A497BB52C5E150FB35352C4211818129DCF2EB05D03C82EE660C60E9AB337
          2593669E95171F563D14D903B5AB6A4129E6409F429F5BE07250F4EE3E0F9716
          C96039CFBDA4546C9B4D3AD23684484E95C57191A814D2233B4F8C41FFA86076
          92A6D64B94C8C87CEC2A9BAD55DC35ACC192BE568A65086FA0562FA7F9390FA3
          3302EF77ADD82EDDAE951E5366D601F24DDB288F4F244F446450C708CCD1E97E
          4FFDC747BC5C2A5EF135AAE34833494BFAC3FF439A5BA51DEBFC0D100CF21108
          15343C0000000049454E44AE426082}
        Name = '1'
        Tag = 0
      end
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000100000
          001008060000001FF3FF610000000473424954080808087C086488000001E449
          44415478DA6364C00136EF3A349D9191298391918181114830B330AF75B7B708
          4157C7884DF3A65D470E32FCFB6B77EBDE2386EF3F7F3330FCFFCFC0C4C4C4F0
          F1EB979AAEEADC5682066CDB73F4FFB55BF7192E5EB93469F1B4AE45150D9D71
          62E232796F5EBF5CDB56571442D0809DFB8FFF3F7DF11A434D41B22490FBC2C9
          C9493EBBA8E6C1A56B37191ACB3219711A70E4E4F9FFBB0F9E60B03233643879
          FE2A435D6132583E343494392639F7CFB94B57F11BB075EF91FFA7CE5E061A60
          C070FCEC258686E274B8FCA65D87FE9FBD40A40196A6FA0C474E5D606829CF62
          84B9CAC2448FE1C4994BC41B70F8E40586D68A2CC6CDBB0FFD3F03F40EC85BC7
          4E9D2764C061A00157180CF53419CE5EBAC6D05C866480B901C331A0A14419C0
          CFCFCBA0A3A9C2F0F7CF1F86CF5FBE315CBD7117E8027DA00B2EE23760DBBE23
          FF4F9EB90C526452DF35FD0C4C1CC4DF71E0D899E3840CD8BCF3E0FF33C0F887
          2A3246923ABBE3C0D1FFC74F1108C4A56BB6DCBE75EFB18AAA923C434C88175C
          6EEB9E23FF9F3E7FC970F9C69D3B935BCB55F1A5442DA0D3AFCA498B33C8C948
          31FCFBF70F940D181E3D7DCEF0F4F92B90EDDA4035D7F0190002C6B9D51D2B84
          F8F9556002EF3EBC3B3DB9AD3A13E41574C558F302C82540CC89C4FF0CC4B7B0
          290400D9F6F811496ACF6F0000000049454E44AE426082}
        Name = '2'
        Tag = 0
      end
      item
        Bitmap.Data = {
          0954506E67496D61676589504E470D0A1A0A0000000D49484452000000100000
          001008060000001FF3FF610000000473424954080808087C0864880000018549
          44415478DA95D04F28C3611CC7F1CF4F8CA38365C9C59F72B0D1466ADAC92E44
          64DAC185140B7150D49245561B92C3FC298D03BB29C54952943149CC5C848312
          6AFFFC6CAC7EFDCC1E3FBF4233E6F1D473F9F67DBD9F7A18FCE35C4C38091FE3
          A1306A998F19438B87AD56D2A56A832F180473E78562A08AA10E0C5AA6495F77
          2B66E7675093AEC5031B4676EC092AB38EF93370685291628315E3CBE7A8AFD5
          62737B0325B772C8B81B54CC75260FB84C6AA26E9402FE5B5C4BDAE138222891
          1762E7600736F358B9B072CC24C53A19E00B00AC709FBC38CBECC5929BC19465
          44C4BFFEC1170E0A98059E43C29483E334172D33279FF8C740220E0B5B2F58F0
          14A0C3E68CC30981DFB0DD5308836D3701C705F6055CF94FFC19701ACB89469F
          030404C83E526331E05F6F20594A3570B925BC7E0F4422404A940A8B01DF4A1D
          916A9AC0477848F62681D730EC674554580C2C8EB612597E1EAA959948B977C3
          BE7605C3AC8B0A8B81A19E6692110D412F4F03C7A5A2B47F951A7F7C62D9B719
          357E3F6F9D3FBB113156D07A0000000049454E44AE426082}
        Name = '3'
        Tag = 0
      end>
  end
  object ExcelIO: TTMSFNCDataGridExcelIO
    Left = 440
    Top = 648
    DataGrid = Grid
    Options.ExportCellProperties = True
    Options.ExportImages = True
    Options.ExportOverwrite = omAlways
    Options.ImportCellProperties = True
  end
end
