# B2B Order-to-Cash (O2C) Funkcionális Specifikáció

*Munkaközi dokumentáció (WIP) – KKV ERP környezet*

## Célkitűzés
A repó célja egy KKV vállalatirányítási rendszer (ERP) B2B értékesítési és számlázási folyamatának (Order-to-Cash) funkcionális specifikálása a vevői megrendelés rögzítésétől a készletfoglaláson és számlázáson át a pénzügyi kiegyenlítésig.

## Érintett területek (tervezett hatókör)
- Értékesítés (vevői megrendelés, partneri feltételek)
- Készletgazdálkodás (foglalás, szállítólevél)
- Számlázás (vevői számla, módosítás/sztornó)
- Pénzügy (követeléskövetés, kiegyenlítés)

## Tartalomjegyzék
* [01_uzleti_kontextus_es_folyamat.md](docs/01_uzleti_kontextus_es_folyamat.md) - Üzleti kontextus, AS-IS/TO-BE, Mermaid folyamattérkép és RACI mátrix
* [02_tesztjegyzokonyv.md](docs/02_tesztjegyzokonyv.md) - C8Run futási és DMN hitelkeret-ellenőrzési tesztjegyzőkönyv, Operate bizonyítékok és javított hibák
* [03_technikai_specifikacio.md](docs/03_technikai_specifikacio.md) - Technikai specifikáció: BPMN sávok, DMN szabályok, FEEL elágazások és űrlapmezők
* [04_use_case_gherkin.md](docs/04_use_case_gherkin.md) - Visszáru és jóváíró számla Use Case leírások és Gherkin (BDD) forgatókönyvek