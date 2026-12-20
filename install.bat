@echo off
REM ===========================================================================
REM Offensive-AI-Agent-Prompts - Installer (Windows)
REM Installs the offensive skills into your AI agent's skill directory.
REM
REM Usage:
REM   install.bat                Install skills for Claude Code
REM   install.bat --opencode     Install skills for opencode
REM   install.bat --all          Install for all supported agents
REM   install.bat --with-mcp     Also copy the MCP config files
REM ===========================================================================
setlocal enabledelayedexpansion

set "SCRIPT_DIR=%~dp0"
set "SKILLS_SRC=%SCRIPT_DIR%skills"
set "MCP_SRC=%SCRIPT_DIR%mcp"

set "INSTALL_CLAUDE=0"
set "INSTALL_OPENCODE=0"
set "WITH_MCP=0"

if "%~1"=="" set "INSTALL_CLAUDE=1"

:parse
if "%~1"=="" goto run
if /I "%~1"=="--opencode"  set "INSTALL_OPENCODE=1"
if /I "%~1"=="--all"       set "INSTALL_CLAUDE=1" & set "INSTALL_OPENCODE=1"
if /I "%~1"=="--with-mcp"  set "WITH_MCP=1"
if /I "%~1"=="--help" goto usage
shift
goto parse

:usage
echo Usage: install.bat [--opencode ^| --all] [--with-mcp]
echo   --opencode  install skills for opencode
echo   --all       install for all supported agents
echo   --with-mcp  also copy MCP config files
exit /b 0

:run
if "%INSTALL_CLAUDE%"=="1" call :install "%USERPROFILE%\.claude\skills" "Claude Code"
if "%INSTALL_OPENCODE%"=="1" call :install "%USERPROFILE%\.config\opencode\skills" "opencode"

if "%WITH_MCP%"=="1" (
  echo [+] Copying MCP configs to %USERPROFILE%\.offensive-mcp\
  if not exist "%USERPROFILE%\.offensive-mcp" mkdir "%USERPROFILE%\.offensive-mcp"
  xcopy /E /I /Y "%MCP_SRC%\." "%USERPROFILE%\.offensive-mcp\" >nul
)

echo [+] Done. Authorized use only - stay within your scope.
exit /b 0

:install
set "TARGET=%~1"
set "AGENT=%~2"
if not exist "%SKILLS_SRC%" (
  echo [!] No skills directory found at %SKILLS_SRC%
  exit /b 1
)
if not exist "%TARGET%" mkdir "%TARGET%"
for /D %%D in ("%SKILLS_SRC%\*") do (
  set "NAME=%%~nxD"
  if exist "%TARGET%\!NAME!" rmdir /S /Q "%TARGET%\!NAME!"
  xcopy /E /I /Y "%%D" "%TARGET%\!NAME!" >nul
  echo [+] Installed skill: !NAME! -^> %TARGET%\!NAME!
)
exit /b 0
