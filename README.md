# wake-pc

Seintje om mijn pc op afstand wakker te maken (Wake-on-LAN).

## Hoe het werkt

1. Ik schrijf een waarde in `wake.txt` (bijvoorbeeld `wake-1`). `idle` betekent: niets doen.
2. De server-laptop naast mijn pc leest `wake.txt` elke 20 seconden.
3. Ziet de laptop een nieuwe waarde, dan stuurt hij een magic packet naar mijn pc.

De repo is publiek, dus de laptop heeft geen token of wachtwoord nodig. Alleen ik kan erin schrijven.

## Op de laptop

- Map: `C:\wake-pc`
- `wake-watcher.ps1` doet het werk.
- `start-watcher.vbs` start hem zonder zwart scherm.
- Snelkoppeling naar `start-watcher.vbs` staat in de Opstarten-map.
- Log: `C:\wake-pc\watch.log`

## Instellingen die nodig zijn op de pc die wakker moet worden

- BIOS: Power On by PCI-E / Wake on LAN aan.
- Netwerkkaart: Wake on Magic Packet aan.
- Snel opstarten uit.

MAC-adres van de pc: B0-82-E2-39-13-43
