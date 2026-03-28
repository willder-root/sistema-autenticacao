unit client.repository;

interface

uses
  Data.db,
  system.generics.collections,
  QueryInterface,
  client.types,
  client.repository.interfaces,
  query.factory.interfaces,
  repository.base;

type
  TClientRepository = class(TRepositoryBase,IClientRepository)
  private
    function MapClient(aDataset: Tdataset): TClient;
  public
    function FindClientById(id: integer): TClient;
    function List(const filter:RClientFilter): TObjectList<TClient>;
  end;

implementation

{ TClientRepository }

function TClientRepository.FindClientById(id: integer): TClient;
var
  lQuery: IQuery;
begin
  lQuery := FQueryFactory.CreateQuery;
  try
    lQuery
      .Add()
      .Add()
      .AddParam()
      .Open;
    if lQuery.DataSet.Eof then
      exit;

    Result := MapClient(lQuery.DataSet);
  finally
    lQuery.Close;
  end;
end;

function TClientRepository.List(
  const filter: RClientFilter): TObjectList<TClient>;
var
  lQuery: IQuery;
  LClient: TClient;
  listCLient: TObjectList<TClient>;
begin
  lQuery := FQueryFactory.CreateQuery;
  try
    lQuery
      .Add()
      .Open;
    listCLient := TObjectList<TClient>.Create(true);
    while not lQuery.DataSet.Eof do
    begin
      LClient := MapClient(lQuery.DataSet);
      listCLient.Add(LClient);
      lQuery.DataSet.Next;
    end;
    Result := listCLient;
    listCLient :=  nil;
  finally
    listCLient.Free;
    lQuery.Close;
  end;
end;

function TClientRepository.MapClient(vQuery: Iquery): TClient;
var
  lClient: TClient;
begin
  lClient := nil;

  Result := lClient;
end;

end.
