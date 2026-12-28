@echo off
title Lector y overlay de Dota 2 (cierra esta ventana para detenerlo)
cd /d "%~dp0"
where py >nul 2>nul || (echo Falta Python 3. Instalalo desde python.org y vuelve a abrir este archivo. & pause & exit /b 1)
py -3 -c "import mss, cv2, numpy" 2>nul || py -3 -m pip install --user mss opencv-python numpy
if exist overlay.py start "" /b py -3 overlay.py --server __SERVER__
py -3 lector.py --server __SERVER__ --token __TOKEN__ %*
pause
