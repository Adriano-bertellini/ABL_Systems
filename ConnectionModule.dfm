object FireDacFirebird3Connection: TFireDacFirebird3Connection
  OldCreateOrder = True
  Height = 198
  Width = 282
  object Connection: TFDConnection
    Params.Strings = (
      'Database=R:\Banco\ABL Systems\BANCO.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    Left = 63
    Top = 7
  end
  object AurConnection: TAureliusConnection
    AdapterName = 'FireDac'
    AdaptedConnection = Connection
    SQLDialect = 'Firebird3'
    Left = 63
    Top = 63
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    VendorLib = 'R:\ABL\fbclient.dll'
    Left = 147
    Top = 7
  end
end
