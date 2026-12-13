@echo off
setlocal

set "HOP_INSTALL=C:\Program Files\hop"
set "HOP_DATA=%LOCALAPPDATA%\Apache Hop"
set "HOP_JAVA_HOME=C:\Program Files\Zulu\zulu-27"
set "HOP_CONFIG_FOLDER=%HOP_DATA%\config"
set "HOP_AUDIT_FOLDER=%HOP_DATA%\audit"
set "HOP_SWT_FOLDER=%HOP_DATA%\swt"
set "HOP_OPTIONS=-Xmx2048m"
set JAVA_TOOL_OPTIONS=%JAVA_TOOL_OPTIONS% -Dswt.library.path="%HOP_SWT_FOLDER%"

if not exist "%HOP_AUDIT_FOLDER%\" mkdir "%HOP_AUDIT_FOLDER%"
if not exist "%HOP_SWT_FOLDER%\" mkdir "%HOP_SWT_FOLDER%"
if not exist "%HOP_CONFIG_FOLDER%\" (
    xcopy "%HOP_INSTALL%\config\*" "%HOP_CONFIG_FOLDER%\" /E /I /Y >nul
    if errorlevel 1 (
        echo Could not copy the Apache Hop configuration to "%HOP_CONFIG_FOLDER%".
        pause
        exit /b 1
    )
)

call "%HOP_INSTALL%\hop-gui.bat"
