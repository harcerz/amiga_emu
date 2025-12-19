#!/bin/bash
# Prosty skrypt do uruchomienia lokalnego serwera HTTP
# Uruchamia gre Traps 'n Treasures w przegladarce

PORT=${1:-8080}

echo "======================================"
echo "  TRAPS 'N TREASURES - AMIGA EMULATOR"
echo "======================================"
echo ""
echo "Uruchamiam serwer na porcie $PORT..."
echo ""
echo "Otworz przegladarke i przejdz do:"
echo "  http://localhost:$PORT"
echo ""
echo "Aby zatrzymac serwer, nacisnij Ctrl+C"
echo ""

# Sprawdz dostepne opcje serwera
if command -v python3 &> /dev/null; then
    echo "Uzywam Python 3..."
    python3 -m http.server $PORT
elif command -v python &> /dev/null; then
    echo "Uzywam Python 2..."
    python -m SimpleHTTPServer $PORT
elif command -v npx &> /dev/null; then
    echo "Uzywam npx serve..."
    npx serve -p $PORT
elif command -v php &> /dev/null; then
    echo "Uzywam PHP..."
    php -S localhost:$PORT
else
    echo "BLAD: Nie znaleziono zadnego serwera HTTP!"
    echo "Zainstaluj Python, Node.js lub PHP"
    exit 1
fi
