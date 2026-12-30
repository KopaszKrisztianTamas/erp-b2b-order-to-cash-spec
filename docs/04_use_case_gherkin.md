# 4. Use Case és Gherkin (BDD) Elfogadási Kritériumok – Visszáru és Jóváíró Számla

## 1. Use Case: Számlázás előtti visszáru (A. eset – Visszáru szállítólevél)
* **Szereplők:** Raktár / Logisztika (R / A), Értékesítés (I), Számlázás (I)
* **Előfeltétel:** Az 50 db csapágyról készült kiszállítási szállítólevél, de **még nem készült vevői számla**.
* **Fő folyamat:**
  1. A futár visszahozza a 10 db sérült csomagolású csapágyat.
  2. A raktár rögzíti a **visszáru szállítólevelet** 10 db mennyiséggel és a sérülés okával.
  3. A számlázási modul az eredeti szállítólevél (50 db) és a visszáru szállítólevél (10 db) összevetésével kiállítja az első és egyetlen vevői számlát **40 db**-ról.
* **Utófeltétel:** A számla pontosan 40 db-ról szól (NAV adatszolgáltatással). A 10 db visszavett csapágy **karanténba (zárolt készletbe)** kerül minőségellenőrzésre.
* **Tiltott művelet (Üzleti szabály):** Számlázás előtti visszárunál **tilos** jóváíró vagy sztornó számlát kiállítani.

## 2. Use Case: Számlázás utáni visszáru (B. eset - Jóváíró számla és karantén)
* **Szereplők:** Raktár / Logisztika (R / A), Számlázás (R / A), Pénzügy (I / C), Értékesítés (I)
* **Előfeltétel:** A 20 db szelepről kiállított vevői számla már **lezárt és NAV-nak jelentett**, de pénzügyileg még **nincs kiegyenlítve**.
* **Fő folyamat:**
  1. A vevő 3 nappal a kiszállítás után jelzi, hogy 5 db szelep hibás, és visszaküldi őket.
  2. A raktár átveszi az árut, rögzíti a **visszáru szállítólevelet** és **karanténba (zárolt készletbe)** helyezi az 5 db szelepet.
  3. A számlázás az eredeti számlára hivatkozva kiállít egy **jóváíró (helyesbítő) számlát** 5 db szelepről (NAV adatszolgáltatással).
  4. A pénzügyi modul csökkenti a vevő nyitott követelését az 5 db szelep értékével, felszabadítva az elérhető hitelkeretet.
  5. A minőségellenőrzés után az eladható (szabad) raktárkészlet csak annyival nő, ahány db-ot jóváhagytak.
* **Utófeltétel:** A vevő egyenlege és elérhető hitelkerete frissült; a hibás áru elkülönített karanténkészleten van.

## 3. Use Case: Számlázás utáni visszáru (C. eset – Már fizetett számla után érkező visszáru)
* **Szereplők:** Raktár / Logisztika (R / A), Számlázás (R / A), Pénzügy (R / A – visszautalás/beszámítás), Értékesítés (I)
* **Előfeltétel:** A 20 db szelepről kiállított vevői számla **lezárt, NAV-nak jelentett**, és **pénzügyileg már kiegyenlített**.
* **Fő folyamat (visszautalás):**
  1. A vevő visszaküldi az 5 db hibás szelepet; a raktár rögzíti a **visszáru szállítólevelet**, és az árut **karanténba** helyezi.
  2. A számlázás az eredeti számlára hivatkozva kiállít egy **jóváíró számlát** 5 db szelepről (NAV adatszolgáltatással).
  3. A pénzügy **túlfizetésként** (vevővel szembeni kötelezettségként) könyveli az 5 db szelep összegét.
  4. A pénzügy visszautalja az összeget a vevő bankszámlájára és lezárja a túlfizetést.
* **Hiba ág**: 
	*1a. amikor a raktár rögzíteni próbálja a visszáru szállítólevelet de a rendszer hibára fut mivel már kiállításra került korábban ugyancsak 5 db szelepről visszáru szállítólevél, akkor a rendszer megerősítést kér a felhasználótól, hogy valóban újabb 5 db szelepről kér-e visszáru szállítólevél kiállítását. Ha igen, akkor kiállítja, ha nem akkor nem történik újabb kiállítása.
	2a. az 1a. esethez hasonlóan amikor a számlázás kiállítani próbál jóváíró számlát az 5 szelepről, de már került kiállításra korábban a hivatkozott eredeti számlára jóváíró számla ugyancsak 5 szelepről, akkor a rendszer megerősítést kér a felhasználótól, hogy valóban újabb 5 db szelepről kér-e jóváíró számlát. Ha igen, akkor kiállítja, ha nem akkor nem történik újabb kiállítása.
* **Alternatív ág (beszámítás):** A 4. lépés helyett a vevő kérésére és megállapodás szerint a pénzügy a túlfizetést **jóváírásként a következő megrendelésbe számítja be**.
* **Utófeltétel:** 
	* **Sikergarancia**: A jóváíró számla kiállítva és NAV-nak jelentve; az 5 db szelep karanténban van (a szabad készlet nem nőtt); a vevői egyenlegen a túlfizetés könyvelve vagy már rendezve.
	* **Minimum garancia**: megszakítás vagy hibás/duplikált rögzítés esetén sem keletkezik az eredeti 20 db-ot meghaladó összegű visszáru vagy jóváírás, és nem indul visszautalás jóváíró számla nélkül.
* **Tiltott művelet (Üzleti szabály):** 
	* Részleges visszárunál (5/20 db) az alapértelmezett eljárás a jóváíró számla kiállítása; a teljes számla sztornózását a rendszer nem tiltja le, de figyelmeztetést és kötelező indoklást kér.
	* a rendszernek a **kumulált mennyiséget** kell ellenőriznie visszáru szállítólevél illetve jóváíró számlán szereplő tétel darabszámára vonatkozóan, és blokkolnia, ha az új visszáru vagy jóváíró számla összesen túllépné az eredetileg leszámlázott mennyiséget.
	* az eredeti számlára csak meglévő, lezárt számlák listájából lehet hivatkozni (szabad szöveges bevitel tilos)

## 4. Gherkin (BDD) forgatókönyvek (`Feature / Scenario`)

```gherkin
Feature: B2B visszáru és jóváíró számla kezelése

  Scenario: Számlázás előtti visszáru – visszáru szállítólevél kiállítása (A. eset)
    Given egy B2B vevői megrendelés 50 db csapágyról kiszállítási szállítólevéllel rendelkezik
    And a megrendeléshez még nem készült vevői számla
    When a raktár rögzíti a visszáru szállítólevelet 10 db sérült csapágyra
    Then a 10 db csapágy karanténba (zárolt készletbe) kerül
    And a számlázási modul az eredeti és a visszáru szállítólevél alapján pontosan 40 db-ról állítja ki a vevői számlát
    And jóváíró vagy sztornó számla nem jön létre

  Scenario: Számlázás utáni visszáru – jóváíró számla, karantén és hitelkeret-felszabadítás (B. eset)
    Given egy 20 db szelepről kiállított vevői számla lezárt és NAV-nak jelentett állapotban van
    And a számla pénzügyileg még nincs kiegyenlítve
    When a vevő 5 db hibás szelepet visszaküld, és a raktár rögzíti a visszáru szállítólevelet
    Then az 5 db szelep karanténba (zárolt készletbe) kerül, az eladható szabad készlet nem nő
    And a számlázási modul az eredeti számlára hivatkozva kiállít egy jóváíró számlát 5 db szelepről
    And a pénzügyi modul az 5 db szelep értékével csökkenti a vevő nyitott követelését és felszabadítja az elérhető hitelkeretét

  Scenario: Karanténkészlet felszabadítása minőségellenőrzés után
    Given 5 db visszaküldött szelep karantén (zárolt) készletstátuszban van
    When a minőségellenőrzés 3 db-ot újra eladhatónak, 2 db-ot selejtnek minősít
    Then az eladható (szabad) raktárkészlet pontosan 3 db-bal nő
    And a maradék 2 db selejt státuszba kerül és nem foglalható új megrendeléshez
    
  Scenario: Már fizetett számla után érkező visszáru (C. eset)
    Given leszállított és átvett 20 db szelep, amelyekről lezárt és NAV-nak jelentett számla készült
    And a számla pénzügyileg már teljes egészében ki van egyenlítve
    When a vevő 5 db hibás szelepet visszaküld, és a raktár rögzíti a visszáru szállítólevelet
    Then az 5 db szelep karanténba (zárolt készletbe) kerül, a szabad készlet még nem nő
    And a számlázás az eredeti számlára hivatkozva jóváíró számlát állít ki az 5 db szelepről
    And a pénzügy túlfizetésként (vevővel szembeni kötelezettségként) könyveli az 5 db szelep árát, majd megállapodás szerint visszautalja vagy beszámítja a következő rendelésbe
    But a teljes számla sztornózását a rendszer részleges visszáru esetén figyelmeztetéssel és kötelező indoklás kérésével kezeli (alapértelmezetten jóváíró számla készül)    
```