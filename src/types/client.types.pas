unit client.types;

interface


type
  RClientFilter = record
    Name: string;
    Email: string;
    Active: boolean;
    Block: boolean;
  end;

  TClient = class
  private
    FID: Integer;
    FName: string;
    FEmail: string;
    FPassword: string;
    FBirthDate: TDate;
    FCellphone: string;
    FActive: Boolean;
    FBlock: Boolean;
    FAttemptCount: Integer;
    FLastAccess: TDateTime;
    FLastUpdatePassword: TDateTime;
    FCreatedAt: TDateTime;
    FUpdatedAt: TDateTime;
  public
    property ID: Integer read FID write FID;
    property Name: string read FName write FName;
    property Email: string read FEmail write FEmail;
    property Password: string read FPassword write FPassword;
    property BirthDate: TDate read FBirthDate write FBirthDate;
    property Cellphone: string read FCellphone write FCellphone;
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
