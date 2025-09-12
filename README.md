VHP Azure Uploader

This project provides a bridge between Progress OpenEdge ABL and Azure
Blob Storage using a Node.js app compiled into an executable
(vhpazure.exe).
It allows ABL programs to upload files directly to Azure Blob Storage by
passing parameters to the executable.

---

Features

- Uploads local files to Azure Blob Storage
- Accepts parameters from Progress OpenEdge
- Handles connection string, container, and file paths via JSON
  parameter file
- Returns upload result back to ABL
- Automatically creates container if it does not exist

---

Components

1. app.js

Node.js script that: - Reads a JSON parameter file
(vhpazure-params.json) - Connects to Azure Blob Storage - Uploads the
specified file - Returns success/failure message

2. vhpazure.exe

The compiled version of app.js using pkg, allowing execution without
Node.js installed.

3. Progress ABL Script

- Generates the parameter JSON file
- Calls vhpazure.exe via cmd /c
- Captures the result and shows it to the user

---

Usage

ABL Example

    /* Input values */
    ASSIGN
        conn-string = "<Azure Connection String>"
        container   = "debug"
        exe-path    = "C:\path\to\vhpazure.exe"
        file-path   = "C:\path\to\files\test.txt".

    /* Write JSON param file */
    ASSIGN param-file = "C:\e1-vhp\temp\vhpazure-params.json".

    OUTPUT TO VALUE(param-file).
    PUT UNFORMATTED
        '{'
        '"conn": "' + conn-string + '",'
        '"container": "' + container + '",'
        '"file": "' + file-path + '"'
        '}' SKIP.
    OUTPUT CLOSE.

    /* Run executable */
    ASSIGN azure-cmd = SUBSTITUTE('cmd /c ""&1" "&2""', exe-path, param-file).
    INPUT THROUGH VALUE(azure-cmd) NO-ECHO.
    IMPORT UNFORMATTED azure-result.
    INPUT CLOSE.

    /* Show result */
    MESSAGE azure-result
        VIEW-AS ALERT-BOX INFO BUTTONS OK.

---

Requirements

- Node.js (for development/compilation)
- Azure Storage Blob SDK
- pkg (to compile Node.js script into .exe)
- Progress OpenEdge 10+ (or newer)

---

Compilation

To build the executable:

    npm install
    npm install -g pkg
    pkg app.js --targets node16-win-x64 --output vhpazure.exe

---

Example Run

    vhpazure.exe vhpazure-params.json

Expected output:

    Upload success

---

License

MIT
