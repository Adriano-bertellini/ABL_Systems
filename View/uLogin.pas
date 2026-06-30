unit uLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxGDIPlusClasses, Vcl.ExtCtrls,
  Vcl.StdCtrls, XData.Client, IUsuario.Service;

type
  TfrmLogin = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    edtSenha: TEdit;
    Login: TStaticText;
    Panel4: TPanel;
    edtUsuario: TEdit;
    StaticText2: TStaticText;
    Label1: TLabel;
    Button1: TButton;
    Image1: TImage;
    Panel5: TPanel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

procedure TfrmLogin.Button1Click(Sender: TObject);
const
   url = 'http://localhost:2001/tms/xdata';
var
   Client: TXDataClient;
   MyService: IMyService;
begin
   Client := TXDataClient.Create;
   Client.Uri := url;
   MyService := Client.Service<IMyService>;

   MyService.validaLogin(edtUsuario.Text, edtSenha.Text);

end;

end.
