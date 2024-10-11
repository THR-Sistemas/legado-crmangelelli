inherited frmSelecionaRelatorio: TfrmSelecionaRelatorio
  Caption = 'CRM - Selecione o Relat'#243'rio'
  ClientHeight = 139
  ClientWidth = 443
  ExplicitWidth = 449
  ExplicitHeight = 168
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 122
    Top = 27
    Width = 63
    Height = 20
    Caption = 'Relat'#243'rio'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  inherited StatusBar1: TStatusBar
    Top = 120
    Width = 443
  end
  inherited pnlBotoes: TPanel
    Height = 120
    inherited PageControl1: TPageControl
      Height = 120
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 108
        ExplicitHeight = 284
        inherited Panel2: TPanel
          Height = 110
        end
      end
    end
  end
  object lcbRelatorio: TcxLookupComboBox
    Left = 122
    Top = 49
    ParentFont = False
    Properties.KeyFieldNames = 'IDREL'
    Properties.ListColumns = <
      item
        FieldName = 'NOME'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = dsRelatorio
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -16
    Style.Font.Name = 'Tahoma'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 2
    Width = 303
  end
  object sdsRelatorio: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 'SELECT IDREL,NOME FROM CRMREL'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 296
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
    Left = 376
  end
end
