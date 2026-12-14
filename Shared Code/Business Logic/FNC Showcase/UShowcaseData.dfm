object ShowcaseData: TShowcaseData
  OnCreate = DataModuleCreate
  Height = 300
  Width = 420
  object Customers: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 48
    Top = 32
    object CustomersName: TStringField
      DisplayWidth = 30
      DisplayLabel = 'Customer'
      FieldName = 'Name'
      Size = 60
    end
    object CustomersRegion: TStringField
      Visible = False
      FieldName = 'Region'
      Size = 20
    end
    object CustomersContact: TStringField
      Visible = False
      FieldName = 'Contact'
      Size = 60
    end
    object CustomersLate: TIntegerField
      FieldName = 'Late'
    end
    object CustomersLateAmount: TFloatField
      DisplayLabel = 'Late amount'
      FieldName = 'LateAmount'
      DisplayFormat = '#,##0.00'
    end
    object CustomersOrderCount: TIntegerField
      DisplayLabel = 'Orders'
      FieldName = 'OrderCount'
    end
    object CustomersRevenue: TFloatField
      FieldName = 'Revenue'
      DisplayFormat = '#,##0.00'
    end
    object CustomersLastOrder: TDateField
      Visible = False
      DisplayLabel = 'Last order'
      FieldName = 'LastOrder'
      DisplayFormat = 'd mmm yyyy'
    end
  end
  object Orders: TFDMemTable
    IndexFieldNames = 'Customer;OrderDate:D'
    MasterSource = CustomersSource
    MasterFields = 'Name'
    DetailFields = 'Customer'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 160
    Top = 32
    object OrdersId: TIntegerField
      DisplayLabel = 'Order'
      FieldName = 'Id'
    end
    object OrdersCustomer: TStringField
      Visible = False
      FieldName = 'Customer'
      Size = 60
    end
    object OrdersOrderDate: TDateField
      DisplayLabel = 'Date'
      FieldName = 'OrderDate'
      DisplayFormat = 'd mmm yyyy'
    end
    object OrdersAmount: TFloatField
      FieldName = 'Amount'
      DisplayFormat = '#,##0.00'
    end
    object OrdersStatus: TStringField
      FieldName = 'Status'
      Size = 12
    end
    object OrdersFulfilment: TIntegerField
      FieldName = 'Fulfilment'
      DisplayFormat = '0 %'
    end
    object OrdersExpress: TBooleanField
      FieldName = 'Express'
    end
  end
  object OrderList: TFDMemTable
    IndexFieldNames = 'OrderDate:D;Id:D'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 272
    Top = 32
    object OrderListId: TIntegerField
      DisplayLabel = 'Order'
      DisplayWidth = 6
      FieldName = 'Id'
    end
    object OrderListCustomer: TStringField
      DisplayWidth = 20
      FieldName = 'Customer'
      Size = 60
    end
    object OrderListRegion: TStringField
      DisplayWidth = 10
      FieldName = 'Region'
      Size = 20
    end
    object OrderListOrderDate: TDateField
      DisplayLabel = 'Date'
      DisplayWidth = 11
      FieldName = 'OrderDate'
      DisplayFormat = 'd mmm yyyy'
    end
    object OrderListAmount: TFloatField
      DisplayWidth = 9
      FieldName = 'Amount'
      DisplayFormat = '#,##0.00'
    end
    object OrderListStatus: TStringField
      DisplayWidth = 8
      FieldName = 'Status'
      Size = 12
    end
    object OrderListFulfilment: TIntegerField
      DisplayWidth = 5
      Visible = False
      FieldName = 'Fulfilment'
      DisplayFormat = '0 %'
    end
    object OrderListExpress: TBooleanField
      Visible = False
      FieldName = 'Express'
    end
  end
  object CustomersSource: TDataSource
    DataSet = Customers
    Left = 48
    Top = 112
  end
  object OrdersSource: TDataSource
    DataSet = Orders
    Left = 160
    Top = 112
  end
  object OrderListSource: TDataSource
    DataSet = OrderList
    Left = 272
    Top = 112
  end
end
