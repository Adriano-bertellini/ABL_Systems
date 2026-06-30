unit IUsuario.Service;

interface

uses XData.Service.Common, Usuario.Entities;

type
   [ServiceContract]
   IMyService = interface(IInvokable)
   ['{607B3352-832B-46AA-A47C-EF59AD07B844}']
      function buscarUsuario(ID: Integer): TUsuario;
      function validaLogin(Nome, Senha: String): TUsuario;
   end;

implementation

initialization
   RegisterServiceType(TypeInfo(IMyService));

end.
