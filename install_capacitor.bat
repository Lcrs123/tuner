@echo off
cd /d "%~dp0"
node "%USERPROFILE%\AppData\Local\pi-node\current\node.exe" "%USERPROFILE%\AppData\Local\pi-node\current\npm-cli.js" install @capacitor/cli @capacitor/android