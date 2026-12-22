cat > documentation/data-model.md <<'EOF'

\# Adatmodell



\## 1. A modell célja



Az adatmodell a csapatbajnokságok és az azokhoz kapcsolódó egyéni

eredmények egységes tárolását szolgálja.



A rendszernek kezelnie kell:

\- a különböző idényeket és bajnoki osztályokat;

\- a bajnokságok csoportjait;

\- a részt vevő klubokat és azok csapatait;

\- a mérkőzéseket és azok eredményeit;

\- az egyéni, táblánkénti eredményeket;

\- a fordulónkénti és végleges tabellákat;

\- a csapatokat érintő büntetéseket;

\- az adatforrások hivatkozásait.



\## 2. Táblák



\### 2.1. competitions



Egy adott idény egy adott bajnoki osztályának egy konkrét csoportját

reprezentálja.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi azonosító |

| season | TEXT | Bajnoki idény |

| class | TEXT | Bajnoki osztály |

| name | TEXT | A csoport neve |



A season, class és name mezők együtt egyediek.



Példák:

\- 2008/2009 – Megyei – Hajdú-Bihar megye

\- 2009/2010 – NB II – Barcza csoport

\- 2010/2011 – NB I/B – Maróczy csoport



A régi és mai bajnoki osztályelnevezéseket az adott korszaknak

megfelelően tároljuk.



\### 2.2. teams



A klubokat tartalmazza. A klub állandó azonosítója független attól,

hogy egy adott idényben milyen néven szerepelt a bajnokságban.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi klubazonosító |

| club | TEXT | A klub neve |

| city | TEXT | A klub városa |



A city mező kitöltése nem kötelező.



\### 2.3. team\_entries



Azt rögzíti, hogy egy klub egy adott bajnoki csoportban milyen néven

indult.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi szereplésazonosító |

| competition\_id | INTEGER | Hivatkozás a competitions táblára |

| team\_id | INTEGER | Hivatkozás a teams táblára |

| name | TEXT | A csapat adott bajnokságban használt neve |



Egy klub ugyanabban a bajnoki csoportban több csapatot is indíthat.

Ilyenkor minden csapat külön rekordot kap, azonos team\_id mellett,

de eltérő name értékkel.



Ezért a competition\_id és team\_id mezők párosára nem alkalmazunk

egyediségi korlátozást.



\### 2.4. matches



A bajnoki csoport összes mérkőzését tartalmazza.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi mérkőzésazonosító |

| competition\_id | INTEGER | Bajnoki csoport azonosítója |

| round | INTEGER | Forduló száma |

| home\_team\_entry\_id | INTEGER | Hazai csapat szereplése |

| away\_team\_entry\_id | INTEGER | Vendégcsapat szereplése |

| home\_match\_points | REAL | Hazai csapatpont |

| away\_match\_points | REAL | Vendég csapatpont |

| home\_board\_points | REAL | Hazai táblapont |

| away\_board\_points | REAL | Vendég táblapont |



A négy eredménymező vagy mind kitöltött, vagy mind üres.

Az üres érték a még nem ismert vagy le nem játszott mérkőzést jelöli.



A csapatpontokat és a táblapontokat külön tároljuk.



\### 2.5. players



A játékosokat tartalmazza. Az azonosítás FIDE-azonosító alapján

történik.



| Mező | Típus | Jelentés |

|---|---|---|

| fide\_id | TEXT | Egyedi FIDE-azonosító, elsődleges kulcs |

| name | TEXT | A játékos neve |



A FIDE-azonosítót szövegként tároljuk.

Külön belső játékosazonosító nem szükséges.



\### 2.6. board\_results



A mérkőzések táblánkénti, egyéni eredményeit tartalmazza.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi eredményazonosító |

| match\_id | INTEGER | Hivatkozás a matches táblára |

| board\_number | INTEGER | A tábla sorszáma |

| white\_player\_id | TEXT | Világossal játszó játékos FIDE-azonosítója |

| black\_player\_id | TEXT | Sötéttel játszó játékos FIDE-azonosítója |

| result | TEXT | A parti eredménye |



A két játékos azonosítója kötelező.

Az eredmény üres lehet, ha a parti még nem zajlott le, vagy az

eredménye még nem ismert.



Engedélyezett eredményértékek:

\- 1-0

\- 0-1

\- 1/2-1/2

\- +-

\- -+

\- 0-0



\### 2.7. standings



A fordulónkénti és a végleges tabellák helyezéseit tárolja.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi tabellaazonosító |

| competition\_id | INTEGER | Bajnoki csoport azonosítója |

| round | INTEGER | Forduló száma |

| team\_entry\_id | INTEGER | A csapat bajnoki szereplésének azonosítója |

| place | INTEGER | Helyezés |



A round mező NULL értéke a végleges tabellát jelenti.

A számérték az adott forduló utáni állást jelöli.



A csapatpontok, táblapontok, lejátszott mérkőzések, győzelmek,

döntetlenek és vereségek a mérkőzésekből számíthatók ki.

Ezeket nem tároljuk külön a standings táblában.



\### 2.8. penalties



A csapatokat érintő büntetőpontokat tartalmazza.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi büntetésazonosító |

| team\_entry\_id | INTEGER | Érintett csapat szereplése |

| round | INTEGER | A büntetés fordulója |

| points | REAL | Levonandó pontok mennyisége |

| point\_type | TEXT | A pont típusa: match vagy board |

| note | TEXT | A büntetés indoklása |



A büntetés a megadott fordulótól kezdve érvényesül.

A büntetőpontok összeadódnak.



A match érték csapatpontból, a board érték táblapontból történő

levonást jelent.



\### 2.9. sources



A bajnoki csoport fő adatforrásának hivatkozását tárolja.



| Mező | Típus | Jelentés |

|---|---|---|

| id | INTEGER | Egyedi forrásazonosító |

| competition\_id | INTEGER | Kapcsolódó bajnoki csoport |

| url | TEXT | A bajnokság főoldalának internetes címe |



Egy bajnoki csoporthoz legfeljebb egy fő forráslink tartozik.



\## 3. Táblák közötti kapcsolatok



\- Egy competition rekordhoz több team\_entries rekord tartozhat.

\- Egy team rekordhoz több team\_entries rekord tartozhat.

\- Egy team\_entry több mérkőzésben is szerepelhet.

\- Egy competition több mérkőzést tartalmazhat.

\- Egy mérkőzéshez több board\_results rekord tartozhat.

\- Egy board\_results rekord két játékosra hivatkozik.

\- Egy team\_entry több tabellahelyezéssel rendelkezhet.

\- Egy team\_entry több büntetést is kaphat.

\- Egy competition rekordhoz legfeljebb egy sources rekord tartozik.



\## 4. Egyéni statisztikák



Az egyéni teljesítmények nem külön táblában szerepelnek.

A board\_results, matches, team\_entries, competitions és players

táblák összekapcsolásával számíthatók ki.



Tervezett kimutatások:

\- lejátszott partik száma;

\- győzelmek száma;

\- vereségek száma;

\- döntetlenek száma;

\- döntetlenek aránya;

\- győzelmi és vereségi arány;

\- összesített egyéni pontszám;

\- idényenkénti és bajnokságonkénti teljesítmény.



A még le nem játszott vagy eredmény nélküli partik nem számítanak

bele az egyéni statisztikákba.



\## 5. Megyei bajnokságok



A modell a megyei bajnokságok kezelésére is alkalmas.



A Megye 1 egy csoportként szerepel. A Megye 2 később külön

bajnoki osztályként és csoportként vehető fel.



A megyei bajnokságban a csapatlétszám eltérhet az NB-s bajnokságokétól.

A board\_results tábla ezt külön módosítás nélkül képes kezelni.



A vendégjátékosok külön státuszát nem tároljuk.



\## 6. Még nyitott technikai döntések



\- Az adatbázis-kezelő technológia kiválasztása.

\- A tényleges adatbázis-séma és az adatellenőrzési szabályok

&#x20; részletes kialakítása.

\- Az adatgyűjtés technikai módszereinek meghatározása.



Az adatmodell dokumentálása önmagában nem jelenti azt, hogy

a technológiai döntések már megszülettek.

EOF


## 7. Adatbázis-technológia

A projekt adatbázis-kezelője SQLite.

Az SQL-séma helye:
- `database/schema/schema.sql`

A létrehozott adatbázisfájl helye:
- `data/debreceni_sakkbaratok.db`

Az adatbázisfájl nem kerül verziókövetésbe, csak az SQL-séma.
Az adatbázis a sémafájl alapján bármikor újra létrehozható.
