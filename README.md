# Traps 'n Treasures - Amiga Web Emulator

Emulator Amigi uruchamiający klasyczną grę **Traps 'n Treasures (1993)** bezpośrednio w przeglądarce.

## Szybki start

### Linux / macOS
```bash
./start-server.sh
```

### Windows
```batch
start-server.bat
```

Następnie otwórz przeglądarkę i przejdź do: **http://localhost:8080**

## Alternatywne metody uruchomienia

### Python 3
```bash
python3 -m http.server 8080
```

### Python 2
```bash
python -m SimpleHTTPServer 8080
```

### Node.js (npx)
```bash
npx serve
```

### PHP
```bash
php -S localhost:8080
```

## Sterowanie

| Klawisz | Akcja |
|---------|-------|
| Strzałki | Ruch |
| Z / Ctrl | Przycisk 1 (Skok) |
| X / Alt | Przycisk 2 (Atak) |
| Enter | Start |
| Shift | Select |
| F1 | Menu emulatora |

Gamepad jest automatycznie wykrywany.

## Zmiana dyskietki

Gra składa się z 2 dyskietek. Gdy gra poprosi o dysk 2:
1. Kliknij przycisk "Dyskietka 2" na stronie
2. Lub użyj menu emulatora (F1)

## Pliki ADF

W repozytorium znajdują się oryginalne obrazy dyskietek:
- `Traps 'n Treasures (1993)(Starbyte)(En)[cr PSG](Disk 1 of 2).adf`
- `Traps 'n Treasures (1993)(Starbyte)(En)[cr PSG](Disk 2 of 2).adf`

## Wymagania

- Nowoczesna przeglądarka (Chrome, Firefox, Edge, Safari)
- Połączenie z internetem (emulator pobiera pliki ~5MB przy pierwszym uruchomieniu)
- Python, Node.js lub PHP do uruchomienia lokalnego serwera

## Technologia

Emulacja dzięki:
- **[EmulatorJS](https://emulatorjs.org)** - frontend emulatora w JavaScript
- **PUAE** - port UAE (Unix Amiga Emulator) do libretro
- **AROS** - otwarty zamiennik Kickstart ROM

## O grze

**Traps 'n Treasures** to gra platformowa wydana w 1993 roku przez Starbyte Software.
Wcielasz się w pirata Doyle'a poszukującego skarbów, przedzierając się przez poziomy pełne
pułapek i wrogów. Gra słynie z pięknej, kolorowej grafiki charakterystycznej dla Amigi.

## Hosting online

Aby hostować grę online (np. GitHub Pages):
1. Skopiuj wszystkie pliki na serwer
2. Upewnij się, że serwer zwraca prawidłowe nagłówki CORS
3. Pliki ADF muszą być dostępne pod tym samym adresem co index.html

## Licencja

- Emulator EmulatorJS: GPL-3.0
- Pliki gry: należą do oryginalnych właścicieli praw autorskich
