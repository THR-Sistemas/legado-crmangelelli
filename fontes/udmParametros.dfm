object dmParametros: TdmParametros
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 152
  Width = 305
  object dsParametros: TDataSource
    DataSet = cdsParametros
    Left = 231
    Top = 15
  end
  object dspParametros: TDataSetProvider
    DataSet = sqlParametros
    Left = 96
    Top = 16
  end
  object cdsParametros: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspParametros'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 168
    Top = 16
  end
  object sqlParametros: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 'SELECT *'#13#10'FROM CRMPARAMETROS'#13#10'WHERE CODCOLIGADA = :PCOLIG'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
  end
  object sdsRelatorio: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 'SELECT IDREL,NOME FROM CRMREL'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 25
    Top = 72
    object sdsRelatorioIDREL: TIntegerField
      FieldName = 'IDREL'
    end
    object sdsRelatorioNOME: TStringField
      FieldName = 'NOME'
      Size = 40
    end
  end
  object dsRelatorio: TDataSource
    DataSet = sdsRelatorio
    Left = 97
    Top = 72
  end
end
