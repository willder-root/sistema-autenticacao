unit user.sql;

interface

const
  SQL_QUERY_FILEDS =
  'SELECT                            '+#13+
  '    USERS.ID,                     '+#13+
  '    USERS.APPLICATION_ID,         '+#13+
  '    USERS.USERNAME,               '+#13+
  '    USERS.NAME,                   '+#13+
  '    USERS.EXTERNAL_ID,            '+#13+
  '    USERS.ACTIVE,                 '+#13+
  '    USERS.BLOCK,                  '+#13+
  '    USERS.ATTEMPT_COUNT,          '+#13+
  '    USERS.LAST_ACCESS,            '+#13+
  '    USERS.LAST_UPDATE_PASSWORD,   '+#13+
  '    USERS.CREATEDAT,              '+#13+
  '    USERS.UPDATEDAT               '+#13+
  'FROM                              '+#13+
  '    USERS                         '+#13+
  'WHERE                             '+#13+
  '    (1 = 1)                       ';

  SQL_INSERT_USER =
  'INSERT INTO USERS           '+#13+
  '(                           '+#13+
  '    APPLICATION_ID,         '+#13+
  '    USERNAME,               '+#13+
  '    PASSWORD,               '+#13+
  '    NAME,                   '+#13+
  '    EXTERNAL_ID,            '+#13+
  '    ACTIVE,                 '+#13+
  '    BLOCK,                  '+#13+
  '    ATTEMPT_COUNT,          '+#13+
  '    LAST_ACCESS             '+#13+
  ')                           '+#13+
  'VALUES                      '+#13+
  '(                           '+#13+
  '    :APPLICATION_ID,        '+#13+
  '    :USERNAME,              '+#13+
  '    :PASSWORD,              '+#13+
  '    :NAME,                  '+#13+
  '    :EXTERNAL_ID,           '+#13+
  '    :ACTIVE,                '+#13+
  '    :BLOCK,                 '+#13+
  '    :ATTEMPT_COUNT,         '+#13+
  '    :LAST_ACCESS            '+#13+
  ')                           ';

implementation

end.
