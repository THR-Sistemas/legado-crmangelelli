object frmCadIntegracaoEntrada: TfrmCadIntegracaoEntrada
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Integra'#231#227'o de Entrada - Pesos'
  ClientHeight = 443
  ClientWidth = 1025
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pFundo: TPanel
    Left = 0
    Top = 0
    Width = 1025
    Height = 406
    Align = alClient
    TabOrder = 0
    object pItens: TPanel
      Left = 456
      Top = 1
      Width = 568
      Height = 404
      Align = alRight
      TabOrder = 0
      object Label1: TLabel
        Left = 1
        Top = 1
        Width = 566
        Height = 18
        Align = alTop
        Alignment = taCenter
        Caption = 'Confer'#234'ncia'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        ExplicitWidth = 90
      end
      object cxGrid1: TcxGrid
        Left = 1
        Top = 19
        Width = 566
        Height = 384
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        PopupMenu = PopupMenu2
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.PriorPage.Enabled = False
          Navigator.Buttons.PriorPage.Visible = False
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.NextPage.Enabled = False
          Navigator.Buttons.NextPage.Visible = False
          Navigator.Buttons.Insert.Enabled = False
          Navigator.Buttons.Insert.Visible = False
          Navigator.Buttons.Append.Enabled = False
          Navigator.Buttons.Delete.Enabled = False
          Navigator.Buttons.Delete.Visible = False
          Navigator.Buttons.Edit.Enabled = False
          Navigator.Buttons.Edit.Visible = False
          Navigator.Buttons.Post.Enabled = False
          Navigator.Buttons.Post.Visible = False
          Navigator.Buttons.Cancel.Enabled = False
          Navigator.Buttons.Cancel.Visible = False
          Navigator.Buttons.Refresh.Enabled = False
          Navigator.Buttons.Refresh.Visible = False
          Navigator.Buttons.SaveBookmark.Enabled = False
          Navigator.Buttons.SaveBookmark.Visible = False
          Navigator.Buttons.GotoBookmark.Enabled = False
          Navigator.Buttons.GotoBookmark.Visible = False
          Navigator.Buttons.Filter.Enabled = False
          Navigator.Buttons.Filter.Visible = False
          FilterBox.CustomizeDialog = False
          DataController.DataSource = dsConferencia
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
            end
            item
              Kind = skSum
            end
            item
              Kind = skSum
            end>
          DataController.Summary.SummaryGroups = <>
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.DateFormat = 'DD/MM/YYYY'
          DateTimeHandling.Grouping = dtgByDate
          DateTimeHandling.HourFormat = 'HH:NN:SS'
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.FooterAutoHeight = True
          OptionsView.FooterMultiSummaries = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1CODIGOAUXILIAR: TcxGridDBColumn
            DataBinding.FieldName = 'CODIGOAUXILIAR'
            Width = 67
          end
          object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAO'
            Width = 158
          end
          object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
            DataBinding.FieldName = 'QUANTIDADE'
          end
          object cxGrid1DBTableView1CODUNDCOMPRA: TcxGridDBColumn
            DataBinding.FieldName = 'CODUNDCOMPRA'
            Width = 94
          end
          object cxGrid1DBTableView1PESOAPONTADO: TcxGridDBColumn
            DataBinding.FieldName = 'PESOAPONTADO'
            Width = 80
          end
          object cxGrid1DBTableView1QTDEAPONTADA: TcxGridDBColumn
            DataBinding.FieldName = 'QTDEAPONTADA'
            Width = 88
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 448
      Top = 1
      Width = 8
      Height = 404
      AlignSplitter = salRight
      Control = pItens
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 447
      Height = 404
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      object Label2: TLabel
        Left = 0
        Top = 0
        Width = 447
        Height = 18
        Align = alTop
        Alignment = taCenter
        Caption = 'Pedido'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
        ExplicitWidth = 51
      end
      object Panel3: TPanel
        Left = 0
        Top = 18
        Width = 447
        Height = 111
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object DBText1: TDBText
          Left = 8
          Top = 27
          Width = 72
          Height = 17
          DataField = 'CODCFO'
          DataSource = dmMovimentos.dsMov
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBText2: TDBText
          Left = 96
          Top = 27
          Width = 329
          Height = 17
          DataField = 'CLIENTE'
          DataSource = dmMovimentos.dsMov
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 96
          Top = 8
          Width = 33
          Height = 13
          Caption = 'Cliente'
        end
        object Label3: TLabel
          Left = 8
          Top = 8
          Width = 59
          Height = 13
          Caption = 'C'#243'd. Cliente'
        end
        object GroupBox1: TGroupBox
          Left = 208
          Top = 50
          Width = 225
          Height = 46
          Caption = ' Entrada '
          TabOrder = 0
          object dbeCodigo: TDBEdit
            Left = 11
            Top = 18
            Width = 86
            Height = 21
            DataField = 'CODIGOAUXILIAR'
            DataSource = dsTemp
            TabOrder = 0
            OnExit = dbeCodigoExit
            OnKeyPress = dbeCodigoKeyPress
          end
          object dbePeso: TDBEdit
            Left = 103
            Top = 18
            Width = 114
            Height = 21
            DataField = 'PESO'
            DataSource = dsTemp
            TabOrder = 1
            OnKeyPress = dbePesoKeyPress
          end
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 129
        Width = 447
        Height = 191
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        PopupMenu = PopupMenu1
        TabOrder = 1
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.PriorPage.Enabled = False
          Navigator.Buttons.PriorPage.Visible = False
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.NextPage.Enabled = False
          Navigator.Buttons.NextPage.Visible = False
          Navigator.Buttons.Insert.Enabled = False
          Navigator.Buttons.Insert.Visible = False
          Navigator.Buttons.Append.Enabled = False
          Navigator.Buttons.Delete.Enabled = False
          Navigator.Buttons.Delete.Visible = False
          Navigator.Buttons.Edit.Enabled = False
          Navigator.Buttons.Edit.Visible = False
          Navigator.Buttons.Post.Enabled = False
          Navigator.Buttons.Post.Visible = False
          Navigator.Buttons.Cancel.Enabled = False
          Navigator.Buttons.Cancel.Visible = False
          Navigator.Buttons.Refresh.Enabled = False
          Navigator.Buttons.Refresh.Visible = False
          Navigator.Buttons.SaveBookmark.Enabled = False
          Navigator.Buttons.SaveBookmark.Visible = False
          Navigator.Buttons.GotoBookmark.Enabled = False
          Navigator.Buttons.GotoBookmark.Visible = False
          Navigator.Buttons.Filter.Enabled = False
          Navigator.Buttons.Filter.Visible = False
          FilterBox.CustomizeDialog = False
          DataController.DataSource = dsConf
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
            end
            item
              Kind = skSum
            end
            item
              Kind = skSum
            end>
          DataController.Summary.SummaryGroups = <>
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.DateFormat = 'DD/MM/YYYY'
          DateTimeHandling.Grouping = dtgByDate
          DateTimeHandling.HourFormat = 'HH:NN:SS'
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.FooterAutoHeight = True
          OptionsView.FooterMultiSummaries = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView1SEQ: TcxGridDBColumn
            DataBinding.FieldName = 'SEQ'
          end
          object cxGridDBTableView1CODAUXILIAR: TcxGridDBColumn
            DataBinding.FieldName = 'CODAUXILIAR'
          end
          object cxGridDBTableView1PESO: TcxGridDBColumn
            DataBinding.FieldName = 'PESO'
          end
          object cxGridDBTableView1Column1: TcxGridDBColumn
            DataBinding.FieldName = 'SEQCONF'
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 320
        Width = 447
        Height = 84
        Align = alBottom
        TabOrder = 2
        object lblDescricao: TLabel
          Left = 1
          Top = 13
          Width = 443
          Height = 57
          Alignment = taCenter
          AutoSize = False
          Caption = 'descri'#231#227'o'
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -48
          Font.Name = 'Arial Narrow'
          Font.Style = []
          ParentFont = False
        end
      end
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 406
    Width = 1025
    Height = 37
    Align = alBottom
    TabOrder = 1
    object btnCancelar: TJvXPButton
      Tag = 1
      Left = 924
      Top = 3
      Width = 94
      Height = 29
      Hint = 'CRMi|Cancelar|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Cancelar'
      TabOrder = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelarClick
    end
    object btnGravar: TJvXPButton
      Tag = 1
      Left = 824
      Top = 3
      Width = 94
      Height = 29
      Hint = 'CRMi|Gravar Pesos|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Gravar Pesos'
      TabOrder = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = btnGravarClick
    end
    object btnRecarregar: TJvXPButton
      Tag = 1
      Left = 724
      Top = 3
      Width = 94
      Height = 29
      Hint = 'CRMi|Gravar Pesos|0'
      CustomHint = dmPrincipal.BalloonHint1
      Caption = 'Recarregar'
      TabOrder = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = btnRecarregarClick
    end
  end
  object cdsConferencia: TClientDataSet
    Aggregates = <>
    Filtered = True
    Params = <>
    Left = 760
    Top = 64
    object cdsConferenciaCODIGOAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsConferenciaDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object cdsConferenciaQUANTIDADE: TFloatField
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsConferenciaCODUNDCOMPRA: TStringField
      DisplayLabel = 'C'#243'd. Und'
      FieldName = 'CODUNDCOMPRA'
      Size = 10
    end
    object cdsConferenciaPESOAPONTADO: TFloatField
      DisplayLabel = 'Peso Apontado'
      FieldName = 'PESOAPONTADO'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsConferenciaQTDEAPONTADA: TIntegerField
      DisplayLabel = 'Qtde. Apontada'
      FieldName = 'QTDEAPONTADA'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsConferenciaIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsConferenciaNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
    end
    object cdsConferenciaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
  end
  object dsConferencia: TDataSource
    DataSet = cdsConferencia
    Left = 648
    Top = 64
  end
  object cdsTemp: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 760
    Top = 129
    object cdsTempPESO: TFloatField
      FieldName = 'PESO'
      DisplayFormat = '##,###,###0.00'
    end
    object cdsTempCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
    end
  end
  object dsTemp: TDataSource
    DataSet = cdsTemp
    Left = 648
    Top = 129
  end
  object sqlConf: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * '#13#10'FROM ZTCONFERENCIA'#13#10'WHERE CODCOLIGADA =:CODCOLIGADA'#13#10 +
      'AND IDMOV =:IDMOV'#13#10'AND CODUND <> '#39'CX'#39
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 576
    Top = 217
    object sqlConfCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfSEQ: TIntegerField
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlConfCODAUXILIAR: TStringField
      FieldName = 'CODAUXILIAR'
      Size = 30
    end
    object sqlConfPESO: TFMTBCDField
      FieldName = 'PESO'
      Precision = 15
      Size = 4
    end
    object sqlConfSEQCONF: TIntegerField
      FieldName = 'SEQCONF'
      ProviderFlags = [pfInWhere]
    end
    object sqlConfCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlConfRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlConfRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlConfRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlConfRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
  end
  object dspConf: TDataSetProvider
    DataSet = sqlConf
    UpdateMode = upWhereKeyOnly
    Left = 656
    Top = 217
  end
  object cdsConf: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Filtered = True
    Params = <>
    ProviderName = 'dspConf'
    OnNewRecord = cdsConfNewRecord
    Left = 576
    Top = 273
    object cdsConfCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfSEQ: TIntegerField
      DisplayLabel = 'Sequencial'
      FieldName = 'SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsConfCODAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODAUXILIAR'
      Size = 30
    end
    object cdsConfPESO: TFMTBCDField
      DisplayLabel = 'Peso'
      FieldName = 'PESO'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsConfCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsConfRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsConfRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsConfRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsConfRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsConfSEQCONF: TIntegerField
      DisplayLabel = 'Seq. Config'
      FieldName = 'SEQCONF'
      ProviderFlags = []
    end
    object cdsConfULTIMO: TAggregateField
      FieldName = 'ULTIMO'
      Active = True
      DisplayName = ''
      Expression = 'MAX(SEQCONF)'
    end
  end
  object dsConf: TDataSource
    DataSet = cdsConf
    Left = 656
    Top = 273
  end
  object PopupMenu1: TPopupMenu
    Left = 369
    Top = 169
    object Deletar1: TMenuItem
      Caption = 'Deletar Peso'
      OnClick = Deletar1Click
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 521
    Top = 137
    object EditarProduto1: TMenuItem
      Caption = 'Editar Produto'
      OnClick = EditarProduto1Click
    end
    object ExcluirProduto1: TMenuItem
      Caption = 'Excluir Produto'
      OnClick = ExcluirProduto1Click
    end
  end
end
