program Shared;

uses
  Vcl.Forms,
  Usuario.Service in 'Services\Usuario.Service.pas',
  IUsuario.Service in 'Interface\IUsuario.Service.pas',
  Usuario.Entities in 'Entities\Usuario.Entities.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Run;
end.
