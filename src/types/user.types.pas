unit user.types;

interface

type
  RUSerFilter = record
   username: string;
   application_Id: Integer;
   name: string;
   external_id: string;
   orderBy: string;
  end;

  TUser = class
  private
    FID: Integer;
    FApplicationID: Integer;
    FUsername: string;
    FPassword: string;
    FName: string;
    FExternalID: string;
    FActive: Boolean;
    FBlock: Boolean;
    FAttemptCount: Integer;
    FLastAccess: TDateTime;
    FLastUpdatePassword: TDateTime;
    FCreatedAt: TDateTime;
    FUpdatedAt: TDateTime;
  public
    property ID: Integer read FID write FID;
    property ApplicationID: Integer read FApplicationID write FApplicationID;
    property Username: string read FUsername write FUsername;
    property Password: string read FPassword write FPassword;
    property Name: string read FName write FName;
    property ExternalID: string read FExternalID write FExternalID;
    property Active: Boolean read FActive write FActive;
    property Block: Boolean read FBlock write FBlock;
    property AttemptCount: Integer read FAttemptCount write FAttemptCount;
    property LastAccess: TDateTime read FLastAccess write FLastAccess;
    property LastUpdatePassword: TDateTime read FLastUpdatePassword write FLastUpdatePassword;
    property CreatedAt: TDateTime read FCreatedAt write FCreatedAt;
    property UpdatedAt: TDateTime read FUpdatedAt write FUpdatedAt;
  end;

implementation

end.

