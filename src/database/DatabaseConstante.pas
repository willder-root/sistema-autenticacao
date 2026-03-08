unit DatabaseConstante;

interface

uses
  ServerConfig;

type
  TDatabaseConstantes = class
    class function bancoOraculo(): string;
    class function bancoImagem(): string;
    class function bancoPacs(): string;
    class function bancoArquivo(): string;
  end;

implementation

{ TDatabaseConstantes }

class function TDatabaseConstantes.caminho: string;
var
    CaminhoBancoDadosArquivo: string;
begin
  CaminhoBancoDadosArquivo := TServerConfig.Instance.DatabaseConfig.Host + ':' +
                              TServerConfig.Instance.DatabaseConfig.CaminhoBanco;
  Result := CaminhoBancoDadosArquivo;
end;

class function TDatabaseConstantes.bancoImagem: string;
var
    CaminhoBancoDadosimagem: string;
begin
  CaminhoBancoDadosimagem := TAcessoIni.LerStringIni('ACESSOBD','SERVIDORIMAGEM')+ ':' +
                             TAcessoIni.LerStringIni('ACESSOBD','CAMINHOIMAGEM');
  Result := CaminhoBancoDadosimagem;
end;

class function TDatabaseConstantes.bancoOraculo: string;
var
  CaminhoBancoDados: string;
begin
  CaminhoBancoDados := TAcessoIni.LerStringIni('ACESSOBD','SERVIDOR')+ ':' +
                       TAcessoIni.LerStringIni('ACESSOBD','CAMINHO');
  Result := CaminhoBancoDados;
end;

class function TDatabaseConstantes.bancoPacs: string;
var
    CaminhoBancoDadoPacs: string;
begin
  CaminhoBancoDadoPacs := TAcessoIni.LerStringIni('ACESSOBD','SERVIDORPACS')+ ':' +
                          TAcessoIni.LerStringIni('ACESSOBD','CAMINHOPACS');
  Result := CaminhoBancoDadoPacs;
end;

end.
