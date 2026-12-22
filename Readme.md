# Debreceni Sakkbarátok Archívum

A Debreceni Sakkbarátok Klubja csapatbajnoki eredményeinek és egyéni teljesítményeinek digitális archívuma.

## A projekt célja

A projekt célja a klub 2008-as alapításától kezdődő csapatbajnoki szereplések, mérkőzések, tabellák és egyéni eredmények összegyűjtése, egységes adatbázisba rendezése és feldolgozása.

Az adatállományból később táblázatos kimutatások és internetkapcsolat nélkül is használható weboldal készülhet.

## Tervezett adatforrások

- chess.hu – csapatbajnoki eredmények
- Egyéb, a megyei bajnokságokhoz kapcsolódó források
- A klub saját történeti dokumentumai és adatai
- Magyar Sakkszövetség (MSSZ) – egyesületi és játékos-nyilvántartás

## Tervezett feldolgozási kör

1. NB-s csapatbajnokságok
2. Hajdú-Bihar megyei bajnokságok
3. Egyéni teljesítmények és statisztikák

A feldolgozás a 2008/2009-es idénytől indul.

## A projekt állapota

- Az adatbázis szerkezete elkészült.
- Az SQLite-adatbázis létrejött.
- Az MSSZ 222 egyesülete bekerült az adatbázisba.
- Az MSSZ 5470 játékosa bekerült a játékosadatbázisba.
- A 2025/2026-os NB2 Barcza csoport kilenc csapatának adatai rögzítésre kerültek.
- A mérkőzések és az egyéni eredmények történeti feldolgozása folyamatban van.

## Dokumentáció

- [Adatmodell](documentation/data-model.md)
- [SQL-adatbázisséma](database/schema/schema.sql)

## Technológia

- SQLite – adatbázis-kezelés
- Git és GitHub – verziókövetés
- HTML, CSS és JavaScript – tervezett offline weboldal

Az adatbázisfájl helyben, a `data/` könyvtárban található. Az adatbázisfájlok és a nyers MSSZ-adatállományok nem kerülnek fel a GitHubra. A séma és a dokumentáció verziókövetésben marad.
