# Adatmodell

## 1. A modell célja

Az adatmodell a csapatbajnokságok és az azokhoz kapcsolódó egyéni eredmények egységes tárolását szolgálja.

A rendszernek kezelnie kell:
- a különböző idényeket és bajnoki osztályokat;
- a bajnokságok csoportjait;
- a részt vevő klubokat és azok csapatait;
- a mérkőzéseket és azok eredményeit;
- az egyéni, táblánkénti eredményeket;
- a fordulónkénti és végleges tabellákat;
- a csapatokat érintő büntetéseket;
- az adatforrások hivatkozásait.

Az adatbázis SQLite technológiát használ.

## 2. Táblák

### 2.1. competitions

Egy adott idény egy adott bajnoki osztályának egy konkrét csoportját reprezentálja.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi azonosító |
| season | TEXT | Bajnoki idény |
| class | TEXT | Bajnoki osztály |
| name | TEXT | A csoport neve |

A season, class és name mezők együtt egyediek.

Példák:
- 2008/2009 – Megyei – Hajdú-Bihar megye
- 2009/2010 – NB II – Barcza csoport
- 2010/2011 – NB I/B – Maróczy csoport

A régi és mai bajnoki osztályelnevezéseket az adott korszaknak megfelelően tároljuk.

### 2.2. teams

A klubokat tartalmazza. A klub állandó azonosítója független attól, hogy egy adott idényben milyen néven szerepelt a bajnokságban.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | MSSZ egyesületi azonosító |
| club | TEXT | Az egyesület hivatalos MSSZ-neve |
| city | TEXT | Az egyesület települése |

A city mező kitöltése nem kötelező.

Az egyesületi azonosítók az MSSZ tagegyesületi nyilvántartásából származnak.

### 2.3. team_entries

Azt rögzíti, hogy egy klub egy adott bajnoki csoportban milyen néven indult.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi szereplésazonosító |
| competition_id | INTEGER | Hivatkozás a competitions táblára |
| team_id | INTEGER | Hivatkozás a teams táblára |
| name | TEXT | A csapat adott bajnokságban használt neve |

Egy klub ugyanabban a bajnoki csoportban több csapatot is indíthat. Ilyenkor minden csapat külön rekordot kap, azonos team_id mellett, de eltérő name értékkel.

Ezért a competition_id és team_id mezők párosára nem alkalmazunk egyediségi korlátozást.

A klub hivatalos neve és a bajnokságban használt csapatnév külön kezelendő.


### `team_entry_players` – A csapatok erősorrendjében szereplő játékosok

A tábla egy adott bajnokságban induló csapathoz rendeli az erősorrendben szereplő játékosokat, és megőrzi az erősorrendi helyezésüket.

| Mező | Típus | Leírás |
|---|---|---|
| `team_entry_id` | INTEGER | Hivatkozás a `team_entries` táblára |
| `player_fide_id` | TEXT | Hivatkozás a játékos FIDE-azonosítójára |
| `ranking_order` | INTEGER | Az erősorrendben elfoglalt hely |

**Korlátozások:**
- Egy játékos egy csapat erősorrendjében csak egyszer szerepelhet.
- Egy erősorrendi helyet egy csapaton belül csak egy játékos foglalhat el.
- A `ranking_order` értéke pozitív egész szám.
- A játékosokat a `players` tábla FIDE-azonosítója kapcsolja össze.

Az erősorrendben szereplő játékosokat akkor is rögzítjük, ha az adott idényben egyetlen mérkőzésen sem játszottak.

### 2.4. matches

A bajnoki csoport összes mérkőzését tartalmazza.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi mérkőzésazonosító |
| competition_id | INTEGER | Bajnoki csoport azonosítója |
| round | INTEGER | Forduló száma |
| home_team_entry_id | INTEGER | Hazai csapat szereplése |
| away_team_entry_id | INTEGER | Vendégcsapat szereplése |
| home_match_points | REAL | Hazai csapatpont |
| away_match_points | REAL | Vendég csapatpont |
| home_board_points | REAL | Hazai táblapont |
| away_board_points | REAL | Vendég táblapont |
| match_date | TEXT | A mérkőzés dátuma |
| start_time | TEXT | A mérkőzés kezdési időpontja |
| arbiter | TEXT | A mérkőzés versenybírója |

A négy eredménymező vagy mind kitöltött, vagy mind üres. Az üres érték a még nem ismert vagy le nem játszott mérkőzést jelöli.

A csapatpontokat és a táblapontokat külön tároljuk.

A match_date, start_time és arbiter mezők kitöltése nem kötelező. A történeti bajnokságoknál előfordulhat, hogy ezek az adatok nem állnak rendelkezésre.

A dátumot YYYY-MM-DD formátumban tároljuk, a kezdési időpontot pedig HH:MM formátumban.

### 2.5. players

A játékosokat tartalmazza. Az azonosítás FIDE-azonosító alapján történik.

| Mező | Típus | Jelentés |
|---|---|---|
| fide_id | TEXT | Egyedi FIDE-azonosító, elsődleges kulcs |
| name | TEXT | A játékos neve |
| birth_year | INTEGER | A játékos születési éve |

A FIDE-azonosítót szövegként tároljuk.

Külön belső játékosazonosító és KOMIR-azonosító nem szükséges.

A játékosok adatállománya az MSSZ versenyengedélyes nyilvántartásából is bővülhet. Az aktuális egyesületi adatokat nem tekintjük automatikusan történeti klubtagsági bizonyítéknak.

### 2.6. board_results

A mérkőzések táblánkénti, egyéni eredményeit tartalmazza.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi eredményazonosító |
| match_id | INTEGER | Hivatkozás a matches táblára |
| board_number | INTEGER | A tábla sorszáma |
| white_player_id | TEXT | Világossal játszó játékos FIDE-azonosítója |
| black_player_id | TEXT | Sötéttel játszó játékos FIDE-azonosítója |
| result | TEXT | A parti eredménye |

A két játékos azonosítója kötelező.

Az eredmény üres lehet, ha a parti még nem zajlott le, vagy az eredménye még nem ismert.

Engedélyezett eredményértékek:
- 1-0
- 0-1
- 1/2-1/2
- +-
- -+
- 0-0

Egy mérkőzésen belül ugyanaz a táblasorszám csak egyszer szerepelhet.

### 2.7. standings

A fordulónkénti és a végleges tabellák helyezéseit tárolja.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi tabellaazonosító |
| competition_id | INTEGER | Bajnoki csoport azonosítója |
| round | INTEGER | Forduló száma |
| team_entry_id | INTEGER | A csapat bajnoki szereplésének azonosítója |
| place | INTEGER | Helyezés |

A round mező NULL értéke a végleges tabellát jelenti. A számérték az adott forduló utáni állást jelöli.

Ugyanaz a csapat ugyanabban a tabellában csak egyszer szerepelhet.

A holtversenyek kezelése érdekében több csapat is kaphat azonos place értéket ugyanabban a tabellában.

A csapatpontok, táblapontok, lejátszott mérkőzések, győzelmek, döntetlenek és vereségek a mérkőzésekből számíthatók ki. Ezeket nem tároljuk külön a standings táblában.

### 2.8. penalties

A csapatokat érintő büntetőpontokat tartalmazza.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi büntetésazonosító |
| team_entry_id | INTEGER | Érintett csapat szereplése |
| round | INTEGER | A büntetés fordulója |
| points | REAL | Levonandó pontok mennyisége |
| point_type | TEXT | A pont típusa: match vagy board |
| note | TEXT | A büntetés indoklása |

A büntetés a megadott fordulótól kezdve érvényesül. A büntetőpontok összeadódnak.

A match érték csapatpontból, a board érték táblapontból történő levonást jelent.

### 2.9. sources

A bajnoki csoport fő adatforrásának hivatkozását tárolja.

| Mező | Típus | Jelentés |
|---|---|---|
| id | INTEGER | Egyedi forrásazonosító |
| competition_id | INTEGER | Kapcsolódó bajnoki csoport |
| url | TEXT | A bajnokság főoldalának internetes címe |

Egy bajnoki csoporthoz legfeljebb egy fő forráslink tartozik.

## 3. Táblák közötti kapcsolatok

- Egy competition rekordhoz több team_entries rekord tartozhat.
- Egy team rekordhoz több team_entries rekord tartozhat.
- Egy team_entry több mérkőzésben is szerepelhet.
- Egy competition több mérkőzést tartalmazhat.
- Egy mérkőzéshez több board_results rekord tartozhat.
- Egy board_results rekord két játékosra hivatkozik.
- Egy team_entry több tabellahelyezéssel rendelkezhet.
- Egy team_entry több büntetést is kaphat.
- Egy competition rekordhoz legfeljebb egy sources rekord tartozik.

## 4. Egyéni statisztikák

Az egyéni teljesítmények nem külön táblában szerepelnek.

A board_results, matches, team_entries, competitions és players táblák összekapcsolásával számíthatók ki.

Tervezett kimutatások:
- lejátszott partik száma;
- győzelmek száma;
- vereségek száma;
- döntetlenek száma;
- döntetlenek aránya;
- győzelmi és vereségi arány;
- összesített egyéni pontszám;
- idényenkénti és bajnokságonkénti teljesítmény.

A még le nem játszott vagy eredmény nélküli partik nem számítanak bele az egyéni statisztikákba.

## 5. Megyei bajnokságok

A modell a megyei bajnokságok kezelésére is alkalmas.

A Megye 1 egy csoportként szerepel. A Megye 2 később külön bajnoki osztályként és csoportként vehető fel.

A megyei bajnokságban a csapatlétszám eltérhet az NB-s bajnokságokétól. A board_results tábla ezt külön módosítás nélkül képes kezelni.

A vendégjátékosok külön státuszát nem tároljuk.

## 6. Hiányos történeti adatok kezelése

A projekt célja a klub történeti bajnoki eredményeinek összegyűjtése.

A régebbi idényekből nem feltétlenül áll rendelkezésre minden adat. Például hiányozhat a mérkőzés pontos dátuma, kezdési időpontja vagy a versenybíró neve.

A nem ismert adatokat NULL értékkel tároljuk.

Nem következtetünk hiányzó adatokra, és nem helyettesítjük őket becslésekkel.

A történeti csapatneveket és eredményeket az adott idényben használt formában őrizzük meg.

## 7. Adatbázis-technológia és fájlszerkezet

A projekt adatbázis-kezelője SQLite.

Az SQL-séma helye:
- `database/schema/schema.sql`

A létrehozott adatbázisfájl helye:
- `data/debreceni_sakkbaratok.db`

Az adatbázisfájl nem kerül verziókövetésbe, csak az SQL-séma.

Az SQL-séma az adatbázis szerkezetének létrehozására szolgál. A már rögzített adatokat külön adatmentéssel kell megőrizni.

A nyers MSSZ-forrásfájlok helye:
- `data/raw/mssz/`

Ezek a fájlok helyi forrásállományok, nem kerülnek GitHubra.

