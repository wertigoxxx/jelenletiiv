# Manual Attach Mod for Farming Simulator 25

## Leírás / Description

Ez a mod lehetővé teszi a munkagépek manuális csatolását és lecsatolását a Farming Simulator 25-ben. A traktort megfelelő távolságra és szögben kell pozícionálni a csatoláshoz.

This mod enables manual attachment and detachment of implements in Farming Simulator 25. You need to position your tractor at the correct distance and angle to attach implements.

## Funkciók / Features

- ✅ Manuális csatolás mód (távolság ellenőrzéssel)
- ✅ Szög ellenőrzés a megfelelő igazításhoz
- ✅ Vizuális visszajelzés (üzenetek)
- ✅ Multiplayer támogatás
- ✅ Testreszabható távolság és szög paraméterek
- ✅ Kompatibilis minden szabványos csatlakozóval

---

- ✅ Manual attach mode (with distance check)
- ✅ Angle checking for proper alignment
- ✅ Visual feedback (messages)
- ✅ Multiplayer support
- ✅ Customizable distance and angle parameters
- ✅ Compatible with all standard attacher joints

## Telepítés / Installation

1. Töltsd le a mod fájlokat / Download the mod files
2. Csomagold ZIP fájlba / Package as ZIP file (optional)
3. Helyezd el a mod mappádba / Place in your mods folder:
   - Windows: `C:\Users\[YourName]\Documents\My Games\FarmingSimulator2025\mods`
   - Mac: `~/Library/Application Support/FarmingSimulator2025/mods`
   - Linux: `~/.FarmingSimulator2025/mods`

## Használat / Usage

### Alapértelmezett vezérlés / Default Controls

- **X** - Csatolás/lecsatolás kísérlet / Attempt attach/detach

### Működés / How it Works

1. Közelítsd meg a munkagépet a traktorral / Approach the implement with your tractor
2. Állj be megfelelő szögben / Align at the correct angle
3. Nyomd meg az **X** billentyűt / Press **X** key
4. A rendszer ellenőrzi a távolságot és szöget / System checks distance and alignment
5. Ha minden rendben, a csatolás megtörténik / If all is good, attachment occurs

### Paraméterek / Parameters

A `ManualAttach.lua` fájlban testreszabható / Customizable in `ManualAttach.lua`:

```lua
ManualAttach.ATTACH_DISTANCE = 3.5  -- Maximális távolság méterben / Maximum distance in meters
ManualAttach.ATTACH_ANGLE = 30      -- Maximális szög fokban / Maximum angle in degrees
```

## Üzenetek / Messages

- **"Too far away (X.Xm). Move closer!"** - Túl messze vagy / You're too far
- **"Bad alignment (XX°). Adjust position!"** - Rossz szög / Bad angle
- **"Ready to attach"** - Csatolásra kész / Ready to attach

## Kompatibilitás / Compatibility

- ✅ Farming Simulator 25
- ✅ Multiplayer
- ✅ Vanilla járművek / Vanilla vehicles
- ✅ Legtöbb mod jármű / Most modded vehicles

## Fejlesztés / Development

### Fájlstruktúra / File Structure

```
ManualAttach/
├── modDesc.xml              # Mod leíró / Mod descriptor
├── ManualAttach.lua         # Fő szkript / Main script
├── ManualAttachEvent.lua    # Multiplayer események / Multiplayer events
├── icon.dds                 # Mod ikon / Mod icon (optional)
└── README.md                # Ez a fájl / This file
```

### Testreszabás / Customization

A távolság és szög beállítások módosíthatók a `ManualAttach.lua` fájl elején:

You can modify distance and angle settings at the top of `ManualAttach.lua`:

```lua
ManualAttach.ATTACH_DISTANCE = 3.5  -- Change this / Változtasd meg ezt
ManualAttach.ATTACH_ANGLE = 30      -- Change this / Változtasd meg ezt
```

## Hibaelhárítás / Troubleshooting

### A mod nem töltődik be / Mod doesn't load

1. Ellenőrizd a log fájlt / Check the log file
2. Győződj meg róla, hogy minden fájl megvan / Make sure all files are present
3. Ellenőrizd a `modDesc.xml` szintaxisát / Check `modDesc.xml` syntax

### Nem működik a csatolás / Attachment doesn't work

1. Ellenőrizd a távolságot (≤ 3.5m alapértelmezetten) / Check distance (≤ 3.5m by default)
2. Ellenőrizd a szöget (≤ 30° alapértelmezetten) / Check angle (≤ 30° by default)
3. Győződj meg róla, hogy a jármű támogatja a csatolást / Make sure vehicle supports attachments

## Licensz / License

Ez a mod szabadon használható és módosítható / This mod is free to use and modify.

## Közreműködés / Contributing

Hibajelentések és javaslatok üdvözöltek / Bug reports and suggestions are welcome!

## Változások / Changelog

### v1.0.0.0
- Első kiadás / Initial release
- Alapvető manuális csatolás funkció / Basic manual attach functionality
- Távolság és szög ellenőrzés / Distance and angle checking
- Multiplayer támogatás / Multiplayer support
- Magyar, német és angol nyelv támogatás / Hungarian, German, and English language support

---

**Készítette / Created by:** ManualAttach Mod Team  
**Verzió / Version:** 1.0.0.0  
**Dátum / Date:** 2025-10-17
