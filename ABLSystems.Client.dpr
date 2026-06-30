program ABLSystems.Client;

uses
  Vcl.Forms,
  uFormMain in 'View\uFormMain.pas' {frmMain},
  uLogin in 'View\uLogin.pas' {frmLogin};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.Run;
end.
