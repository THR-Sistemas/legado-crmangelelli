unit U_Principal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Buttons, Mask;

type
  TF_Principal = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    ButBuscar: TBitBtn;
    Panel2: TPanel;
    Label2: TLabel;
    EditTipo: TEdit;
    EditRazaoSocial: TEdit;
    Label3: TLabel;
    EditAbertura: TEdit;
    Label4: TLabel;
    EditEndereco: TEdit;
    Label5: TLabel;
    EditNumero: TEdit;
    Label6: TLabel;
    EditComplemento: TEdit;
    Label7: TLabel;
    EditBairro: TEdit;
    Label8: TLabel;
    EditCidade: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    EditUF: TEdit;
    EditCEP: TEdit;
    Label11: TLabel;
    EditSituacao: TEdit;
    Label12: TLabel;
    EditCNPJ: TMaskEdit;
    Label13: TLabel;
    EditFantasia: TEdit;
    procedure FormShow(Sender: TObject);
    procedure ButBuscarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  F_Principal: TF_Principal;

implementation

  Uses CnpjDll;

{$R *.dfm}

procedure TF_Principal.ButBuscarClick(Sender: TObject);
  var
    Empresa: TEmpresa;
begin
  Empresa:= ConsultarCNPJ(EditCNPJ.Text);
  EditTipo.Text:= Empresa.Tipo;
  EditAbertura.Text:= Empresa.Abertura;
  EditRazaoSocial.Text:= Empresa.RazaoSocial;
  EditFantasia.Text:= Empresa.Fantasia;
  EditEndereco.Text:= Empresa.Endereco;
  EditNumero.Text:= Empresa.Numero;
  EditComplemento.Text:= Empresa.Complemento;
  EditCEP.Text:= Empresa.CEP;
  EditBairro.Text:= Empresa.Bairro;
  EditCidade.Text:= Empresa.Cidade;
  EditUF.Text:= Empresa.UF;
  EditSituacao.Text:= Empresa.Situacao;
end;

procedure TF_Principal.FormShow(Sender: TObject);
begin
  EditCNPJ.SetFocus;
end;

end.
