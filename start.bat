@echo off
cd /d "%~dp0"

echo Starting BSNL Tracker...

set CP=target\bill\WEB-INF\classes
for %%f in (target\bill\WEB-INF\lib\*.jar) do set CP=!CP!;%%f

setlocal EnableDelayedExpansion
set CP=target\bill\WEB-INF\classes
for %%f in (target\bill\WEB-INF\lib\*.jar) do set CP=!CP!;%%f

start "" http://localhost:8081/bsnl-tracker/
java -cp "!CP!" -Dserver.port=8081 -Dspring.profiles.active=prod com.login.IndianOilBillTrackerApplication
pause
