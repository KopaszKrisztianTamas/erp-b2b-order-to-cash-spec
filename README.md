# B2B Order-to-Cash (O2C) Funkcionális Specifikáció

*Munkaközi dokumentáció (WIP) – KKV ERP környezet*

## Projekt jellege és célkitűzés

Ez a repó egy **cégfüggetlen B2B Order-to-Cash (O2C) referencia-esettanulmány (MVP / függőleges szelet)** egy ~25 fős KKV nagykereskedés példáján.

**Célja nem egy teljes körű, éles ERP-rendszer teljes modul-specifikációja**, hanem annak bemutatása, hogyan épül fel egy *Docs-as-Code* szemléletű, fejlesztő- és QA-barát funkcionális dokumentáció a vevői megrendelés rögzítésétől a hitelkeret-ellenőrzésen, készletfoglaláson és számlázáson át a pénzügyi kiegyenlítésig (valamint a visszáru kivételágakig).

### Hatókörön belül (In-Scope – jelenleg elkészült)
- **End-to-end O2C alapfolyamat:** AS-IS / TO-BE elemzés, Mermaid folyamatábra és RACI felelősségi mátrix ([docs/01_uzleti_kontextus_es_folyamat.md](docs/01_uzleti_kontextus_es_folyamat.md)).
- **Végrehajtható folyamat- és döntésmodellezés:** BPMN 2.0 ábra (`processes/O2C.bpmn`), DMN 1.3 hitelkeret-döntési tábla (`decisions/order_credit_check.dmn`), FEEL kifejezések és Camunda űrlapok (`forms/*.form`).
- **Helyi futtatási és tesztbizonyítékok:** T1–T4 DMN/BPMN tesztesetek Camunda 8 Run környezetben Operate képernyőképekkel ([docs/02_tesztjegyzokonyv.md](docs/02_tesztjegyzokonyv.md), [docs/03_technikai_specifikacio.md](docs/03_technikai_specifikacio.md)).
- **Visszáru kivételkezelés (A/B/C eset):** Use Case leírások (siker- és minimum garanciákkal) és Gherkin BDD forgatókönyvek ([docs/04_use_case_gherkin.md](docs/04_use_case_gherkin.md)).
- **Követelményjegyzék (WIP):** Atomi funkcionális (`FR-01–FR-21`: O2C alapfolyamat és visszáru)  és KKV Lean nem-funkcionális (`NFR-01–NFR-08`) követelmények ([docs/05_kovetelmenyek_es_rtm.md](docs/05_kovetelmenyek_es_rtm.md)).

### Hatókörön kívül (Out-of-Scope – jelenlegi tudatos szűkítések)
A KKV Lean fókusz és a fokozatos építkezés miatt az alábbi területek **jelenleg nem** részei az esettanulmánynak:
- **Pénzügy / számvitel mélyfúrása:** Devizás ügyletek és árfolyamkülönbözet, ÁFA-kulcs-kezelés, gyűjtőszámla, főkönyvi feladás.
- **Logisztikai komplexitás:** Részszállítás / hátralékkezelés (backorder), többraktáras készletnyilvántartás, útvonaltervezés.
- **Külső rendszerintegrációk:** Éles NAV Online Számla XML küldés, automatizált banki adatkapcsolat (MT940 / PSD2), futár rendszer API-integráció.
- **Infrastruktúra és jogosultság:** Teljes RBAC jogosultsági mátrix éles konfigurációja, valamint a `reserve-stock` külső job worker implementációja (lokális C8Run környezetben a token ennél a Service Tasknál várakozik; lásd [docs/03_technikai_specifikacio.md](docs/03_technikai_specifikacio.md)).
- **Tételsoros rendelésrögzítés (űrlap Proof of Concept szinten):** A `forms/order.form` tudatosan fejléc-szinten működik (`customerName`, `orderAmount` + DMN bemenetek) a hitelkeret-logika demonstrálásához; a cikk-/mennyiség-alapú tételsorok és árképzés a későbbi adatmodell-iteráció tárgyát képezik.
- **Visszáru / jóváíró számla BPMN-modellezése:** A `processes/O2C.bpmn` az alap rendelés–teljesítés–számlázás folyamatot fedi le; a különálló visszáru alfolyamatot jelenleg szövegesen ([docs/04_use_case_gherkin.md](docs/04_use_case_gherkin.md)) specifikáljuk, futtatható Camunda 8 BPMN-modell még nem készült hozzá.

## Tartalomjegyzék
- [01_uzleti_kontextus_es_folyamat.md](docs/01_uzleti_kontextus_es_folyamat.md) – Üzleti kontextus, AS-IS/TO-BE, Mermaid folyamattérkép és RACI mátrix
- [02_tesztjegyzokonyv.md](docs/02_tesztjegyzokonyv.md) – C8Run futási és DMN hitelkeret-ellenőrzési tesztjegyzőkönyv, Operate bizonyítékok és javított hibák
- [03_technikai_specifikacio.md](docs/03_technikai_specifikacio.md) – Technikai specifikáció: BPMN sávok, DMN szabályok, FEEL elágazások és űrlapmezők
- [04_use_case_gherkin.md](docs/04_use_case_gherkin.md) – Visszáru és jóváíró számla Use Case leírások és Gherkin (BDD) forgatókönyvek
- [05_kovetelmenyek_es_rtm.md](docs/05_kovetelmenyek_es_rtm.md) – Funkcionális (`FR-01–FR-21`) és globális nem-funkcionális (`NFR-01–NFR-08`) követelményjegyzék (WIP)