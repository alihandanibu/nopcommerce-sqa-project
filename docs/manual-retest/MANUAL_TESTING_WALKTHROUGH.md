# IT 3006 — vodič za stvarno manualno testiranje (nopCommerce 4.90.8)

**Svrha.** Ovo je radna uputa za NOVO, stvarno izvršavanje postojećih 15 testova. Istorijski `TC-MAN-01`–`TC-MAN-15` već imaju upisane PASS narative, ali originalni datumi nisu zabilježeni. Nikada ne zamjenjuj te historijske rezultate izmišljenim datumima. Novi rezultati bilježe se odvojeno u `docs/manual-retest/execution-log.csv`.

## 0. Kako prepoznati rezultat

- **PASS**: svaki relevantni očekivani uslov koji test zahtijeva je ispunjen.
- **FAIL**: aplikacija ne ispunjava očekivani rezultat i provjera je zaista izvršena.
- **BLOCKED**: nisi mogao izvršiti provjeru (npr. server ne radi, nema testnog računa, kartica/korpa se ne može pripremiti); napiši zašto.
- **PENDING**: test nije ponovljen. Ne zapisuj PASS samo zato što je u starom dokumentu navedeno PASS.
- **Evidence**: screenshot vidljivog rezultata + bilješka o opažanju. Screenshot je dokaz onoga što je prikazano, ne dokaz da su svi testni koraci završeni; zato i bilješka mora biti konkretna.

## 1. Priprema na Windows 11

1. Otvori Docker Desktop. U PowerShellu iz direktorija projekta izvrši `docker ps`; očekuj `nopcommerce490_db` i `nopcommerce490_web` u stanju Running. Ako su ugašeni, u zasebnom PowerShellu pokreni `docker start nopcommerce490_db`, provjeri zdravlje `docker inspect --format '{{.State.Health.Status}}' nopcommerce490_db`; tek kada je healthy, `docker start nopcommerce490_web`.
2. Provjeri `curl.exe -I http://localhost:8081/` — tražimo uspješan HTTP odgovor. Ako ne radi, evidentiraj problem s okruženjem, a ne PASS.
3. Otvori browser na `http://localhost:8081/` i provjeri verziju browsera u Help → About; skripta pita koji browser i OS koristiš.
4. Prije testova s korpom isprazni korpu i provjeri da prikazuje `(0)`, osim kada test izričito traži pripremljenu korpu. **TC-MAN-04** možeš raditi odmah poslije **TC-MAN-03**. **TC-MAN-11** poslije **TC-MAN-10**. Ako jedna priprema nije uspjela, ne tvrdi da je sljedeći test uredno izvršen.
5. Prije TC-MAN-14 odjavi se i pripremi novu, jedinstvenu testnu email adresu kojoj imaš pristup ako aplikacija to zahtijeva. Za TC-MAN-15 koristi taj testni račun i odjavi se prije provjere prijave. Ne zapisuj lozinku i ne stavljaj je u screenshot.
6. Dok testiraš, promatraj šta se zaista desilo; **ne koristi izlaz automatskih testova kao zamjenu za ručno izvršavanje**.

## 2. Screenshoti i unošenje rezultata

1. Poslije svakog testa neka u browseru ostane ekran koji pokazuje njegov rezultat.
2. Pritisni `Win + Shift + S`, odaberi odgovarajući dio ekrana. Klikni obavijest Snipping Toola i izaberi **Save as** (ili odgovarajuću opciju spremanja).
3. Sačuvaj sliku pod `docs/manual-retest/evidence/TC-MAN-XX_YYYYMMDD_HHMMSS.png` koristeći stvarni datum i vrijeme. Primjer: `TC-MAN-01_20261110_103015.png`. Slikaj samo relevantan dio: sakrij lične email adrese, lozinke, tokene i nepotrebne prozore.
4. Skripta `Run-ManualTests.ps1` pita za **Status**, **Observed result** i **screenshot filename**. Status moraš sam odrediti. Ako screenshot nisi sačuvao, ostavi polje prazno — skripta će zabilježiti nedostatak, a neće izmišljati dokaz.
5. Skripta zapisuje stvarni datum i lokalno vrijeme u CSV tek poslije tvoje potvrde; svaki red se odmah čuva.

## 3. Svih 15 slučajeva, jedan po jedan

### TC-MAN-01 — Otvaranje početne stranice

- **Priprema:** nopCommerce radi na `http://localhost:8081/`.
- **Koraci:** otvori browser; idi na homepage; sačekaj da se učita; pogledaj navigaciju, polje pretrage i vidljiv sadržaj.
- **Očekivano:** homepage se otvori bez greške. **Screenshot:** homepage s naslovom/navigacijom.
- **Zapiši opaženo:** npr. `Homepage se otvorio; meni i pretraga su vidljivi` ako je to stvarno bio rezultat.

### TC-MAN-02 — Pretraga postojećeg proizvoda

- **Koraci:** homepage → u pretragu upiši `MacBook` → klikni Search → pregledaj rezultate.
- **Očekivano:** `Apple MacBook Pro` u rezultatima. **Screenshot:** rezultat pretrage s nazivom proizvoda.

### TC-MAN-03 — Dodavanje proizvoda u korpu

- **Priprema:** prazna korpa `(0)`.
- **Koraci:** na homepageu pretraži `MacBook` → klikni `Apple MacBook Pro` → u Quantity upiši `2` → Add to cart → pogledaj brojač korpe.
- **Očekivano:** dodano 2 komada, brojač prikazuje `(2)`. **Screenshot:** obavijest o dodavanju ili brojač `(2)`; zapiši i proizvod.

### TC-MAN-04 — Uklanjanje proizvoda iz korpe

- **Priprema:** korpa sadrži 2 komada `Apple MacBook Pro`; možeš iskoristiti stanje nakon TC-MAN-03.
- **Koraci:** otvori Cart → potvrdi proizvod → klikni Remove → pregledaj rezultat.
- **Očekivano:** proizvod uklonjen, tekst `Your Shopping Cart is empty!`. **Screenshot:** prazan cart s porukom.

### TC-MAN-05 — Količina ispod minimalne

- **Priprema:** prazna korpa. Na testnom MacBook proizvodu minimalna dozvoljena količina je `2`.
- **Koraci:** otvori `/apple-macbook-pro` → Quantity=`1` → Add to cart → pročitaj poruku i brojač korpe.
- **Očekivano:** `The minimum quantity allowed for purchase is 2.` i korpa ostaje `(0)`.
- **Screenshot:** upozorenje i brojač. Ovo je **negative test koji treba imati PASS** ako sistem pravilno odbije unos.

### TC-MAN-06 — Pretraga nepostojećeg proizvoda

- **Koraci:** homepage → upiši `XYZNONEXISTENT98765` → Search.
- **Očekivano:** `No products were found that matched your criteria.` i nema pronađenih proizvoda. **Screenshot:** poruka bez rezultata.

### TC-MAN-07 — Prazna pretraga

- **Koraci:** homepage → ostavi pretragu praznom → Search → pročitaj upozorenje → zatvori ga.
- **Očekivano:** `Please enter some search keyword`; ostaješ na homepageu.
- **Screenshot:** upozorenje ako ga možeš uhvatiti; ako ne, screenshot homepagea i u observed result navedi tekst upozorenja koji si stvarno vidio.

### TC-MAN-08 — Nulta količina proizvoda

- **Priprema:** prazna korpa.
- **Koraci:** `/apple-macbook-pro` → Quantity=`0` → Add to cart → pročitaj odgovor → provjeri korpu.
- **Očekivano:** sistem odbija `0`, prikazuje validaciju, korpa `(0)`. **Screenshot:** poruka i brojač.

### TC-MAN-09 — Detalji proizvoda

- **Koraci:** homepage → pretraga MacBook → klikni `Apple MacBook Pro`.
- **Očekivano:** stranica detalja s nazivom, količinskim poljem i Add to cart dugmetom. **Screenshot:** cijeli relevantni dio stranice proizvoda.

### TC-MAN-10 — Dodaj tri komada

- **Priprema:** prazna korpa.
- **Koraci:** `/apple-macbook-pro` → Quantity=`3` → Add to cart → otvori korpu.
- **Očekivano:** brojač `(3)` i u korpi količina `3`. **Screenshot:** korpa s količinom 3.

### TC-MAN-11 — Promijeni količinu s 3 na 4

- **Priprema:** MacBook s količinom 3 u korpi (nakon TC-MAN-10).
- **Koraci:** Cart → pronađi MacBook → povećaj količinu na `4` → ako treba klikni Update → provjeri količinu i ukupan iznos.
- **Očekivano:** količina `4`, cijena se ispravno preračunava, bez validacijskih grešaka. **Screenshot:** korpa s količinom i totalom. **Važno:** uporedi stvarni total s `jedinična cijena × 4`, ne samo s prethodnom vrijednošću.

### TC-MAN-12 — Kategorije

- **Koraci:** homepage → Computers → Notebooks → pogledaj proizvode.
- **Očekivano:** obje kategorije rade i proizvodi se prikazuju. **Screenshot:** Notebooks stranica s vidljivim nazivom kategorije.

### TC-MAN-13 — Sortiranje po cijeni

- **Koraci:** Computers → Notebooks → Sort by → `Price: Low to High` → pregledaj redoslijed prikazanih cijena.
- **Očekivano:** cijene idu od manje prema većoj, bez greške. **Screenshot:** lista proizvoda i izabrani sort. **Napomena:** ako je samo jedan proizvod ili nema vidljivih cijena, napiši ograničenje i ne tvrdi da si provjerio sortiranje cijelog skupa.

### TC-MAN-14 — Registracija novog korisnika

- **Priprema:** nisi prijavljen i imaš novu testnu email adresu.
- **Koraci:** Register → unesi validno ime, prezime, novi testni email i lozinku → potvrdi lozinku → Register.
- **Očekivano:** registracija uspješna, potvrda prikazana, bez validacijskih grešaka. **Screenshot:** samo potvrda, bez vidljivih osjetljivih polja. Ne zapisuj lozinku.

### TC-MAN-15 — Prijava registrovanog korisnika

- **Priprema:** odjavi se nakon TC-MAN-14; testni račun postoji.
- **Koraci:** Log in → testni email + ispravna lozinka → Log in.
- **Očekivano:** uspješna prijava, prikazani `My account` i `Log out` linkovi. **Screenshot:** zaglavlje s tim linkovima, bez osobnih podataka ako nisu potrebni.

## 4. Komande za vođeno izvršavanje

U VS Code PowerShell terminalu:

```powershell
cd "$env:USERPROFILE\Desktop\nopcommerce-sqa-project"

# Ako se izvršavanje lokalne skripte blokira, samo za ovaj PowerShell proces:
Set-ExecutionPolicy -Scope Process Bypass -Force

& ".\docs\manual-retest\Run-ManualTests.ps1"
```

Za pregled urađenog:

```powershell
& ".\docs\manual-retest\Check-ManualResults.ps1"
Import-Csv ".\docs\manual-retest\execution-log.csv" | Format-Table ID, 'Execution date (YYYY-MM-DD)', 'Status (PASS/FAIL/BLOCKED)' -AutoSize
```

**Ne pokreći ovaj postupak kao automatski dokaz manualnog izvršavanja.** Skripta samo prezentuje korake i bilježi rezultate koje ti lično potvrdiš nakon stvarnog rada u browseru.

## 5. Kako evidentirati potvrđenu grešku

Ako očekivani rezultat ne odgovara stvarnom: označi FAIL, napiši tačne korake reprodukcije, stvarni i očekivani rezultat, browser, verziju, datum i screenshot; dodijeli zaseban Bug ID tek za reproduktibilan nalaz. Ako problem nastane samo zato što Docker nije pokrenut, napiši BLOCKED i problem okruženja — ne prijavljuj automatski nopCommerce bug.

## 6. Završna kontrola

- Svih 15 testova imaju stvarni datum/vrijeme ponovnog izvršavanja, pregledni `Observed result` i status.
- Svaka dostupna evidencija pokazuje stvarni rezultat i ne sadrži tokene ni lozinke.
- Screenshot putanje postoje i nisu samo tekst bez fajlova.
- Originalni datumi ostaju označeni `Not recorded`; nova ponovna izvršavanja su odvojena.
- Sačuvaj CSV i screenshotove u Git, ažuriraj README prema stvarnom stanju, zatim regeneriši ZIP za LMS. Ne tvrdi unaprijed da je svih 15 novih testova prošlo.
