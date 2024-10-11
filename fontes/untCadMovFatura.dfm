inherited frmCadMovFatura: TfrmCadMovFatura
  Caption = 'CRM - Cadastro de Movimento de Fatura'
  ClientHeight = 578
  ClientWidth = 968
  ExplicitWidth = 974
  ExplicitHeight = 607
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 559
    Width = 968
    ExplicitTop = 559
    ExplicitWidth = 968
  end
  inherited pnlBotoes: TPanel
    Height = 559
    ExplicitHeight = 559
    inherited PageControl1: TPageControl
      Height = 530
      ExplicitHeight = 530
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 502
        inherited Panel1: TPanel
          Height = 502
          ExplicitHeight = 502
          inherited btnAdicionar: TJvXPButton
            Top = 376
            Visible = False
            ExplicitTop = 376
          end
          inherited btnEditar: TJvXPButton
            Left = 8
            Top = 26
            ExplicitLeft = 8
            ExplicitTop = 26
          end
          inherited btnExcluir: TJvXPButton
            Left = 12
            Top = 418
            Visible = False
            ExplicitLeft = 12
            ExplicitTop = 418
          end
          inherited btnAtualizar: TJvXPButton
            Left = 8
            Top = 68
            ExplicitLeft = 8
            ExplicitTop = 68
          end
          inherited btSair: TJvXPButton
            Left = 8
            Top = 110
            ExplicitLeft = 8
            ExplicitTop = 110
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 502
        inherited Panel2: TPanel
          Height = 502
          ExplicitHeight = 502
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 530
      ExplicitTop = 530
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 852
    Height = 559
    ExplicitWidth = 852
    ExplicitHeight = 559
    object PageControl2: TPageControl
      Left = 0
      Top = 305
      Width = 852
      Height = 254
      ActivePage = TabSheet1
      Align = alBottom
      TabOrder = 0
      TabPosition = tpBottom
      object TabSheet1: TTabSheet
        Caption = 'Produtos'
        object gbitens: TGroupBox
          Left = 0
          Top = 0
          Width = 844
          Height = 228
          Align = alClient
          Caption = 'ITENS DO PEDIDO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object cxGrid1: TcxGrid
            Left = 2
            Top = 46
            Width = 840
            Height = 180
            Align = alClient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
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
              DataController.DataSource = dmMovFatura.dsItmMov
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Kind = skSum
                  Column = cxGrid1DBTableView1QUANTIDADE
                end
                item
                  Kind = skSum
                  Column = cxGrid1DBTableView1PRECOUNITARIO
                end
                item
                  Kind = skSum
                  Column = cxGrid1DBTableView1VALORTOTALITEM
                end
                item
                  Kind = skSum
                  Column = cxGrid1DBTableView1QTDEFATURAR
                end
                item
                  Kind = skSum
                  Column = cxGrid1DBTableView1QUANTIDADEORIGINAL
                end>
              DataController.Summary.SummaryGroups = <>
              DateTimeHandling.IgnoreTimeForFiltering = True
              DateTimeHandling.DateFormat = 'DD/MM/YYYY'
              DateTimeHandling.Grouping = dtgByDate
              DateTimeHandling.HourFormat = 'HH:NN:SS'
              OptionsData.Deleting = False
              OptionsData.DeletingConfirmation = False
              OptionsData.Inserting = False
              OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
              OptionsView.Footer = True
              OptionsView.FooterAutoHeight = True
              OptionsView.FooterMultiSummaries = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object cxGrid1DBTableView1SEL: TcxGridDBColumn
                DataBinding.FieldName = 'SEL'
                PropertiesClassName = 'TcxCheckBoxProperties'
                Properties.NullStyle = nssUnchecked
                Properties.ValueChecked = '1'
                Properties.ValueUnchecked = '0'
                Width = 29
              end
              object cxGrid1DBTableView1NSEQITMMOV: TcxGridDBColumn
                DataBinding.FieldName = 'NSEQITMMOV'
                Options.Editing = False
                Width = 39
              end
              object cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn
                DataBinding.FieldName = 'CODIGOPRD'
                Options.Editing = False
                Width = 81
              end
              object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
                DataBinding.FieldName = 'NOMEFANTASIA'
                Options.Editing = False
                Width = 212
              end
              object cxGrid1DBTableView1QUANTIDADE: TcxGridDBColumn
                DataBinding.FieldName = 'QUANTIDADE'
                Options.Editing = False
                Width = 75
              end
              object cxGrid1DBTableView1QTDEFATURAR: TcxGridDBColumn
                DataBinding.FieldName = 'QTDEFATURAR'
                HeaderGlyph.Data = {
                  E6010000424DE60100000000000036000000280000000C0000000C0000000100
                  180000000000B0010000000000000000000000000000000000008B8B8B595959
                  5B5B5B5B5B5B5B5B5B5B5B5B5B5B5B5858588B8B8BFFFFFFFFFFFFFFFFFF6161
                  61BDBDBDBEBEBEBEBEBEBEBEBEBEBEBEBDBDBD9E9E9E5A5A5AFFFFFFFFFFFFFF
                  FFFF6D6D6DFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9F9F9C2C2C25E5E5EFFFFFF
                  FFFFFFFFFFFF6E6E6EFAFAFAFAFAFAFAFAFA0000006CA3BF2BCDFA6BCBE66161
                  61FFFFFFFFFFFFFFFFFF6E6E6EFAFAFAFAFAFAFAFAFA6CA3BF4DEDFF43A3BE2B
                  CDFA40A0BAFFFFFFFFFFFFFFFFFF6E6E6EFAFAFAFAFAFAFAFAFA2BCDFA8BE2FC
                  4DEDFF43A3BE2BCDFA4EADC7FFFFFFFFFFFF6C6C6C6E6E6E6E6E6E68686881DF
                  FA2BCDFA8BE2FC4DEDFF43A3BE2BCDFA4EADC7FFFFFF898989949494FAFAFA68
                  6868FAFAFA80DFFA2BCDFA8BE2FC4DEDFF43A3BE2BCDFA39C0E5FFFFFF8A8A8A
                  979797686868FAFAFAFAFAFA81E1FC2BCDFA8BE2FC4DEDFF43A3BE2BCDFAFFFF
                  FFFFFFFF83838365656568686868686869696940A0BB2BCDFA8BE2FC4DEDFF43
                  A3BEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4EADC72BCDFA
                  8BE2FC2BCDFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FF39C0E52BCDFA53D6FB}
                Width = 95
              end
              object cxGrid1DBTableView1CODNAT: TcxGridDBColumn
                DataBinding.FieldName = 'CODNAT'
                Width = 66
              end
              object cxGrid1DBTableView1NATUREZA: TcxGridDBColumn
                DataBinding.FieldName = 'NATUREZA'
                Width = 218
              end
              object cxGrid1DBTableView1CODUND: TcxGridDBColumn
                DataBinding.FieldName = 'CODUND'
                Options.Editing = False
                Width = 54
              end
              object cxGrid1DBTableView1PRECOUNITARIO: TcxGridDBColumn
                DataBinding.FieldName = 'PRECOUNITARIO'
                Options.Editing = False
              end
              object cxGrid1DBTableView1VALORTOTALITEM: TcxGridDBColumn
                DataBinding.FieldName = 'VALORTOTALITEM'
                Options.Editing = False
                Width = 76
              end
              object cxGrid1DBTableView1QUANTIDADEORIGINAL: TcxGridDBColumn
                DataBinding.FieldName = 'QUANTIDADEORIGINAL'
              end
            end
            object cxGrid1Level1: TcxGridLevel
              GridView = cxGrid1DBTableView1
            end
          end
          object Panel5: TPanel
            Left = 2
            Top = 16
            Width = 840
            Height = 30
            Align = alTop
            TabOrder = 1
            object btAltColunaPed: TJvXPButton
              Tag = 1
              Left = 727
              Top = 0
              Width = 32
              Height = 26
              Hint = 'CRMi|Alterar Colunas Grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000018B49444154384FA5535D4B0251109DBF184545441F141114598982
                164184144491A2655912A6C9668AAB89AEA2988598495114F4F9DE0F1082C04E
                77067AF3A1B50387B333CC9DB333BB9700FC8BD435A74D6DE8EFCD85E81B9CC7
                8AE11738424FB01F3EC2167C80F5E01EF37BB798DDBD8165FB1AD3DE2B38F72E
                9B7C4E1AB84EDF5B1EE3036669D93A6F490376EE8413EB65755E3570865FF9C1
                34C6568B2C448EA36749341A0DD4EB7554AB557C7E7DA3582CA25028209BCD4A
                ACEB3A92C924E2F1B8D48FB8F22CAA815A5827185ACEB210F1B619B55A4DDCCB
                E5B238E6F379E47239A4522989354D43341A45241291FAC1A50C0B117FAA4E30
                B0986221B2EEDF49A252A988BB6118E298C964904EA7118BC5240E8542080683
                08040252DFEF4CB21059761A92308B1EDB290BD18CB72E8952A92473FFCECC9A
                482464668EFD7E3F7C3E1FDC6EB7D4775B4F5888A63D35499845D7BCC6227741
                9BDCBC903F6B7CAD84515701C32B86DAF2992CAA7F41479F23815E7B5CBD764C
                396B506798DC81DADE30336C9BFC3B413F34DD430ECC877B8D0000000049454E
                44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = btAltColunaPedClick
            end
            object BtnSalvColunaPed: TJvXPButton
              Tag = 1
              Left = 762
              Top = 0
              Width = 32
              Height = 26
              Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
              CustomHint = dmPrincipal.BalloonHint1
              TabOrder = 1
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
                0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
                1974455874536F6674776172650041646F626520496D616765526561647971C9
                653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
                523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
                14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
                9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
                F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
                2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
                6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
                D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
                2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
                2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
                C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
                1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
                69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
                B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
                2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
                9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
                EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
                B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
                9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
                68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
                748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
                F64310C30000000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = BtnSalvColunaPedClick
            end
          end
        end
      end
    end
    object PageControl3: TPageControl
      Left = 0
      Top = 0
      Width = 852
      Height = 305
      ActivePage = TabSheet2
      Align = alClient
      TabOrder = 1
      ExplicitWidth = 851
      object TabSheet2: TTabSheet
        Caption = 'Dados'
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 844
          Height = 53
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object GroupBox1: TGroupBox
            Left = 2
            Top = 8
            Width = 504
            Height = 41
            Caption = 'Movimento'
            TabOrder = 0
            object Label3: TLabel
              Left = 7
              Top = 18
              Width = 61
              Height = 13
              Caption = 'Identificador'
            end
            object DBText1: TDBText
              Left = 74
              Top = 18
              Width = 65
              Height = 17
              DataField = 'IDMOV'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label5: TLabel
              Left = 133
              Top = 18
              Width = 47
              Height = 13
              Caption = 'Tipo Mov.'
            end
            object DBText3: TDBText
              Left = 185
              Top = 18
              Width = 55
              Height = 17
              DataField = 'CODTMV'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label6: TLabel
              Left = 250
              Top = 18
              Width = 24
              Height = 13
              Caption = 'S'#233'rie'
            end
            object dbtxtSerie: TDBText
              Left = 280
              Top = 18
              Width = 52
              Height = 17
              DataField = 'SERIE'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label17: TLabel
              Left = 339
              Top = 18
              Width = 77
              Height = 13
              Caption = 'Num.Movimento'
            end
            object dbtxtNumMov: TDBText
              Left = 426
              Top = 18
              Width = 65
              Height = 17
              DataField = 'NUMEROMOV'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBEdtSerie: TDBEdit
              Left = 279
              Top = 14
              Width = 57
              Height = 21
              Color = clInfoBk
              DataField = 'SERIE'
              DataSource = dmMovFatura.dsMov
              TabOrder = 0
            end
            object dbEdtNumMov: TDBEdit
              Left = 418
              Top = 14
              Width = 82
              Height = 21
              Color = clInfoBk
              DataField = 'NUMEROMOV'
              DataSource = dmMovFatura.dsMov
              TabOrder = 1
              OnExit = dbEdtNumMovExit
            end
          end
          object GroupBox2: TGroupBox
            Left = 509
            Top = 8
            Width = 324
            Height = 41
            Caption = 'Inclus'#227'o'
            TabOrder = 1
            object Label7: TLabel
              Left = 19
              Top = 19
              Width = 62
              Height = 13
              Caption = 'Data Cria'#231#227'o'
            end
            object DBText5: TDBText
              Left = 86
              Top = 19
              Width = 89
              Height = 17
              DataField = 'DATACRIACAO'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label8: TLabel
              Left = 182
              Top = 19
              Width = 36
              Height = 13
              Caption = 'Usu'#225'rio'
            end
            object DBText6: TDBText
              Left = 224
              Top = 19
              Width = 83
              Height = 17
              DataField = 'CODUSUARIO'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
        end
        object Panel7: TPanel
          Left = 0
          Top = 53
          Width = 844
          Height = 224
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          object GroupBox3: TGroupBox
            Left = 3
            Top = 164
            Width = 174
            Height = 45
            Caption = 'Valor Total'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object DBText9: TDBText
              Left = 18
              Top = 20
              Width = 130
              Height = 19
              DataField = 'VALORLIQUIDO'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
          end
          object GroupBox4: TGroupBox
            Left = 2
            Top = 4
            Width = 648
            Height = 156
            TabOrder = 0
            object lblCondPag: TLabel
              Left = 326
              Top = 52
              Width = 83
              Height = 13
              Caption = 'Cond.Pagamento'
            end
            object lblForn: TLabel
              Left = 6
              Top = 52
              Width = 33
              Height = 13
              Caption = 'Cliente'
            end
            object DBText_CGCCFO: TDBText
              Left = 116
              Top = 52
              Width = 132
              Height = 17
              DataField = 'CPF'
              DataSource = dmMovFatura.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblCNPJ: TLabel
              Left = 80
              Top = 52
              Width = 30
              Height = 13
              Caption = 'CNPJ:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label11: TLabel
              Left = 6
              Top = 6
              Width = 64
              Height = 13
              Caption = 'Data Emiss'#227'o'
            end
            object Label12: TLabel
              Left = 6
              Top = 96
              Width = 47
              Height = 13
              Caption = 'Romaneio'
            end
            object Label9: TLabel
              Left = 326
              Top = 94
              Width = 81
              Height = 13
              Caption = 'Local de Estoque'
            end
            object DBEdt_CodCPG: TDBEdit
              Tag = 2
              Left = 326
              Top = 69
              Width = 81
              Height = 21
              Color = clInfoBk
              DataField = 'CODCPG'
              DataSource = dmMovFatura.dsMov
              TabOrder = 2
              OnExit = DBEdt_CodCPGExit
            end
            object DBEdtCondPag_Nome: TDBEdit
              Tag = 2
              Left = 413
              Top = 69
              Width = 217
              Height = 21
              Color = clInfoBk
              DataField = 'CONDPAG'
              DataSource = dmMovFatura.dsMov
              TabOrder = 3
              OnExit = DBEdt_CodCPGExit
            end
            object DBEdtCli_Nome: TDBEdit
              Tag = 2
              Left = 93
              Top = 69
              Width = 217
              Height = 21
              Color = clInfoBk
              DataField = 'CLIENTE'
              DataSource = dmMovFatura.dsMov
              TabOrder = 1
              OnExit = DBedt_CodCFOExit
            end
            object DBedt_CodCFO: TDBEdit
              Tag = 2
              Left = 6
              Top = 69
              Width = 81
              Height = 21
              Color = clInfoBk
              DataField = 'CODCFO'
              DataSource = dmMovFatura.dsMov
              TabOrder = 0
              OnExit = DBedt_CodCFOExit
            end
            object dbDataEmissao: TJvDBDateEdit
              Left = 6
              Top = 25
              Width = 107
              Height = 21
              DataField = 'DATAEMISSAO'
              DataSource = dmMovFatura.dsMov
              Color = clInfoBk
              ShowNullDate = False
              TabOrder = 4
            end
            object DBEdtTTB5_DESCRICAO: TDBEdit
              Tag = 1
              Left = 93
              Top = 113
              Width = 217
              Height = 21
              Color = clWhite
              DataField = 'ROMANEIO'
              DataSource = dmMovimentos.dsMov
              TabOrder = 5
            end
            object dbedt_CODTB5FAT: TDBEdit
              Tag = 1
              Left = 6
              Top = 113
              Width = 77
              Height = 21
              Color = clWhite
              DataField = 'CODTB5FAT'
              DataSource = dmMovimentos.dsMov
              TabOrder = 6
              OnExit = dbedt_CODTB5FATExit
            end
            object dbEdt_CodLoc: TDBEdit
              Left = 326
              Top = 113
              Width = 81
              Height = 21
              Color = clInfoBk
              DataField = 'CODLOC'
              DataSource = dmMovFatura.dsMov
              TabOrder = 7
              OnExit = dbEdt_CodLocExit
            end
            object DBEdt_LocalEst: TDBEdit
              Left = 413
              Top = 113
              Width = 217
              Height = 21
              Color = clInfoBk
              DataField = 'LOCALEST'
              DataSource = dmMovFatura.dsMov
              TabOrder = 8
            end
          end
          object GroupBox5: TGroupBox
            Left = 656
            Top = 2
            Width = 177
            Height = 207
            TabOrder = 1
            object lblDataEntrega: TLabel
              Left = 25
              Top = 8
              Width = 64
              Height = 13
              Caption = 'Data Entrega'
            end
            object Label13: TLabel
              Left = 25
              Top = 51
              Width = 68
              Height = 13
              Caption = 'Prazo Entrega'
            end
            object cxDBRadioGroup1: TcxDBRadioGroup
              Left = 25
              Top = 104
              Caption = 'Frete'
              DataBinding.DataField = 'FRETECIFOUFOB'
              DataBinding.DataSource = dmMovFatura.dsMov
              Properties.DefaultValue = 'T'
              Properties.ImmediatePost = True
              Properties.Items = <
                item
                  Caption = 'Terceiros'
                  Value = '0'
                end
                item
                  Caption = 'CIF'
                  Value = '1'
                end
                item
                  Caption = 'FOB'
                  Value = '2'
                end
                item
                  Caption = 'Sem Frete'
                  Value = '9'
                end>
              TabOrder = 0
              Height = 96
              Width = 118
            end
            object dbDataEntrega: TJvDBDateEdit
              Tag = 2
              Left = 25
              Top = 24
              Width = 114
              Height = 21
              DataField = 'DATAENTREGA'
              DataSource = dmMovFatura.dsMov
              Color = clWhite
              ShowNullDate = False
              TabOrder = 1
            end
            object dbPrazoEntrega: TDBEdit
              Left = 25
              Top = 69
              Width = 114
              Height = 21
              Color = clWhite
              DataField = 'PRAZOENTREGA'
              DataSource = dmMovimentos.dsMov
              TabOrder = 2
            end
          end
          object GroupBox6: TGroupBox
            Left = 183
            Top = 166
            Width = 95
            Height = 42
            Caption = 'Status'
            TabOrder = 3
            object DBText10: TDBText
              Left = 11
              Top = 19
              Width = 53
              Height = 13
              AutoSize = True
              DataField = 'STATUS'
              DataSource = dmMovimentos.dsMov
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Adicionais'
        ImageIndex = 1
        object gbadicionais: TGroupBox
          Left = 0
          Top = 222
          Width = 844
          Height = 55
          Align = alBottom
          TabOrder = 0
        end
        object GroupBox7: TGroupBox
          Left = 0
          Top = 0
          Width = 844
          Height = 113
          Align = alTop
          Caption = 'Hist'#243'rico'
          TabOrder = 1
          object DBMemo2: TDBMemo
            Left = 2
            Top = 15
            Width = 840
            Height = 96
            Align = alClient
            DataField = 'HISTORICOLONGO'
            DataSource = dmMovFatura.dsMovHistorico
            TabOrder = 0
          end
        end
        object gbHistorico: TGroupBox
          Left = 0
          Top = 113
          Width = 844
          Height = 113
          Align = alTop
          Caption = 'Observa'#231#227'o'
          TabOrder = 2
          object DBMemo1: TDBMemo
            Tag = 1
            Left = 2
            Top = 15
            Width = 840
            Height = 96
            Align = alClient
            DataField = 'OBSERVACAO'
            DataSource = dmMovFatura.dsMov
            ReadOnly = True
            TabOrder = 0
          end
        end
      end
      object TabTributos: TTabSheet
        Caption = 'Tributos e Valores'
        ImageIndex = 3
        object GroupBox9: TGroupBox
          Left = 3
          Top = 66
          Width = 824
          Height = 179
          Caption = 'Mensagens'
          TabOrder = 0
          object lblMensFrete: TLabel
            Left = 10
            Top = 25
            Width = 95
            Height = 13
            Caption = 'Mensagem de Frete'
          end
          object lblMensDesconto: TLabel
            Left = 10
            Top = 77
            Width = 114
            Height = 13
            Caption = 'Mensagem de Desconto'
          end
          object lblMensDespesa: TLabel
            Left = 10
            Top = 126
            Width = 110
            Height = 13
            Caption = 'Mensagem de Despesa'
          end
          object dblcbMensCodFrete: TcxDBLookupComboBox
            Left = 10
            Top = 43
            DataBinding.DataField = 'CODMENFRETE'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 0
            Width = 88
          end
          object dblcbMensDescFrete: TcxDBLookupComboBox
            Left = 104
            Top = 43
            DataBinding.DataField = 'CODMENFRETE'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListFieldIndex = 1
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 1
            Width = 227
          end
          object dblcbMensCodDespesa: TcxDBLookupComboBox
            Left = 10
            Top = 142
            DataBinding.DataField = 'CODMENDESPESA'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 4
            Width = 88
          end
          object dblcbMensDescDespesa: TcxDBLookupComboBox
            Left = 104
            Top = 142
            DataBinding.DataField = 'CODMENDESPESA'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListFieldIndex = 1
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 5
            Width = 227
          end
          object dblcbMensCodDesconto: TcxDBLookupComboBox
            Left = 10
            Top = 93
            DataBinding.DataField = 'CODMENDESCONTO'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 2
            Width = 88
          end
          object dblcbMensDescDesconto: TcxDBLookupComboBox
            Left = 104
            Top = 93
            DataBinding.DataField = 'CODMENDESCONTO'
            DataBinding.DataSource = dmMovFatura.dsMov
            Properties.DropDownAutoSize = True
            Properties.ImmediatePost = True
            Properties.KeyFieldNames = 'CODMEN'
            Properties.ListColumns = <
              item
                Caption = 'C'#243'digo'
                FieldName = 'CODMEN'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListFieldIndex = 1
            Properties.ListSource = dmMovimentos.dsMen
            TabOrder = 3
            Width = 227
          end
        end
        object GroupBox8: TGroupBox
          Left = 0
          Top = 0
          Width = 844
          Height = 60
          Align = alTop
          Caption = 'Valores'
          TabOrder = 1
          object lblFrete: TLabel
            Left = 9
            Top = 15
            Width = 26
            Height = 13
            Caption = 'Frete'
          end
          object lblDesconto: TLabel
            Left = 94
            Top = 15
            Width = 45
            Height = 13
            Caption = 'Desconto'
          end
          object lblDespesa: TLabel
            Left = 180
            Top = 15
            Width = 41
            Height = 13
            Caption = 'Despesa'
          end
          object lblSeguro: TLabel
            Left = 266
            Top = 15
            Width = 34
            Height = 13
            Caption = 'Seguro'
          end
          object lblCRTC: TLabel
            Left = 352
            Top = 15
            Width = 27
            Height = 13
            Caption = 'CRTC'
          end
          object dbedtFrete: TDBEdit
            Left = 9
            Top = 30
            Width = 76
            Height = 21
            DataField = 'VALORFRETE'
            DataSource = dmMovFatura.dsMov
            TabOrder = 0
            OnExit = dbedtFreteExit
          end
          object dbEdtDespesa: TDBEdit
            Left = 180
            Top = 30
            Width = 76
            Height = 21
            DataField = 'VALORDESP'
            DataSource = dmMovFatura.dsMov
            TabOrder = 2
            OnExit = dbedtFreteExit
          end
          object dbEdtSeguro: TDBEdit
            Left = 266
            Top = 30
            Width = 76
            Height = 21
            DataField = 'VALORSEGURO'
            DataSource = dmMovFatura.dsMov
            TabOrder = 3
            OnExit = dbedtFreteExit
          end
          object dbEdtCRTC: TDBEdit
            Left = 352
            Top = 30
            Width = 76
            Height = 21
            DataField = 'VALOREXTRA2'
            DataSource = dmMovFatura.dsMov
            TabOrder = 4
            OnExit = dbedtFreteExit
          end
          object dbEdtDesconto: TDBEdit
            Left = 94
            Top = 30
            Width = 76
            Height = 21
            DataField = 'VALORDESC'
            DataSource = dmMovFatura.dsMov
            TabOrder = 1
            OnExit = dbedtFreteExit
          end
        end
      end
    end
  end
end
