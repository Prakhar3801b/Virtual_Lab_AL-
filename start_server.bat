@echo off
echo Installing Streamlit & Gemini AI...
pip install -r requirements.txt
cls

echo ==================================================
echo   STARTING AURA_LEARN PLATFORM + AURA-BOT
echo ==================================================
echo.
echo 1. Starting Landing Page Server (Port 8000)...
start /min cmd /c "python -m http.server 8000"

echo 2. Starting Streamlit Experiment App (Port 8501)...
echo    (Controls Camera & Gemini Chat)
echo.
start /min cmd /c "streamlit run experiment_app.py --server.headless true"

echo.
echo ==================================================
echo   ALL SYSTEMS GO!
echo   Please go to: http://localhost:8000
echo ==================================================
echo.
echo (Keep this window open)
pause
