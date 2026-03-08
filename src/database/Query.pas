unit Query;

interface

  uses
    QueryInterface,
    Data.DB,
    System.Classes,
    FireDAC.Stan.Intf,
    FireDAC.Stan.Option,
    FireDAC.Stan.Error,
    FireDAC.UI.Intf,
    FireDAC.Phys.Intf,
    FireDAC.Stan.Def,
    FireDAC.Stan.Pool,
    FireDAC.Stan.Async,
    FireDAC.Phys,
    FireDAC.Comp.Client,
    FireDAC.Phys.FB,
    FireDAC.Phys.FBDef,
    FireDAC.Phys.IBBase,
    FireDAC.Stan.Param,
    FireDAC.DatS,
    FireDAC.DApt.Intf,
    FireDAC.DApt,
    FireDAC.Comp.DataSet;

  type
    TQuery = class(TInterfacedObject, iQuery)
      private
        FConnection: TFDConnection;
        FQuery: TFDQuery;
      public
        constructor create(connection:TFDConnection);
        destructor destroy; override;
        procedure Open(Value: string);overload;
        procedure Open; overload;
        function Query: TFDQuery;
        procedure Clear;
        procedure Close;
        function Add(Value: string): IQuery;
        function AddParam(Param: string; Value: string): IQuery;  overload;
        function AddParam(Param: string; Value: Integer ): IQuery; overload;
        function AddParam(Param: string; Value: Currency):IQuery; overload;
        function AddParam(Param: string; Value: TDateTime): IQuery; overload;
        function AddParam(Param: string; Value: Boolean): IQuery; overload;
        function AddParam(Param: string; Value: TmemoryStream): IQuery; overload;
        function AddParamNullValuePlus(Param, Campo: string):IQuery;
        function ParamLoadFromFile(Param: string; FilePath: string): IQuery;
        procedure ExecSQL;
        function DataSet: TDataSet;
        class function StartQuery(connection:TFDConnection): IQuery;
    end;

implementation

{ TQuery }

function TQuery.Add(Value: string): IQuery;
begin
  Result := self;
  FQuery.SQL.Add(value);
end;

function TQuery.AddParam(Param: string; Value: Boolean): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).AsBoolean := Value;
end;

function TQuery.AddParam(Param: string; Value: TDateTime): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).AsDateTime := Value;
end;

function TQuery.AddParam(Param: string; Value: Integer): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).AsInteger := Value
end;

function TQuery.AddParam(Param, Value: string): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).AsString := Value;
end;

function TQuery.AddParam(Param: string; Value: TmemoryStream): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).LoadFromStream(value, ftBlob);
end;

function TQuery.AddParam(Param: string; Value: Currency): IQuery;
begin
  Result := self;
  FQuery.ParamByName(Param).AsCurrency := Value;
end;

function TQuery.AddParamNullValuePlus(Param, Campo: string):IQuery;
begin
  Result := Self;
  if (Campo = '') then
  begin
    FQuery.ParamByName(Param).Clear;
  end else
  begin
    FQuery.ParamByName(Param).AsString := Campo;
  end;
end;

procedure TQuery.Clear;
begin
  FQuery.SQL.Clear;
end;

procedure TQuery.Close;
begin
  FQuery.Close;
end;

constructor TQuery.create(connection: TFDConnection);
begin
  FConnection := connection;
  FQuery := TFDQuery.Create(nil);
  FQuery.Connection := FConnection;
end;

function TQuery.DataSet: TDataSet;
begin
  Result := FQuery;
end;

destructor TQuery.destroy;
begin
  FConnection.Free;
  FConnection := nil;
  FQuery.Free;
  FQuery := nil;
  inherited;
end;

procedure TQuery.ExecSQL;
begin
  FQuery.ExecSQL;
end;

procedure TQuery.Open(Value: string);
begin
  FQuery.Close;
  FQuery.SQL.Clear;
  FQuery.SQL.Text := value;
  FQuery.Open;
end;

procedure TQuery.Open;
begin
  FQuery.Open;
end;

function TQuery.ParamLoadFromFile(Param, FilePath: string): IQuery;
begin
  Result := self;
  FQuery.ParamByName(param).LoadFromFile(FilePath,ftBlob);
end;

function TQuery.Query: TFDQuery;
begin
  Result := FQuery;
end;

class function TQuery.StartQuery(connection: TFDConnection): IQuery;
begin
  Result := Self.create(connection);
end;

end.
