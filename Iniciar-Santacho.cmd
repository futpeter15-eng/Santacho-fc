@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "PYTHONUTF8=1"
if not exist ".venv\Scripts\python.exe" (
    py -3 -m venv .venv || goto failed
)
".venv\Scripts\python.exe" -c "import discord; assert (2,6) <= discord.version_info[:2] < (3,0)" 2>nul
if errorlevel 1 (
    ".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto failed
)
".venv\Scripts\python.exe" -c "import getpass,os,runpy; os.environ['DISCORD_TOKEN']=os.environ.get('DISCORD_TOKEN') or getpass.getpass('Token del bot Santacho FC (entrada oculta): ').strip(); runpy.run_path('main.py',run_name='__main__')"
if errorlevel 1 goto failed
exit /b 0
:failed
echo Revisa el mensaje anterior. Para iniciar por primera vez se requiere Python 3 e Internet.
pause
exit /b 1
