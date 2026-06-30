unit Usuario.Entities;

interface

uses Aurelius.Mapping.Attributes;

type
   [Entity]
   [Table('TUSUARIO')]
   [Id('FId', TIdGenerator.IdentityOrSequence)]
   TUsuario = class
      private
         [Column('ID', [TColumnProp.Required, TColumnProp.NoUpdate])]
         FId: Integer;
         [Column('USUARIO', [TColumnProp.Required], 50)]
         FUsuario: String;
         [Column('SENHA', [TColumnProp.Required], 30)]
         FSenha: String;
      public
         property Id: Integer read FId write FId;
         property Usuario: String read Fusuario write Fusuario;
         property Senha: String read FSenha write FSenha;
   end;

implementation

end.
