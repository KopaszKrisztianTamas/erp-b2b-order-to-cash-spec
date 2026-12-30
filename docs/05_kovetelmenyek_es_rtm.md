
# # 5. Funkcionális (FR) és Nem-funkcionális (NFR) Követelmények – O2C Alapfolyamat, Visszáru és Globális Minőségi Elvárások

*Munkaközi dokumentáció (WIP) – A 7b. Napon egészül ki a kétirányú követhetőségi mátrixszal (RTM).*

*A `processes/O2C.bpmn` az alap rendelés–teljesítés–számlázás folyamatot (`FR-01–FR-08`), a [04_use_case_gherkin.md](04_use_case_gherkin.md) pedig a különálló visszáru és jóváíró számla alfolyamatot (`FR-09–FR-21`) specifikálja.*

## 1. Funkcionális követelmények (FR – O2C alapfolyamat)

| ID        | Elnevezés             | Követelmény megfogalmazása                                                                                                                                                                                                                                                                                                                        | Forrás / Kapcsolódó műtermék                                                                            |
| --------- | --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| **FR-01** | Megrendelés rögzítése | A rendszernek képesnek kell lennie a vevői megrendelés rögzítésére (első lépésben fejléc-szinten, a hitelkeret-vizsgálathoz szükséges bemeneti adatokkal).                                                                                                                                                                                        | `../forms/order.form`, [03_technikai_specifikacio.md](03_technikai_specifikacio.md)                     |
| **FR-02** | Hitelkeret vizsgálat  | A rendszernek a megrendelés rögzítése után hitelkeret-vizsgálatot kell végeznie, és a DMN szabálytábla alapján `CONFIRMED`, `BLOCKED`, `ON_HOLD_FINANCE` vagy `ON_HOLD_CREDIT` státuszt kell adnia (a hitelkeret, lejárt tartozás, tartozásösszeg és partnertípus alapján).                                                                       | `../decisions/order_credit_check.dmn`, [03_technikai_specifikacio.md](03_technikai_specifikacio.md)     |
| **FR-03** | Pénzügyi elbírálás    | A rendszernek lehetővé kell tennie, hogy a pénzügyi felhasználó az `ON_HOLD_CREDIT` és `ON_HOLD_FINANCE` státuszú megrendeléseket elbírálja (jóváhagyja vagy elutasítsa), kötelező megjegyzés/indoklás megadásával.                                                                                                                               | `../forms/financeCreditDecision.form`, [03_technikai_specifikacio.md](03_technikai_specifikacio.md)     |
| **FR-04** | Készletfoglalás       | A rendszernek egy elfogadott megrendelés után raktári készletfoglalást kell végeznie úgy, hogy egy tétel szabad készlete = raktári mennyiség − összes lefoglalt darabszám.                                                                                                                                                                        | `../processes/O2C.bpmn` (`reserve-stock`), [03_technikai_specifikacio.md](03_technikai_specifikacio.md) |
| **FR-05** | Szállítólevél         | A rendszernek szállítólevelet kell tudnia kiállítani a jóváhagyott megrendelések alapján.                                                                                                                                                                                                                                                         | [01_uzleti_kontextus_es_folyamat.md](01_uzleti_kontextus_es_folyamat.md), `../forms/delivery.form`      |
| **FR-06** | Készlet csökkentés    | A rendszernek a raktári készletet a kiállított szállítólevelek alapján automatikusan csökkentenie kell.                                                                                                                                                                                                                                           | [01_uzleti_kontextus_es_folyamat.md](01_uzleti_kontextus_es_folyamat.md), `../processes/O2C.bpmn`       |
| **FR-07** | Szállításra átadás    | A rendszernek lehetővé kell tennie, hogy a raktári/logisztikai felhasználó rögzítse, hogy a szállítólevélhez tartozó árut átadták a futárnak vagy a saját autónak (dátum, opcióként fuvarozó neve / csomagszám), majd a rendszer átállítja a rendelés/szállítólevél státuszát `Átadva szállításra` állapotra (külső futár API-integráció nélkül). | `../forms/delivery.form`, `../processes/O2C.bpmn`                                                       |
| **FR-08** | Számla kiállítás      | A rendszernek a szállítólevél elkészülte / a csomag szállításra való átadása után (akár azonnal, a kiadással egy időben) számlát kell tudnia kiállítani, NAV Online Számla adatszolgáltatásra előkészítve / megjelölve (éles XML-küldés nélkül).                                                                                                  | `../forms/invoicing.form`, `../processes/O2C.bpmn`, jogszabályi előírás (NAV)                           |

## 2. Funkcionális követelmények (FR – Visszáru és jóváíró számla)

| ID | Követelmény megfogalmazása | Forrás / Kapcsolódó műtermék |
| --- | --- | --- |
| **FR-09** | A rendszernek képesnek kell lennie visszáru szállítólevél kiállítására. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-01–03) |
| **FR-10** | A rendszernek képesnek kell lennie visszáru érkezése esetén a tételek karanténba (zárolt készletbe) vételezésére. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-01–03) |
| **FR-11** | A rendszernek képesnek kell lennie a karanténban az áru típusának és mennyiségének nyilvántartására. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-01–03) |
| **FR-12** | A rendszernek képesnek kell lennie a karanténban lévő áru vizsgálatát követően a minőségének rögzítésére, amely alapján a tételek szabad készlet vagy selejt állapotba kerülhetnek. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-02, Gherkin) |
| **FR-13** | A rendszernek a szabad raktári készletet automatikusan növelnie kell, amikor a MEO megfelelőnek minősít egy karanténba került visszáru tételt. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-02, Gherkin) |
| **FR-14** | A rendszernek képesnek kell lennie jóváíró számlát kiállítania kizárólag a felhasználó által meglévő, lezárt számlák listájából kiválasztott számlára. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-02, UC-03) |
| **FR-15** | A rendszernek képesnek kell lennie a jóváíró számlát, illetve a visszáru szállítólevelet úgy kiállítania, hogy az eredeti számlán szereplő tételek kumulált darabszámának mennyiségi korlátját ne lépje túl. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03) |
| **FR-16** | A rendszernek képesnek kell lennie a jóváíró számlát a normál számlához hasonlóan úgy kiállítania, hogy eleget tegyen a NAV adatszolgáltatási átadási kötelezettségnek. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-02, UC-03), jogszabályi előírás (NAV) |
| **FR-17** | A rendszernek képesnek kell lennie létező jóváíró számla alapján túlfizetést könyvelni a vevő egyenlegére. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03) |
| **FR-18** | A rendszernek képesnek kell lennie a vevő bankszámlájára utalási megbízás rögzítésére túlfizetés esetén, amennyiben a vevővel való megállapodás (partner törzsadat) azt megköveteli. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03) |
| **FR-19** | A rendszernek képesnek kell lennie a vevő túlfizetését a későbbi megrendeléseinek összegében jóváírni, kiegyenlíteni, amennyiben a vevővel való megállapodás (partner törzsadat) azt lehetővé teszi. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03) |
| **FR-20** | A rendszernek figyelmeztetést és explicit felhasználói megerősítést kell kérnie, ha ugyanarra az eredeti számlára és azonos tételmennyiségre már létezik visszáru szállítólevél vagy jóváíró számla. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03: 1a, 2a) |
| **FR-21** | A rendszer részleges visszáru esetén a teljes számla sztornózását nem tiltja le, de figyelmeztetést és kötelező indoklást kér. | [04_use_case_gherkin.md](04_use_case_gherkin.md) (UC-03 – pontosított szabály) |

## 3. Globális nem-funkcionális követelmények (NFR – KKV Lean)

| ID         | Kategória                   | Követelmény megfogalmazása                                                                                                                                                  |
| ---------- | --------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **NFR-01** | Biztonság / Jogosultság     | A rendszernek meg kell felelnie az RBAC elveknek (a tényleges jogosultsági mátrix konfigurációja jelenleg Out-of-Scope).                                                    |
| **NFR-02** | Adatintegritás / API        | A rendszernek védekeznie kell a duplikált tranzakciók ellen idempotencia-kulcs alkalmazásával.                                                                              |
| **NFR-03** | Használhatóság / Integritás | A rendszernek védekeznie kell a kliensoldali duplakattintás / ismételt űrlapbeküldés ellen (pl. gomb letiltása küldés közben).                                              |
| **NFR-04** | Adatintegritás              | A rendszernek konzisztens adatbázis-állapotban kell maradnia bármilyen hiba bekövetkezése esetén is, megfelelő tranzakciókezelés alkalmazásával.                            |
| **NFR-05** | Folytonosság                | A rendszernek meg kell felelnie az `RPO <= 1 óra` követelménynek.                                                                                                           |
| **NFR-06** | Folytonosság                | A rendszernek meg kell felelnie az `RTO <= 4 óra` követelménynek.                                                                                                           |
| **NFR-07** | Teljesítmény                | A rendszernek képesnek kell lennie `p95 < 200 ms` válaszidő biztosítására a normál CRUD / listázó API végpontoknál.                                                         |
| **NFR-08** | Auditálhatóság              | A rendszernek `append-only` (utólag nem módosítható) audit naplót kell vezetnie a biztonsági események, az alkalmazás-tranzakciók és a rendszeresemények nyomon követésére. |

## 4. Kétirányú követhetőségi mátrix (RTM)

*Munkaközi állapot (WIP): jelenleg az O2C alapfolyamat (FR-01-FR-08) szerepel benne, a visszáru és az NFR sorok később kerülnek be.*

| Követelmény ID | Elnevezés | Specifikációs / Modellezési műtermék | Teszteset / Bizonyíték | Státusz | Megjegyzés / Gap |
| --- | --- | --- | --- | --- | --- |
| **FR-01** | Megrendelés rögzítése | `../forms/order.form`, [03_technikai_specifikacio.md](03_technikai_specifikacio.md) | - | Csak specifikálva | űrlap megvan, de beküldési és validációs teszt még nincs |
| **FR-02** | Hitelkeret-vizsgálat | `../decisions/order_credit_check.dmn` | [02_tesztjegyzokonyv.md](02_tesztjegyzokonyv.md) | Tesztelve (C8Run PoC) | DMN tábla T1-T4 tesztjei megvannak |
| **FR-03** | Pénzügyi elbírálás | `../forms/financeCreditDecision.form`, [03_technikai_specifikacio.md](03_technikai_specifikacio.md) | [02_tesztjegyzokonyv.md](02_tesztjegyzokonyv.md) | Tesztelve (C8Run PoC) | a kötelező indoklás ma került bele, újratesztelés még kell |
| **FR-04** | Készletfoglalás | `../processes/O2C.bpmn` (`reserve-stock`), [03_technikai_specifikacio.md](03_technikai_specifikacio.md) | [02_tesztjegyzokonyv.md](02_tesztjegyzokonyv.md) | Részben tesztelve (C8Run PoC) | reserve-stock worker nincs kész, a foglalási képlet nincs tesztelve |
| **FR-05** | Szállítólevél | `../forms/delivery.form`, [01_uzleti_kontextus_es_folyamat.md](01_uzleti_kontextus_es_folyamat.md) | - | Csak specifikálva | nincs teszt és DB mentés (gap) |
| **FR-06** | Készletcsökkentés | `../processes/O2C.bpmn` (szállításra átadás), [01_uzleti_kontextus_es_folyamat.md](01_uzleti_kontextus_es_folyamat.md) | - | Csak specifikálva | nincs külön BPMN task, egyelőre csak mellékhatás (gap) |
| **FR-07** | Szállításra átadás | `../forms/delivery.form`, `../processes/O2C.bpmn` (szállításra átadás) | - | Csak specifikálva | nincs átadási teszt, futár API nincs tervben |
| **FR-08** | Számlakiállítás | `../forms/invoicing.form`, `../processes/O2C.bpmn` (számlázás), NAV | - | Csak specifikálva | nincs számlázási teszt, éles NAV küldés Out-of-Scope |

### Gap Analysis (FR-01-FR-08)

* **C8Run PoC szinten tesztelt mag:** FR-02, FR-03 és részben FR-04 (a T1-T4 tesztesetekig)
* **Fő gap-ek:** FR-01 beküldési teszt hiányzik, a reserve-stock worker nincs kész, FR-05-FR-08 nincs tesztelve
* **Szándékos Out-of-Scope:** éles NAV XML küldés, külső futár API