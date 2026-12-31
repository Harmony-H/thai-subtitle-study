@echo off
cd /d "%~dp0"
start "泰語字幕學習本機伺服器" /min python -m http.server 8000 --bind 127.0.0.1
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:8000/index.html
