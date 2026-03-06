@echo off
setlocal

:: Set required environment variables for dev mode
set NODE_ENV=development
set VSCODE_DEV=1
set VSCODE_CLI=1
set VSCODE_SKIP_PRELAUNCH=1
set ELECTRON_ENABLE_LOGGING=1
set ELECTRON_ENABLE_STACK_DUMPING=1
set ELECTRON_RUN_AS_NODE=

:: Launch Cashewnut
start "" "%~dp0.build\electron\Cashewnut.exe" "%~dp0." --disable-extension=vscode.vscode-api-tests

endlocal
