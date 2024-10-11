inherited frmCadItmMovimentos: TfrmCadItmMovimentos
  Caption = 'CRM - Cadastro de Itens de Movimento'
  ClientHeight = 360
  ClientWidth = 656
  ExplicitWidth = 662
  ExplicitHeight = 389
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 341
    Width = 656
    ExplicitTop = 341
    ExplicitWidth = 656
  end
  inherited pnlBotoes: TPanel
    Height = 341
    ExplicitHeight = 341
    inherited PageControl1: TPageControl
      Height = 312
      ExplicitHeight = 312
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 284
        inherited Panel1: TPanel
          Height = 284
          ExplicitHeight = 284
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 284
        inherited Panel2: TPanel
          Height = 284
          ExplicitHeight = 284
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 312
      ExplicitTop = 312
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 540
    Height = 341
    ExplicitWidth = 540
    ExplicitHeight = 341
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 540
      Height = 341
      ActivePage = TabSheet1
      Align = alClient
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = 'Dados'
        object GroupBox1: TGroupBox
          Left = 0
          Top = 0
          Width = 532
          Height = 164
          Align = alTop
          TabOrder = 0
          object Label3: TLabel
            Left = 8
            Top = 14
            Width = 38
            Height = 13
            Caption = 'Produto'
          end
          object Label4: TLabel
            Left = 135
            Top = 14
            Width = 46
            Height = 13
            Caption = 'Descri'#231#227'o'
          end
          object Label5: TLabel
            Left = 8
            Top = 67
            Width = 56
            Height = 13
            Caption = 'Quantidade'
          end
          object Label7: TLabel
            Left = 97
            Top = 67
            Width = 39
            Height = 13
            Caption = 'Unidade'
          end
          object Label8: TLabel
            Left = 233
            Top = 67
            Width = 40
            Height = 13
            Caption = 'Vlr.Total'
          end
          object Label9: TLabel
            Left = 144
            Top = 67
            Width = 56
            Height = 13
            Caption = 'Prc.Unit'#225'rio'
          end
          object Label10: TLabel
            Left = 344
            Top = 67
            Width = 64
            Height = 13
            Caption = 'Data Entrega'
          end
          object lblQtdeOrig: TLabel
            Left = 446
            Top = 67
            Width = 63
            Height = 13
            Caption = 'Qtde Original'
          end
          object Label6: TLabel
            Left = 8
            Top = 112
            Width = 89
            Height = 13
            Caption = 'Qtde. Und. Pedido'
          end
          object dbedt_CodigoAuxiliar: TDBEdit
            Left = 8
            Top = 30
            Width = 121
            Height = 21
            Color = clInfoBk
            DataField = 'CODIGOAUXILIAR'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = dbedt_CodigoAuxiliarExit
          end
          object dbEdt_NomeFantasia: TDBEdit
            Left = 135
            Top = 30
            Width = 393
            Height = 21
            Color = clInfoBk
            DataField = 'NOMEFANTASIA'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
            OnExit = dbedt_CodigoAuxiliarExit
          end
          object dbedtQtde: TDBEdit
            Left = 8
            Top = 83
            Width = 85
            Height = 21
            Color = clInfoBk
            DataField = 'QUANTIDADE'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 2
            OnExit = dbedtQtdeExit
          end
          object dbedtUnd: TDBEdit
            Left = 97
            Top = 83
            Width = 43
            Height = 21
            Color = clBtnFace
            DataField = 'CODUND'
            DataSource = dmMovimentos.dsItmMov
            ReadOnly = True
            TabOrder = 3
          end
          object DBEdit6: TDBEdit
            Left = 233
            Top = 83
            Width = 106
            Height = 21
            Color = clBtnFace
            DataField = 'VALORTOTALITEM'
            DataSource = dmMovimentos.dsItmMov
            ReadOnly = True
            TabOrder = 5
          end
          object dbedtPrcUnitario: TDBEdit
            Left = 144
            Top = 83
            Width = 85
            Height = 21
            Color = clInfoBk
            DataField = 'PRECOUNITARIO'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 4
            OnExit = dbedtQtdeExit
          end
          object dbDataEntrega: TJvDBDateEdit
            Left = 343
            Top = 83
            Width = 99
            Height = 21
            DataField = 'DATAENTREGA'
            DataSource = dmMovimentos.dsItmMov
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 6
          end
          object dbedtQtdeOrig: TDBEdit
            Left = 446
            Top = 83
            Width = 81
            Height = 21
            Color = clBtnFace
            DataField = 'QUANTIDADEORIGINAL'
            DataSource = dmMovimentos.dsItmMov
            ReadOnly = True
            TabOrder = 7
          end
          object dbedtQtdeUndPedido: TDBEdit
            Tag = 2
            Left = 8
            Top = 128
            Width = 85
            Height = 21
            Color = clInfoBk
            DataField = 'QTDUNDPEDIDO'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 8
            OnExit = dbedtQtdeExit
          end
        end
        object gbCCusto: TGroupBox
          Left = 0
          Top = 208
          Width = 532
          Height = 45
          Align = alTop
          Caption = 'Centro de Custo'
          TabOrder = 2
          object DBEdt_CodCCusto: TDBEdit
            Left = 8
            Top = 18
            Width = 89
            Height = 21
            Color = clInfoBk
            DataField = 'CODCCUSTO'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = DBEdt_CodCCustoExit
          end
          object DbedtCusto_Nome: TDBEdit
            Left = 103
            Top = 18
            Width = 222
            Height = 21
            Color = clInfoBk
            DataField = 'CCUSTO'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
            OnExit = DBEdt_CodCCustoExit
          end
        end
        object gbNatureza: TGroupBox
          Left = 0
          Top = 164
          Width = 532
          Height = 44
          Align = alTop
          Caption = 'Natureza'
          TabOrder = 1
          object dbedt_CodNat: TDBEdit
            Left = 8
            Top = 16
            Width = 89
            Height = 21
            Color = clInfoBk
            DataField = 'CODNAT'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = dbedt_CodNatExit
          end
          object DbedtNatureza_Nome: TDBEdit
            Left = 103
            Top = 17
            Width = 220
            Height = 21
            Color = clInfoBk
            DataField = 'NATUREZA'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
            OnExit = dbedt_CodNatExit
          end
        end
        object GroupBox2: TGroupBox
          Left = 0
          Top = 253
          Width = 532
          Height = 45
          Align = alTop
          Caption = 'Observa'#231#227'o'
          TabOrder = 3
          object dbedt_CampoLivre: TDBEdit
            Left = 8
            Top = 18
            Width = 315
            Height = 21
            Color = clWhite
            DataField = 'CAMPOLIVRE'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
          end
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Hist'#243'rico'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object DBMemo1: TDBMemo
          Left = 0
          Top = 0
          Width = 532
          Height = 313
          Align = alClient
          DataField = 'HISTORICOLONGO'
          DataSource = dmMovimentos.dsItmMovHistorico
          TabOrder = 0
        end
      end
      object tsClassificacao: TTabSheet
        Caption = 'Classifica'#231#227'o'
        ImageIndex = 2
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object GroupBox3: TGroupBox
          Left = 0
          Top = 0
          Width = 532
          Height = 45
          Align = alTop
          Caption = ' Tipo de Produto '
          TabOrder = 0
          object dbedt_CODTB2FAT: TDBEdit
            Left = 8
            Top = 18
            Width = 89
            Height = 21
            Color = clWhite
            DataField = 'CODTB2FAT'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = dbedt_CODTB2FATExit
          end
          object DbedtCODTB2FAT_Descricao: TDBEdit
            Left = 103
            Top = 18
            Width = 222
            Height = 21
            Color = clWhite
            DataField = 'TB2DESC'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
          end
        end
        object GroupBox4: TGroupBox
          Left = 0
          Top = 45
          Width = 532
          Height = 45
          Align = alTop
          Caption = ' Grupo de Produto '
          TabOrder = 1
          object dbedt_CODTB3FAT: TDBEdit
            Left = 8
            Top = 18
            Width = 89
            Height = 21
            Color = clWhite
            DataField = 'CODTB3FAT'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = dbedt_CODTB3FATExit
          end
          object DbedtCODTB3FAT_Descricao: TDBEdit
            Left = 103
            Top = 18
            Width = 222
            Height = 21
            Color = clWhite
            DataField = 'TB3DESC'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
          end
        end
        object GroupBox5: TGroupBox
          Left = 0
          Top = 90
          Width = 532
          Height = 45
          Align = alTop
          Caption = ' Sub - Grupo de Produto '
          TabOrder = 2
          object dbedt_CODTB4FAT: TDBEdit
            Left = 8
            Top = 18
            Width = 89
            Height = 21
            Color = clWhite
            DataField = 'CODTB4FAT'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 0
            OnExit = dbedt_CODTB4FATExit
          end
          object DbedtCODTB4FAT_Descricao: TDBEdit
            Left = 103
            Top = 18
            Width = 222
            Height = 21
            Color = clWhite
            DataField = 'TB4DESC'
            DataSource = dmMovimentos.dsItmMov
            TabOrder = 1
          end
        end
      end
    end
  end
end
