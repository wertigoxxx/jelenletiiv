# Heti Jelentések Sor Elcsúszás Probléma

## Probléma Leírása

A heti bejegyzések táblázatában a sorok elcsúszva jelennek meg. A táblázat fejléce és az adatsorok nincsenek megfelelően igazítva egymáshoz.

## Lehetséges Okok

### 1. CSS Grid/Flexbox Beállítási Problémák
- A táblázat oszlopainak szélessége nincs megfelelően definiálva
- Inconsistent `grid-template-columns` vagy `flex` tulajdonságok
- Hiányzó vagy rossz `justify-content`, `align-items` beállítások

### 2. Responsive Design Problémák
- A mobil nézeten a táblázat nem alkalmazkodik megfelelően
- Túl sok oszlop egy keskeny kijelzőn
- Hiányzó vagy helytelen `@media` query-k

### 3. Content Overflow
- Hosszú szövegek (pl. projekt vagy feladat nevek) túllógnak
- `text-overflow`, `white-space` és `overflow` tulajdonságok hiánya
- Nem megfelelő szöveg tördelés

### 4. Padding/Margin Problémák
- Eltérő padding/margin értékek a fejlécben és az adatsorokban
- Box-sizing model problémák
- Border-collapse beállítások

## Javasolt Megoldások

### 1. CSS Grid Használata
```css
.heti-jelentesek-tabla {
  display: grid;
  grid-template-columns: 1fr 1fr 2fr 2fr auto auto;
  gap: 8px;
  align-items: center;
}

.tabla-fejlec,
.tabla-sor {
  display: contents;
}
```

### 2. Flexbox Megoldás
```css
.tabla-sor {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 8px 12px;
}

.tabla-cella {
  flex: 1;
  text-align: center;
}

.tabla-cella:first-child {
  flex: 0.8; /* Dátum oszlop */
}

.tabla-cella:nth-child(2) {
  flex: 1.2; /* Idő oszlop */
}
```

### 3. Responsive Táblázat
```css
@media (max-width: 768px) {
  .heti-jelentesek-tabla {
    grid-template-columns: 1fr;
    gap: 4px;
  }
  
  .tabla-sor {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 8px;
    padding: 12px;
    border: 1px solid #e0e0e0;
    border-radius: 8px;
    margin-bottom: 8px;
  }
}
```

### 4. Text Overflow Kezelés
```css
.tabla-cella {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  max-width: 0;
}

.projekt-neve,
.feladat-neve {
  max-width: 120px;
}
```

## Debugging Lépések

1. **Browser DevTools használata**:
   - Inspect element a problémás soron
   - Computed styles ellenőrzése
   - Box model vizsgálata

2. **CSS Grid Inspector**:
   - Chrome/Firefox grid inspector használata
   - Oszlop szélességek vizsgálata

3. **Responsive Testing**:
   - Különböző képernyő méretek tesztelése
   - Portrait/landscape orientáció ellenőrzése

## Ajánlott Implementáció

### HTML Struktúra
```html
<div class="heti-jelentesek">
  <div class="tabla-fejlec">
    <div class="fejlec-cella">DÁTUM</div>
    <div class="fejlec-cella">IDŐ</div>
    <div class="fejlec-cella">PROJEKT</div>
    <div class="fejlec-cella">FELADAT</div>
    <div class="fejlec-cella">Órák</div>
    <div class="fejlec-cella">Státusz</div>
  </div>
  
  <div class="tabla-sor">
    <div class="tabla-cella datum">2025. 07-07</div>
    <div class="tabla-cella ido">07:00:00 - 17:00:00</div>
    <div class="tabla-cella projekt">Korp Unterlagen</div>
    <div class="tabla-cella feladat">Verlegen Schweißen</div>
    <div class="tabla-cella orak">8.00h / 1.00h</div>
    <div class="tabla-cella statusz">
      <span class="zold-jel">✓</span>
      <span class="piros-jel">✗</span>
    </div>
  </div>
</div>
```

### CSS Stílusok
```css
.heti-jelentesek {
  background: white;
  border-radius: 12px;
  padding: 16px;
  margin: 16px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.tabla-fejlec {
  display: grid;
  grid-template-columns: 80px 120px 1fr 1fr 80px 60px;
  gap: 8px;
  padding: 12px 8px;
  border-bottom: 2px solid #e0e0e0;
  font-weight: 600;
  color: #666;
  font-size: 12px;
}

.tabla-sor {
  display: grid;
  grid-template-columns: 80px 120px 1fr 1fr 80px 60px;
  gap: 8px;
  padding: 12px 8px;
  align-items: center;
  border-bottom: 1px solid #f0f0f0;
}

.tabla-cella {
  display: flex;
  align-items: center;
  font-size: 14px;
}

.datum {
  font-weight: 500;
}

.ido {
  font-family: monospace;
  font-size: 12px;
}

.projekt,
.feladat {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.orak {
  text-align: center;
  font-weight: 500;
}

.statusz {
  justify-content: center;
  gap: 4px;
}

.zold-jel {
  color: #4CAF50;
  font-size: 16px;
}

.piros-jel {
  color: #F44336;
  font-size: 16px;
}
```

## Összefoglalás

A sor elcsúszás problémája legvalószínűbben a CSS layout beállításokból ered. A megoldás CSS Grid vagy Flexbox megfelelő használatával, valamint responsive design elvek alkalmazásával érhető el. Fontos a consistent oszlop szélességek beállítása és a text overflow kezelése hosszabb tartalom esetén.