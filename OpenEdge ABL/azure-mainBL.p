/*DEFINE INPUT PARAMETER conn-string      AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER share-name       AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER exe-path         AS CHARACTER NO-UNDO.
DEFINE INPUT PARAMETER file-path        AS CHARACTER NO-UNDO.
DEFINE OUTPUT PARAMETER azure-result    AS CHARACTER NO-UNDO*/

/*============================DEBUG - START========================*/
DEFINE VARIABLE conn-string AS CHARACTER NO-UNDO.
DEFINE VARIABLE share-name  AS CHARACTER NO-UNDO.
DEFINE VARIABLE exe-path    AS CHARACTER NO-UNDO.
DEFINE VARIABLE file-path   AS CHARACTER NO-UNDO.

ASSIGN
    conn-string = "DefaultEndpointsProtocol="
    share-name  = "tz-datastore"
    exe-path    = "C:\ALDER\CODE\SANDBOX\server-demo-pkg\vhpazure.exe"
    file-path   = "C:\ALDER\CODE\SANDBOX\server-demo-pkg\files\Tauzia-OTB-12-09-2025-File-01-4.csv".
/*============================DEBUG - END==========================*/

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
    '"share": "' + share-name + '",'
    '"file": "' + file-path + '"'
    CHR(125) SKIP.
OUTPUT CLOSE.

ASSIGN azure-cmd = SUBSTITUTE('cmd /c ""&1" "&2""', exe-path, param-file).

INPUT THROUGH VALUE(azure-cmd) NO-ECHO.
IMPORT UNFORMATTED azure-result.
INPUT CLOSE.

MESSAGE azure-result
    VIEW-AS ALERT-BOX INFO BUTTONS OK.
