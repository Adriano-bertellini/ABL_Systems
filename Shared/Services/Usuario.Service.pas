unit Usuario.Service;

interface

uses IUsuario.Service, System.Classes, Generics.Collections,
     XData.Service.Common, Usuario.Entities, XData.Client, ConnectionModule,
     Aurelius.Mapping.Attributes,
     Aurelius.Engine.ObjectManager,
     Aurelius.Drivers.Interfaces,
     Aurelius.Criteria.Base,
     Aurelius.Criteria.Linq,
     System.SysUtils;

type

   [ServiceImplementation]
   TMyService = Class(TInterfacedObject, IMyService)
      private
         function buscarUsuario(ID: Integer): TUsuario;
         function validaLogin(Nome, Senha: String): TUsuario;
   End;

implementation

{ TMyService }

function TMyService.buscarUsuario(ID: Integer): TUsuario;
var
   Manager: TObjectManager;
begin
   Manager := TObjectManager.Create(TFireDacFirebird3Connection.CreateConnection);
   try
      Result := Manager.Find<TUsuario>(ID);

      if Result = nil then
         raise Exception.Create('Usuario não encontrado');
   finally
   end;
end;

function TMyService.validaLogin(Nome, Senha: String): TUsuario;
var
   Manager: TObjectManager;
begin
   Manager := TObjectManager.Create(TFireDacFirebird3Connection.CreateConnection);
   try
      Result := Manager.Find<TUsuario>
         .Where(TLinq.Eq('Nome', Nome))
         .Where(TLinq.Eq('Senha', Senha))
         .UniqueResult;

     if Result = nil then
         raise Exception.Create('Usuário ou senha inválidos');
   finally

   end;
end;

end.
