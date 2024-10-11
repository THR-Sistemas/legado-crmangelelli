unit untTrial;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Vcl.Buttons,SQLExpr;

  Const InputBoxMsg = WM_USER + 123;

type
  TfrmTrial = class(TForm)
    btnReset: TButton;
    Panel1: TPanel;
    lbl_Remaining: TLabel;
    Label1: TLabel;
    lbl_Message: TLabel;
    ProgressBar: TProgressBar;
    Image1: TImage;
    btnSeguir: TSpeedButton;
    btnSair: TSpeedButton;
    Image2: TImage;
    Image3: TImage;
    procedure btnSairClick(Sender: TObject);
    procedure btnSeguirClick(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure InputBoxSet(var Msg: TMessage); message InputBoxMsg;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTrial: TfrmTrial;

implementation

{$R *.dfm}

uses udmPrincipal,untFuncoes,untConfigAdmin;

procedure TfrmTrial.btnResetClick(Sender: TObject);
var
 programPath: PAnsiChar;
begin
  btnSairClick(nil);
end;

procedure TfrmTrial.btnSairClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmTrial.btnSeguirClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmTrial.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmTrial := nil;
end;

procedure TfrmTrial.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  senha,senha2 :String;
begin
  if (Shift = [ssCtrl]) AND (Key = 85) then
  begin
 {  CriaQuery(qAux);
    qAux.SQL.Text := ' SELECT SENHA FROM CRMCONFIGADMIN ';
    qAux.Open;           }

   // Senha2 := qAux.Fields[0].AsString;

    Senha2 :=  '¦Äº©ª·ÀÝ¤Á';

    PostMessage(Handle, InputBoxMsg, 0, 0);
    Senha := InputBox('Área do Administrador','Senha','');
    if  (Senha <> '') and   (Cripto(Senha) = Senha2)  then
      btnReset.Visible := True;
   // FreeAndNil(qAux);
  end;
end;

procedure TfrmTrial.InputBoxSet(var Msg: TMessage);
var
  i: integer;
begin
  for i:=0 to Screen.Forms[0].ComponentCount-1 do
  begin
    if Screen.Forms[0].Components[i] is TEdit then
    begin
      With TEdit( Screen.Forms[0].Components[i] ) do
      begin
        PasswordChar := '*'; //Aqui está o caractere q irá aparecer na inputbox
        Clear;               //Limpamos a caixa de digitação da senha.
      end;
    end;
  end;
end;

end.
