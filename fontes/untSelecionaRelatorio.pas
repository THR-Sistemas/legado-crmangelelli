unit untSelecionaRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkiniMaginary, Data.DB, Datasnap.DBClient, SimpleDS,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmSelecionaRelatorio = class(TfrmBaseConfirmacao)
    lcbRelatorio: TcxLookupComboBox;
    Label1: TLabel;
    sdsRelatorio: TSimpleDataSet;
    dsRelatorio: TDataSource;
    sdsRelatorioIDREL: TIntegerField;
    sdsRelatorioNOME: TStringField;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmSelecionaRelatorio: TfrmSelecionaRelatorio;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes,untVisaoMovimentos;

function TfrmSelecionaRelatorio.fAcaoCancelar: boolean;
begin
   result := true;
end;

function TfrmSelecionaRelatorio.fAcaoOk: boolean;
begin
   result := true;

   if lcbRelatorio.Text = '' then
   begin
     Application.MessageBox('Selecione um Relatório.','CRM',mb_ok + MB_ICONINFORMATION);
     result := false;
   end
   else
   begin
     if frmVisaoMovimentos <> nil then
       frmVisaoMovimentos.sNomeRel := lcbRelatorio.Text;
   end;
end;

procedure TfrmSelecionaRelatorio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmSelecionaRelatorio := nil;
end;

procedure TfrmSelecionaRelatorio.FormShow(Sender: TObject);
begin
  inherited;
  sdsRelatorio.Close;
  sdsRelatorio.Open;

  if frmVisaoMovimentos <> nil  then
    lcbRelatorio.Text := 'Romaneio de Notas Fiscais';
end;

end.
