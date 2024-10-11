unit udmPesquisa;

interface

uses
  System.SysUtils, System.Classes, Datasnap.Provider, Data.DB, Datasnap.DBClient,
  Data.FMTBcd, Data.SqlExpr;

type
  TdmPesquisa = class(TDataModule)
    cdsPesq: TClientDataSet;
    dsPesq: TDataSource;
    dspPesq: TDataSetProvider;
    sqlPesq: TSQLQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPesquisa: TdmPesquisa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal, udmMovimentos;

{$R *.dfm}

procedure TdmPesquisa.DataModuleCreate(Sender: TObject);
begin
  if dmMovimentos.lOficial then
    sqlPesq.SQLConnection := dmPrincipal.Oficial
  else
    sqlPesq.SQLConnection := dmPrincipal.Conn;
end;

end.
