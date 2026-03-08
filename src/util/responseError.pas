unit responseError;

interface

uses
  Horse,
  system.sysutils,
  system.json;

type
  EParamErro = class(Exception);
  ENotFound = class(Exception);

  procedure RetornaMensagemErro(var res: THorseResponse; mensagem: string; statusCode: integer); overload;
  procedure RetornaMensagemErro(var res: THorseResponse; mensagem: string); overload;
implementation

procedure RetornaMensagemErro(var res: THorseResponse; mensagem: string; statusCode: integer); overload;
begin
  res
    .Status(statusCode)
    .Send<TJSONObject>(TJSONObject
                          .Create
                          .AddPair('ERROR', TJSONObject
                                            .Create
                                            .AddPair('MENSAGEM', mensagem)));
end;

procedure RetornaMensagemErro(var res: THorseResponse; mensagem: string);
begin
  RetornaMensagemErro(res,mensagem,400);
end;

end.
