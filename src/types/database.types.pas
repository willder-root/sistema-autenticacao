unit database.types;

interface

type
  TDatabaseConfig = class
  private
    FUsuario: string;
    FPorta: Integer;
    FHost: string;
    FNome: string;
    FSenha: string;
    FCaminhoBanco: string;
  public
    property Usuario: string read FUsuario write FUsuario;
    property Porta: Integer read FPorta write FPorta;
    property Host: string read FHost write FHost;
    property Nome: string read FNome write FNome;
    property Senha: string read FSenha write FSenha;
    property CaminhoBanco: string read FCaminhoBanco write FCaminhoBanco;
  end;

implementation

end.
