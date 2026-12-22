cat > README.md <<'EOF'

\# Debreceni Sakkbarátok Archívum



A Debreceni Sakkbarátok Klubja csapatbajnoki eredményeinek és egyéni

teljesítményeinek digitális archívuma.



\## A projekt célja



A projekt célja a klub 2008-as alapításától kezdődő csapatbajnoki

szereplések, mérkőzések, tabellák és egyéni eredmények összegyűjtése,

egységes adatbázisba rendezése és feldolgozása.



Az adatállományból később táblázatos kimutatások és internetkapcsolat

nélkül is használható weboldal készülhet.



\## Tervezett adatforrások



\- chess.hu – csapatbajnoki eredmények

\- Egyéb, a megyei bajnokságokhoz kapcsolódó források

\- A klub saját történeti dokumentumai és adatai



\## Tervezett feldolgozási kör



1\. NB-s csapatbajnokságok

2\. Hajdú-Bihar megyei bajnokságok

3\. Egyéni teljesítmények és statisztikák



A feldolgozás a 2008/2009-es idénytől indul.



\## A projekt állapota



Jelenleg az adatmodell tervezése és dokumentálása zajlik.

Az adatgyűjtés és a programozás csak az adatmodell véglegesítése után

kezdődik.



\## Dokumentáció



\- \[Adatmodell](documentation/data-model.md)

EOF


## Technológia

A projekt adatbázis-kezelője SQLite.

Az adatbázis szerkezeti leírása:
- `database/schema/schema.sql`

A tényleges SQLite-adatbázisfájl helyben, a `data/` könyvtárban található.
Az adatbázisfájlokat a Git nem követi, azok nem kerülnek fel a GitHubra.
