
# 5. Funkcionális (FR) és Nem-funkcionális (NFR) Követelmények – Visszáru és Globális Minőségi Elvárások

*Munkaközi dokumentáció (WIP) – A 7b. Napon egészül ki a BPMN/DMN alapfolyamat követelményeivel (`docs/03`) és a kétirányú követhetőségi mátrixszal (RTM).*

## 1. Funkcionális követelmények (FR – Visszáru és jóváíró számla)

| ID        | Követelmény megfogalmazása                                                                                                                                                                                   | Forrás                                  |
| --------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------- |
| **FR-01** | A rendszernek képesnek kell lennie visszáru szállítólevél kiállítására.                                                                                                                                      | `docs/04` (UC-01–03)                    |
| **FR-02** | A rendszernek képesnek kell lennie visszáru érkezése esetén a tételek karanténba (zárolt készletbe) vételezésére.                                                                                            | `docs/04` (UC-01–03)                    |
| **FR-03** | A rendszernek képesnek kell lennie a karanténban az áru típusának és mennyiségének nyilvántartására.                                                                                                         | `docs/04` (UC-01–03)                    |
| **FR-04** | A rendszernek képesnek kell lennie a karanténban lévő áru vizsgálatát követően a minőségének rögzítésére, amely alapján a tételek szabad készlet vagy selejt állapotba kerülhetnek.                          | `docs/04` (UC-02, Gherkin)              |
| **FR-05** | A rendszernek képesnek kell lennie jóváíró számlát kiállítania kizárólag a felhasználó által meglévő, lezárt számlák listájából kiválasztott számlára.                                                       | `docs/04` (UC-02, UC-03)                |
| **FR-06** | A rendszernek képesnek kell lennie a jóváíró számlát, illetve a visszáru szállítólevelet úgy kiállítania, hogy az eredeti számlán szereplő tételek kumulált darabszámának mennyiségi korlátját ne lépje túl. | `docs/04` (UC-03)                       |
| **FR-07** | A rendszernek képesnek kell lennie a jóváíró számlát a normál számlához hasonlóan úgy kiállítania, hogy eleget tegyen a NAV adatszolgáltatási átadási kötelezettségnek.                                      | `docs/04` (UC-02, UC-03)                |
| **FR-08** | A rendszernek képesnek kell lennie létező jóváíró számla alapján túlfizetést könyvelni a vevő egyenlegére.                                                                                                   | `docs/04` (UC-03)                       |
| **FR-09** | A rendszernek képesnek kell lennie a vevő bankszámlájára utalási megbízás rögzítésére túlfizetés esetén, amennyiben a vevővel való megállapodás (partner törzsadat) azt megköveteli.                         | `docs/04` (UC-03)                       |
| **FR-10** | A rendszernek képesnek kell lennie a vevő túlfizetését a későbbi megrendeléseinek összegében jóváírni, kiegyenlíteni, amennyiben a vevővel való megállapodás (partner törzsadat) azt lehetővé teszi.         | `docs/04` (UC-03)                       |
| **FR-11** | A rendszernek figyelmeztetést és explicit felhasználói megerősítést kell kérnie, ha ugyanarra az eredeti számlára és azonos tételmennyiségre már létezik visszáru szállítólevél vagy jóváíró számla.         | `docs/04` (UC-03: 1a, 2a)               |
| **FR-12** | A rendszer részleges visszáru esetén a teljes számla sztornózását nem tiltja le, de figyelmeztetést és kötelező indoklást kér.                                                                               | `docs/04` (UC-03 – pontosított szabály) |

## 2. Globális nem-funkcionális követelmények (NFR – KKV Lean)

| ID | Kategória | Követelmény megfogalmazása |
| --- | --- | --- |
| **NFR-01** | Biztonság / Jogosultság | A rendszernek meg kell felelnie az RBAC elveknek (a tényleges jogosultsági mátrix konfigurációja jelenleg Out-of-Scope). |
| **NFR-02** | Adatintegritás / API | A rendszernek védekeznie kell a duplikált tranzakciók ellen idempotencia-kulcs alkalmazásával. |
| **NFR-03** | Használhatóság / Integritás | A rendszernek védekeznie kell a kliensoldali duplakattintás / ismételt űrlapbeküldés ellen (pl. gomb letiltása küldés közben). |
| **NFR-04** | Adatintegritás | A rendszernek konzisztens adatbázis-állapotban kell maradnia bármilyen hiba bekövetkezése esetén is, megfelelő tranzakciókezelés alkalmazásával. |
| **NFR-05** | Folytonosság | A rendszernek meg kell felelnie az `RPO <= 1 óra` követelménynek. |
| **NFR-06** | Folytonosság | A rendszernek meg kell felelnie az `RTO <= 4 óra` követelménynek. |
| **NFR-07** | Teljesítmény | A rendszernek képesnek kell lennie `p95 < 200 ms` válaszidő biztosítására a normál CRUD / listázó API végpontoknál. |
| **NFR-08** | Auditálhatóság | A rendszernek `append-only` (utólag nem módosítható) audit naplót kell vezetnie a biztonsági események, az alkalmazás-tranzakciók és a rendszeresemények nyomon követésére. |
