# 2. C8Run Futási és DMN Tesztjegyzőkönyv

**Dátum:** 2026. december 28.  
**Környezet:** Lokális Camunda 8 Run (Camunda 8.10 / Modeler 5.54.0)  
**Tesztelt műtermékek:** `processes/O2C.bpmn`, `decisions/order_credit_check.dmn` (Hit policy: UNIQUE), `forms/order.form`, `forms/financeCreditDecision.form`

## 1. Hitelkeret-ellenőrzés (DMN) tesztesetek

| Teszt ID | Forgatókönyv | Bemenetek (`withinCredit` / `overdueOver15Days` / `totalDebtUnder20k` / `partnerType`) | Decision Instance Key | Process Instance Key | Időbélyeg | Várt / Tényleges szabály & `orderStatus` | Státusz | Bizonyíték |
| --- | --- | --- | --- | --- | --- | --- | :---: | --- |
| **T1** | Normál jóváhagyás | `true` / `false` / `false` / `"standard"` | `2251799813724287-1` | `2251799813724060` | 2026-12-28 16:53:14 | 5. sor → `"CONFIRMED"` | **PASS** | [01_dmn_eval_confirmed.jpg](screenshots/01_dmn_eval_confirmed.jpg) |
| **T2** | Standard partner blokkolva | `true` / `true` / `false` / `"standard"` | `2251799813725097-1` | `2251799813725043` | 2026-12-28 17:12:31 | 3. sor → `"BLOCKED"` | **PASS** | [02_dmn_eval_blocked.jpg](screenshots/02_dmn_eval_blocked.jpg) |
| **T3** | VIP pénzügyi felülvizsgálat | `true` / `true` / `false` / `"VIP"` | `2251799813725306-1` | `2251799813725259` | 2026-12-28 17:16:58 | 4. sor → `"ON_HOLD_FINANCE"` | **PASS** | [03_dmn_eval_finance.jpg](screenshots/03_dmn_eval_finance.jpg) |
| **T4** | Hitelkeret túllépve | `false` / `false` / `false` / `"standard"` | `2251799813725433-1` | `2251799813725386` | 2026-12-28 17:19:24 | 6. sor → `"ON_HOLD_CREDIT"` | **PASS** | [04_dmn_eval_credit.jpg](screenshots/04_dmn_eval_credit.jpg) |

## 2. Feltárt és javított hibák
* **DMN `decisionId` eltérés:** A `decisions/order_credit_check.dmn` `<decision>` elemének ID-ja `Decision_1dpp6ym` volt, míg a `processes/O2C.bpmn` `decisionId="order_credit_check"` néven hívta. Javítva: a DRD `<definitions>` ID-ja `o2c_decisions_drd`, a `<decision>` ID-ja `order_credit_check` lett.
* **`order.form` adatkapcsolat:** Generált kulcsok (`textfield_cro8xh`, `number_x50t2j`) átírva `customerName` és `orderAmount` nevekre, és mind a 4 DMN bemeneti mező felvéve az űrlapba.

## 3. Pénzügyi felülvizsgálat (Tasklist) lezárt tesztágai
| Teszt ID | Process Instance Key | `orderStatus` | `financeDecision` | `decisionText` | Folyamat végállapot | Státusz | Bizonyíték |
| --- | --- | --- | --- | --- | --- | :---: | --- |
| **T3** | `2251799813725259` | `"ON_HOLD_FINANCE"` | `"false"` | `"Hitelkeret túllépés miatt elutasítva"` | `Completed` (`Rendelés blokkolva`, 2026-12-28 17:33:31) | **PASS** | [06_t3_finance_rejected.jpg](screenshots/06_t3_finance_rejected.jpg) |
| **T4** | `2251799813725386` | `"ON_HOLD_CREDIT"` | `"true"` | `"T4 jovahagyva - keszletfoglalasra"` | `Active` (várakozik: `Készlet foglalás` Service Task) | **PASS** | [07_t4_finance_approved_waiting_stock.jpg](screenshots/07_t4_finance_approved_waiting_stock.jpg) |

## 4. Nyitott / opcionális tesztpontok
* A `Készlet foglalás` Service Task (`reserve-stock`) mock/worker hiánya miatt a `CONFIRMED` / jóváhagyott ágak ezen a ponton várakoznak.

## 5. Vizuális bizonyítékok (Operate képernyőképek)

### T1 – Normál jóváhagyás (`"CONFIRMED"`)
![T1 DMN kiértékelés – CONFIRMED](screenshots/01_dmn_eval_confirmed.jpg)

### T2 – Standard partner blokkolva (`"BLOCKED"`)
![T2 DMN kiértékelés – BLOCKED](screenshots/02_dmn_eval_blocked.jpg)

### T3 – VIP pénzügyi felülvizsgálat (`"ON_HOLD_FINANCE"`)
![T3 DMN kiértékelés – ON_HOLD_FINANCE](screenshots/03_dmn_eval_finance.jpg)

### T4 – Hitelkeret túllépve (`"ON_HOLD_CREDIT"`)
![T4 DMN kiértékelés – ON_HOLD_CREDIT](screenshots/04_dmn_eval_credit.jpg)

### T4 – BPMN folyamatpéldány várakozik (`Pénzügyi felülvizsgálat`)
![T4 BPMN folyamatábra és Variables nézet](screenshots/05_bpmn_waiting_finance.jpg)

### T3 – Pénzügyi felülvizsgálat elutasítva (`"false"` → `Rendelés blokkolva`)
![T3 pénzügyi döntés elutasítva](screenshots/06_t3_finance_rejected.jpg)

### T4 – Pénzügyi felülvizsgálat jóváhagyva (`"true"` → `Készlet foglalás` várakozás)
![T4 pénzügyi döntés jóváhagyva](screenshots/07_t4_finance_approved_waiting_stock.jpg)