unit QueryInterface;

interface
   uses
    data.DB,
    FireDAC.Comp.Client,
    classes;

  type
    IQuery = interface
      ['{B2A64A80-7CDC-4262-925B-979BA6B74C0D}']
      procedure Open(Value: string);overload;
      procedure Open;overload;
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
      function ParamLoadFromFile(Param: string; FilePath: string): IQuery;
      function AddParamNullValuePlus(Param, Campo: string): IQuery;
      procedure ExecSQL;
      function DataSet: TDataSet;
    end;
implementation

end.

