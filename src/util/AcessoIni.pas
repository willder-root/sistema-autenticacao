unit AcessoIni;

interface

  uses
    inifiles,
    classes,
    sysutils;

   type
    TAcessoIni = class
      class function LerStringIni(secao,chave: string):string;
      class function LerIntegerIni(secao,chave: string):Integer;
      class function LerBooleanIni(secao,chave: string):Boolean;
      class procedure GravarStringIni(secao,chave, valor: string);
      class procedure GravarIntegerIni(secao,chave: string; valor:Integer);
      class procedure GravarBooleanIni(secao,chave: string; valor:Boolean);
    end;
implementation

{ AcessoIni }

class procedure TAcessoIni.GravarBooleanIni(secao, chave: string;
  valor: Boolean);
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    ini.WriteBool(secao, chave, valor);
  finally
    ini.Free
  end;
end;

class procedure TAcessoIni.GravarIntegerIni(secao, chave: string;
  valor: Integer);
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    ini.WriteInteger(secao, chave, valor);
  finally
    ini.Free
  end;
end;

class procedure TAcessoIni.GravarStringIni(secao, chave, valor: string);
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    ini.WriteString(secao, chave, valor);
  finally
    ini.Free
  end;
end;

class function TAcessoIni.LerBooleanIni(secao, chave: string): Boolean;
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    Result := ini.ReadBool(secao, chave, false);
  finally
    ini.Free
  end;
end;

class function TAcessoIni.LerIntegerIni(secao, chave: string): Integer;
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    Result := ini.ReadInteger(secao, chave, 0);
  finally
    ini.Free
  end;
end;

class function TAcessoIni.LerStringIni(secao, chave: string): string;
var
  ini: TIniFile;
  CTIConfig: string;
begin
  ini := nil;
  CTIConfig := ExtractFilePath(ParamStr(0)) + 'Config.ini';
  try
    ini := TIniFile.Create(CTIConfig);
    Result := ini.ReadString(secao, chave, 'ERROR') ;
  finally
    ini.Free
  end;
end;

end.
