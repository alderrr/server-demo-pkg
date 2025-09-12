DEFINE INPUT PARAMETER conn-string      AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER container        AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER exe-path         AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER file-path        AS CHARACTER NO-UNDO.
DEFINE OUTPUT PARAMETER azure-result    AS CHARACTER NO-UNDO

DEFINE VARIABLE param-file      AS CHARACTER NO-UNDO.
DEFINE VARIABLE azure-cmd       AS CHARACTER NO-UNDO.
DEFINE VARIABLE azure-result    AS CHARACTER NO-UNDO.

ASSIGN 
    exe-path = REPLACE(exe-path, "\", "\\")
    file-path = REPLACE(file-path, "\", "\\")
    param-file = "C:\\e1-vhp\\temp\\vhpazure-params.json".
    
OUTPUT TO VALUE(param-file).
PUT UNFORMATTED 
    CHR(123)
    '"conn": "' + REPLACE(conn-string,'"','\"') + '",'
    '"container": "' + container + '",'
    '"file": "' + file-path + '"'
    CHR(125) SKIP.
OUTPUT CLOSE.

ASSIGN azure-cmd = SUBSTITUTE('cmd /c ""&1" "&2""', exe-path, param-file).

INPUT THROUGH VALUE(azure-cmd) NO-ECHO.
IMPORT UNFORMATTED azure-result.
INPUT CLOSE.


