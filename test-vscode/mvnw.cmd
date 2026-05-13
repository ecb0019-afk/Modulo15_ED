@echo off
setlocal
REM Buscar mvn en PATH
where mvn >nul 2>nul
if %ERRORLEVEL%==0 (
  mvn %*
  exit /b %ERRORLEVEL%
)

set ROOT=%~dp0
set MAVEN_HOME=%ROOT%\.maven\apache-maven
if not exist "%MAVEN_HOME%\bin\mvn.cmd" (
  powershell -Command "if (-Not (Test-Path -Path '%ROOT%\.maven')) { New-Item -ItemType Directory -Path '%ROOT%\.maven' | Out-Null }; Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.4/binaries/apache-maven-3.9.4-bin.zip' -OutFile '%ROOT%\.maven\apache-maven.zip' -UseBasicParsing; Expand-Archive -Path '%ROOT%\.maven\apache-maven.zip' -DestinationPath '%ROOT%\.maven' -Force; Rename-Item -Path '%ROOT%\.maven\apache-maven-3.9.4' -NewName 'apache-maven' -Force"
)

"%MAVEN_HOME%\bin\mvn.cmd" %*
endlocal
