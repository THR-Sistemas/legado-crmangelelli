unit udmConfigAdmin;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Data.SqlExpr,
  Datasnap.DBClient, Datasnap.Provider,Dialogs;

type
  TdmConfigAdmin = class(TDataModule)
    dspPermissao: TDataSetProvider;
    cdsPermissao: TClientDataSet;
    sqlPermissao: TSQLDataSet;
    dsPermissao: TDataSource;
    cdsAcoes: TClientDataSet;
    cdsAcoesIndex: TIntegerField;
    cdsAcoesTexto: TStringField;
    cdsAcoescodigo: TStringField;
    sqlPermissaoSENHA: TStringField;
    sqlPermissaoMENUS: TMemoField;
    cdsPermissaoSENHA: TStringField;
    cdsPermissaoMENUS: TMemoField;
    procedure cdsPermissaoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConfigAdmin: TdmConfigAdmin;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmConfigAdmin.cdsPermissaoReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  ShowMessage(E.message);
end;

end.
