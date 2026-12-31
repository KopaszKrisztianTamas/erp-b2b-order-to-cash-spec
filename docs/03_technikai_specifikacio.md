# 3. Technikai Specifikáció – O2C BPMN, DMN, FEEL és Űrlapok



## 1. Folyamatarchitektúra és BPMN sávok (`processes/O2C.bpmn`)
A folyamatmodell egyetlen végrehajtható BPMN 2.0 folyamatban (`Collaboration_06y5w3o` / `Process_1w7oodv`) fogja össze a KKV B2B megrendeléstől számlázásig tartó folyamatát négy szervezeti sávban (Lane):

| Sáv (Lane) | Lane ID | Folyamatlépések (Node) | Technikai típus / Hivatkozás |
| --- | --- | --- | --- |
| **Értékesítés** | `Lane_01cp1w7` | Rendelés beérkezett → Rendelési adatok rögzítése | `StartEvent_1` + User Task (`formId="order"`) |
| **Pénzügy** | `Lane_0jlcf23` | Hitelkeret vizsgálat → Gateway → Pénzügyi felülvizsgálat → Gateway → Rendelés blokkolva | Business Rule Task (`decisionId="order_credit_check"`, `resultVariable="orderStatus"`) + `Gateway_1yrje4b` + User Task (`formId="financeCreditDecision"`) + `Gateway_149e1k7` + End Event (`Event_1qjo7lq`) |
| **Logisztika** | `Lane_1emdwb9` | Készlet foglalás → Kiszállítás | Service Task (`type="reserve-stock"`) + User Task (`formId="delivery"`) |
| **Számlázás** | `Lane_0v436dg` | Számlázás → Rendelés teljesítve | User Task (`formId="invoicing"`) + End Event (`Event_1rg2lm7`) |


## 2. Döntési logika és DMN szabályok (`decisions/order_credit_check.dmn`)
* **DRD konténer (`<definitions>`):** `id="o2c_decisions_drd"`, `name="O2C Decisions DRD"`
* **Döntési tábla (`<decision>`):** `id="order_credit_check"`, `name="Hitelkeret ellenőrzés"`, `DecisionTable_193buge`
* **Hit policy:** `UNIQUE` (a szabálysorok kölcsönösen kizáróak)
* **Bemeneti változók:** `withinCredit` (boolean), `overdueOver15Days` (boolean), `totalDebtUnder20k` (boolean), `partnerType` (string)
* **Kimeneti változó:** `orderStatus` (string)

| Sor | `withinCredit` | `overdueOver15Days` | `totalDebtUnder20k` | `partnerType` | Kimenet (`orderStatus`) |
| :---: | :---: | :---: | :---: | :---: | --- |
| 1 | `true` | `true` | `true` | `"standard"` | `"CONFIRMED"` |
| 2 | `true` | `true` | `true` | `"VIP"` | `"CONFIRMED"` |
| 3 | `true` | `true` | `false` | `"standard"` | `"BLOCKED"` |
| 4 | `true` | `true` | `false` | `"VIP"` | `"ON_HOLD_FINANCE"` |
| 5 | `true` | `false` | – | – | `"CONFIRMED"` |
| 6 | `false` | – | – | – | `"ON_HOLD_CREDIT"` |


## 3. FEEL elágazási feltételek (`Gateway` összefoglaló)
| Gateway | Kimenő ág (`Sequence Flow ID`) | Elágazás neve | FEEL kifejezés | Cél lépés |
| --- | --- | --- | --- | --- |
| `Gateway_1yrje4b` | `Flow_1keu43m` | Megerősítve | `=orderStatus="CONFIRMED"` | `Készlet foglalás` |
| `Gateway_1yrje4b` | `Flow_0t4zq6m` | Blokkolva | `=orderStatus="BLOCKED"` | `Rendelés blokkolva` |
| `Gateway_1yrje4b` | `Flow_0rwim30` | Pénzügyi adategyeztetés | `=orderStatus="ON_HOLD_FINANCE"` | `Pénzügyi felülvizsgálat` |
| `Gateway_1yrje4b` | `Flow_1siv5lz` | Hitelkeret túllépve | `=orderStatus="ON_HOLD_CREDIT"` | `Pénzügyi felülvizsgálat` |
| `Gateway_149e1k7` | `Flow_016a8ht` | Felülvizsgálat jóváhagyva | `=financeDecision="true"` | `Készlet foglalás` |
| `Gateway_149e1k7` | `Flow_0kw9fnw` | Felülvizsgálat elutasítva | `=financeDecision="false"` | `Rendelés blokkolva` |


## 4. Felhasználói űrlapok és meződefiníciók (`forms/*.form`)
Minden `.form` fájl a `forms/` mappában található (Camunda Cloud `8.10.0`, Form schema `19`).

| Űrlap (`formId`)        | Fájl                               | Mezőkulcs (`key`)   | Típus       | Felirat (`label`)             | Értékek / Validáció                                              |
| ----------------------- | ---------------------------------- | ------------------- | ----------- | ----------------------------- | ---------------------------------------------------------------- |
| `order`                 | `forms/order.form`                 | `customerName`      | `textfield` | `customer_name`               | Opcionális (Ügyfél neve)                                         |
| `order`                 | `forms/order.form`                 | `orderAmount`       | `number`    | `order_amount`                | Opcionális (Rendelés összege)                                    |
| `order`                 | `forms/order.form`                 | `withinCredit`      | `checkbox`  | `Hitelkereten belül?`         | `boolean` (DMN bemenet)                                          |
| `order`                 | `forms/order.form`                 | `overdueOver15Days` | `checkbox`  | `Tartozás > 15 napja?`        | `boolean` (DMN bemenet)                                          |
| `order`                 | `forms/order.form`                 | `totalDebtUnder20k` | `checkbox`  | `Össz. tartozás < 20 000 Ft?` | `boolean` (DMN bemenet)                                          |
| `order`                 | `forms/order.form`                 | `partnerType`       | `radio`     | `Partner típusa`              | `"standard"` / `"VIP"`, `required: true` (DMN bemenet)           |
| `financeCreditDecision` | `forms/financeCreditDecision.form` | `financeDecision`   | `radio`     | `Döntés`                      | `"true"` (jóváhagyva) / `"false"` (elutasítva), `required: true` |
| `financeCreditDecision` | `forms/financeCreditDecision.form` | `decisionText`      | `textarea`  | `Megjegyzés`                  | `required: true`                                                 |
| `delivery`              | `forms/delivery.form`              | `isDelivered`       | `checkbox`  | `Kiszállítva`                 | `boolean` (Sikeresen kiszállítva)                                |
| `invoicing`             | `forms/invoicing.form`             | `isInvoiced`        | `checkbox`  | `Kiszámlázva`                 | `boolean` (Sikeresen számlázva)                                  |


## 5. Ismert lokális futtatási korlátok
* **`reserve-stock` Service Task:** Lokális Camunda 8 Run környezetben nincs hozzá futó job worker (mock/integráció), ezért a `CONFIRMED` és a pénzügy által jóváhagyott (`financeDecision="true"`) folyamatpéldányok ezen a ponton `Active` / `Waiting` állapotban megállnak.
* **Következő lépések tesztelése:** A `forms/delivery.form` és a `forms/invoicing.form` űrlapok validálása lokálisan még nem futott végig a `reserve-stock` worker hiánya miatt.
* **Korábbi tesztpéldányok (2026-12-23):** Az Operate-ben látható 5 régebbi `Incident` állapotú példány még a DMN `decisionId` és `order.form` javítása előtti próbafuttatásokból maradt vissza.


