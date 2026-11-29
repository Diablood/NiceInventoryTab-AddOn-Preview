@echo off
dotnet build "%~dp0Source\NiceInventoryTabAddOnPreview17\NiceInventoryTabAddOnPreview17.csproj" --configuration Release --no-incremental %*
exit /b %errorlevel%
