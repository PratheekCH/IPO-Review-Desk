@echo off
cd /d "%~dp0"
set "DESKPY=C:\Program Files\WindowsApps\OpenAI.CodexPrimaryRuntime.v26-1204-861-0_26.1204.861.0_x64__3k8sg7r9htsxt\dependencies\python\python.exe"
if not exist "%DESKPY%" set "DESKPY=python"
"%DESKPY%" -c "import pypdfium2, PIL" 2>nul
if errorlevel 1 (
 echo For new PDF uploads install Python, then run python -m pip install pypdfium2 Pillow
 echo Opening the bundled case offline.
 start "" "IPO-Review-Desk.html"
 pause
 exit /b
)
"%DESKPY%" desk_server.py
pause

