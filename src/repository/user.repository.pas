unit user.repository;

interface

uses
  QueryInterface,
  Query.factory.interfaces,
  user.types,
  user.sql,
  System.Generics.Collections,
  system.sysutils,
  user.repository.interfaces;

type
  TUserRepository = class(TInterfacedObject,IUserRepositroy)
  private
    FQueryFactory: IQueryFactory;
    function MapUser(Query: IQuery):TUser;
  public
    constructor create(queryFactory: IQueryFactory);
    function FindByUserId(Id: integer): TUser;
    function List(Filter: RUSerFilter): TObjectList<TUser>;
    class function New(queryFactory: IQueryFactory): IUserRepositroy;
  end;

implementation

{ TUserRepository }

constructor TUserRepository.create(queryFactory: IQueryFactory);
begin
  FQueryFactory := queryFactory;
end;

function TUserRepository.FindByUserId(Id: integer): TUser;
var
  qryPesquisa: IQuery;
begin
  Result := nil;
  qryPesquisa := FQueryFactory.createQuery;
  try
    qryPesquisa
      .Add(SQL_QUERY_FILEDS)
      .Add(' AND (USERS.ID = :P_ID)')
      .AddParam('P_ID', Id)
      .Open;
    if not qryPesquisa.DataSet.Eof then
      Result := MapUser(qryPesquisa);
  finally
    qryPesquisa.Close;
  end;
end;

function TUserRepository.List(Filter: RUSerFilter): TObjectList<TUser>;
var
  qryPesquisa: IQuery;
  user: TUser;
  ListUser: TObjectList<TUser>;
begin
  qryPesquisa := FQueryFactory.createQuery;
  try
    qryPesquisa.Add(SQL_QUERY_FILEDS);
    if not Filter.username.Trim.IsEmpty then
    begin
      qryPesquisa
        .Add(' AND (USERS.USERNAME = :P_USERNAME)')
        .AddParam('P_USERNAME',Filter.username.Trim);
    end;

    if not Filter.application_Id > 0 then
    begin
      qryPesquisa
        .Add(' AND (USERS.APPLICATION_ID = :P_APPLICATION_ID)')
        .AddParam('P_APPLICATION_ID', Filter.application_Id);
    end;

    if not Filter.name.trim.IsEmpty then
    begin
      qryPesquisa
        .Add(' AND (USERS.NAME LIKE :P_NAME)')
        .AddParam('P_NAME', '%'+Filter.name.Trim+'%');
    end;

    if not Filter.external_id.Trim.IsEmpty then
    begin
      qryPesquisa
        .Add(' AND (USERS.EXTERNAL_ID = :P_EXTERNAL_ID)')
        .AddParam('P_EXTERNAL_ID', Filter.external_id.Trim);
    end;

    qryPesquisa.Open;
    ListUser := TObjectList<TUser>.Create(True);
    while not qryPesquisa.DataSet.Eof do
    begin
      user := MapUser(qryPesquisa);
      ListUser.Add(user);
      qryPesquisa.DataSet.Next;
    end;
    Result := ListUser;
    ListUser := nil;
  finally
    ListUser.Free;
    qryPesquisa.Close;
  end;
end;

function TUserRepository.MapUser(Query: IQuery): TUser;
var
  tempUser: TUser;
begin
  tempUser := nil;
  try
    tempUser := TUser.Create;
    tempUser.ID := Query.DataSet.FieldByName('ID').AsInteger;
    tempUser.ApplicationID := Query.DataSet.FieldByName('APPLICATION_ID').AsInteger;
    tempUser.Username := Query.DataSet.FieldByName('USERNAME').AsString;
    tempUser.Name := Query.DataSet.FieldByName('NAME').AsString;
    tempUser.ExternalID := Query.DataSet.FieldByName('EXTERNAL_ID').AsString;
    tempUser.Active := SameText(Query.DataSet.FieldByName('ACTIVE').AsString, 'T');
    tempUser.Block := SameText(Query.DataSet.FieldByName('BLOCK').AsString, 'T');
    tempUser.AttemptCount := Query.DataSet.FieldByName('ATTEMPT_COUNT').AsInteger;

    if not Query.DataSet.FieldByName('LAST_ACCESS').IsNull then
      tempUser.LastAccess := Query.DataSet.FieldByName('LAST_ACCESS').AsDateTime;

    if not Query.DataSet.FieldByName('LAST_UPDATE_PASSWORD').IsNull then
      tempUser.LastUpdatePassword := Query.DataSet.FieldByName('LAST_UPDATE_PASSWORD').AsDateTime;

    if not Query.DataSet.FieldByName('CREATEDAT').IsNull then
      tempUser.CreatedAt := Query.DataSet.FieldByName('CREATEDAT').AsDateTime;

    if not Query.DataSet.FieldByName('UPDATEDAT').IsNull then
      tempUser.UpdatedAt := Query.DataSet.FieldByName('UPDATEDAT').AsDateTime;

    Result := tempUser;
    tempUser := nil;
  finally
    tempUser.Free;
  end;
end;

class function TUserRepository.New(queryFactory: IQueryFactory): IUserRepositroy;
begin
   Result := self.create(queryFactory);
end;

end.
