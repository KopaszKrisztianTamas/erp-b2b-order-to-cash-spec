# 1. Üzleti Kontextus és Folyamatáttekintés
Egy KKV B2B értékesítési–raktározási–számlázási–pénzügyi folyamatot vizsgálunk a megrendeléstől a kiegyenlítésig, amikor egy ~25 fős, műszaki alkatrészekkel foglalkozó B2B nagykereskedés széttagolt Excel-, telefon- és papíralapú folyamatait szeretnénk egy integrált ERP rendszerben összefogni.
## 1.1 AS-IS vs. TO-BE Összehasonlítás

| Szempont                   | AS-IS                                                                                                                      | AS-IS Üzleti hátrány                                                                             | TO-BE (Integrált ERP)                                                  | TO-BE Üzleti előny                                                     |
| -------------------------- | -------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| rendelésfelvétel           | telefonon vagy e-mailben érkező igény rögzítése közös Excelbe                                                              | megrendelések keveredhetnek az azonosító hiánya miatt, vagy nem egyedi azonosítók jöhetnek létre | rögzítés egyetlen közös rendszerbe egyedi azonosítóval                 | egyedi deduplikált azonosított megrendelések -> Single Source of Truth |
| szabad készlet ellenőrzése | papíron, telefonon érkező igények újabb szeparált rendszerbe kerülnek manuálisan rögzítésre; készlet nyilvántartás papíron | összekevert vagy duplikált megrendelések, versenyhelyzet, ütköző foglalások az utolsó készletnél | valós és foglalt készlet alapján történik a megrendelés visszaigazolás | biztosított foglalás                                                   |
| számlázás előtti visszáru  | email-ből manuális rögzítés                                                                                                | visszáru infó elveszik és tévesen számlázásra kerül                                              | visszáru figyelembevétele  számlázáskor                                | korrekt számla                                                         |
| hitelkeret-vizsgálat       | késői telefonos kérdés                                                                                                     | likviditási cash-flow problémák                                                                  | megrendelés jóváhagyásakor                                             | biztosított cash-flow                                                  |
| számla kiállítása          | szállítólevél alapján ismételt manuális rögzítéssel a külön számlázórendszerbe                                             | manuális rögzítési hibák illetve visszáru miatt javítások sztornóval                             | számlagenerálás jóváhagyott szállító- és visszáru szállítólevélből     | korrekt számlázás                                                      |
| banki kiegyenlítés         | ritka, heti összepontozás                                                                                                  | késői térülésfigyelés                                                                            | napi elektronikus térülés                                              | tervezhetőbb cash-flow                                                 |
|                            |                                                                                                                            |                                                                                                  |                                                                        |                                                                        |

## 1.2 End-to-End Folyamattérkép (Mermaid)
```mermaid
flowchart TD
    A[Vevői megrendelés] -->
    B[Hitelkeret- és készletellenőrzés]--> 
    C[Készletfoglalás]-->
    D[Szállítólevél]-->|Rendben átvéve|E[Vevői számla]--> 
    F[Banki kiegyenlítés]
    D-->|Számlázás előtt visszaküldve|G[Visszáru szállítólevél]-->E
```
## 1.3 RACI Felelősségi Mátrix
|B2B O2C Folyamatlépés	|Értékesítés	|Raktár / Logisztika	|Számlázás	|Pénzügy|
|---|---|---|---|---|
|1. Vevői megrendelés rögzítése	|R / A|	I	|	-|I|
|2. Hitelkeret-túllépés jóváhagyása	|C	|–	|–	|R / A|
|3. Készletfoglalás és szállítólevél kiállítása	|I	|R / A	|I	|-|
|4. Vevői számla kiállítása (NAV adatszolg.)	|I	|–	|R / A	|I|
|5. Banki kiegyenlítés párosítása	|I	|–	|–	|R / A|
|6. Visszáru szállítólevél kiállítása (10 db sérült áru visszavétele)|I|R / A|I|–|
|7. Döntés a rendelés sorsáról (utánszállítás vagy a 10 db lezárása)|R / A |C|I| I vagy C, ha a hitelkeretet érinti|
