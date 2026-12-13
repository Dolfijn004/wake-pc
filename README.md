# wake-pc

Zet je pc aan vanaf je telefoon, via deze laptop.

## Hoe het werkt

1. Jij stuurt Buffy een bericht: "zet mijn pc aan".
2. Buffy zet een nieuw seintje in `wake.txt` in deze prive-repo.
3. Deze laptop kijkt elke minuut naar dat bestand.
4. Ziet hij een nieuw seintje? Dan stuurt hij een wake-pakket naar je pc.
5. Je pc start op en AnyDesk staat klaar. Dan log je in.

De laptop moet aan blijven. Hij moet op hetzelfde netwerk zitten als je pc.

## Eenmalig instellen

### 1. Maak een token

1. Ga naar github.com/settings/tokens?type=beta
2. Klik op **Generate new token**.
3. Naam: `wake-pc`.
4. Kies **Only select repositories** en kies `wake-pc`.
5. Bij **Permissions** -> **Repository permissions** -> **Contents**: zet op **Read-only**.
6. Klik op **Generate token** en kopieer de code.

### 2. Zet de bestanden op de laptop

1. Maak een map, bijvoorbeeld `C:\wake-pc`.
2. Zet hierin: `wake.ps1`, `watch.ps1`, `config.json`, `start-watcher.cmd`.
3. Open `config.json` met Kladblok.
4. Zet je token tussen de aanhalingstekens bij `token`.
5. Controleer of het MAC-adres bij `mac` klopt.

### 3. Test het pakket

1. Zet je pc uit of in slaapstand.
2. Open PowerShell in de map.
3. Start: `powershell -ExecutionPolicy Bypass -File .\wake.ps1`
4. Je pc moet aangaan.

### 4. Start de watcher automatisch

1. Druk op `Win + R` en typ `shell:startup`.
2. Maak een snelkoppeling naar `start-watcher.cmd` in die map.
3. De watcher start nu bij elke keer inloggen op deze laptop.

## Controle

- `watch.log` in dezelfde map toont wat de watcher doet.
- Stuur Buffy een bericht om een seintje te zetten.

## Let op

- De pc moet met een kabel aan het netwerk hangen. Wifi werkt niet betrouwbaar.
- Zet in de BIOS de optie voor wake aan (Power On by PCI-E of Wake on LAN).
- Zet in Windows "Snel opstarten" uit. Dat staat al uit op deze pc.
