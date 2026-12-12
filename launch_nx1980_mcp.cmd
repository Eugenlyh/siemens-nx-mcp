@echo off
setlocal
set "NX_MCP_HOME=%~dp0"
if "%NX_MCP_HOME:~-1%"=="\" set "NX_MCP_HOME=%NX_MCP_HOME:~0,-1%"
if not "%~1"=="" set "UGII_BASE_DIR=%~1"
if not defined UGII_BASE_DIR set "UGII_BASE_DIR=C:\Program Files\Siemens\NX1980"
set "UGII_ROOT_DIR=%UGII_BASE_DIR%\UGII\"
set "UGII_USER_DIR=%NX_MCP_HOME%\nx_user"
set "NX_MCP_REMOTING_PORT=48161"
start "" "%UGII_BASE_DIR%\NXBIN\ugraf.exe" -nx
endlocal
