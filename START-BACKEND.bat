@echo off
cd /d "%~dp0backend"
if not defined ADMIN_PASSWORD set /p ADMIN_PASSWORD=Choose admin password (8+ characters): 
mvn spring-boot:run
pause
