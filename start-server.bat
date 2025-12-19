@echo off
REM Prosty skrypt do uruchomienia lokalnego serwera HTTP (Windows)
REM Uruchamia gre Traps 'n Treasures w przegladarce

echo ======================================
echo   TRAPS 'N TREASURES - AMIGA EMULATOR
echo ======================================
echo.
echo Uruchamiam serwer na porcie 8080...
echo.
echo Otworz przegladarke i przejdz do:
echo   http://localhost:8080
echo.
echo Aby zatrzymac serwer, nacisnij Ctrl+C
echo.

REM Sprawdz czy jest Python
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Uzywam Python...
    python -m http.server 8080
    goto :eof
)

python3 --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Uzywam Python 3...
    python3 -m http.server 8080
    goto :eof
)

REM Sprawdz npx
npx --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Uzywam npx serve...
    npx serve -p 8080
    goto :eof
)

echo BLAD: Nie znaleziono zadnego serwera HTTP!
echo Zainstaluj Python lub Node.js
pause
