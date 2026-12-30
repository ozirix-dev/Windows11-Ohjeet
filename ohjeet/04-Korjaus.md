# 04 · Windowsin järjestelmätiedostojen korjaus

[Kaikki ohjeet](../README.md) · [Avaa iso kuva](../kuvat/04-Korjaus.png) · [Tarkista komennot](../cmd/04-Korjaus.cmd)

Käytä tätä, jos Windowsin omat toiminnot kaatuilevat tai tiedostoja epäillään vioittuneiksi. **Varmuuskopioi tärkeät tiedostot, tallenna työt, liitä laturi ja varmista verkkoyhteys.** Jos levy varoittaa viasta, lopeta ja katso [levyohje](10-SSD.md). Asenna saatavilla olevat Windows-päivitykset ja käynnistä kone ensin uudelleen, jos mahdollista.

CMD kysyy **K** (korjaa) tai **E** (poistu). Se voi pyytää järjestelmänvalvojan lupaa kahdesti. Hyväksy vain itse käynnistämäsi Windowsin työkalut. Ensimmäinen korjaa Windowsin korjaustiedostoja, toinen tarkistaa järjestelmätiedostot. Odota rauhassa ja lue toisen ikkunan tulos ennen näppäimen painamista.

**[Lataa 04-Korjaus.cmd](https://github.com/ozirix-dev/Windows11-Ohjeet/releases/download/v1.0.0/04-Korjaus.cmd)** · [Latausnuoli kuvassa](../Roope-GitHub-lataus.png)

Jos käytät kuvan latausnuolta, avaa ensin **Tarkista komennot**. Kuvan esimerkin sijaan valitse **04-Korjaus.cmd**.

Tallenna tiedosto **Lataukset**-kansioon. Paina **Windows + E**, avaa **Lataukset** ja kaksoisnapsauta tiedostoa **04-Korjaus.cmd**. Jos suojaus estää avaamisen, älä ohita varoitusta. Voit käyttää alla olevaa reittiä ilman tiedostoa.

![Windowsin järjestelmätiedostojen korjaus neljässä vaiheessa](../kuvat/04-Korjaus.png)

## Vaiheet ilman komentotiedostoa

1. Paina Windows-näppäintä ja kirjoita **cmd**. Valitse **Komentokehote → Suorita järjestelmänvalvojana**. Jos oikeuksia ei ole, pyydä apua.
2. Kirjoita ensimmäinen komento ja paina Enter.

   ```bat
   DISM.exe /Online /Cleanup-Image /RestoreHealth
   ```

3. Odota onnistumisilmoitusta. Jos Windows pyytää uudelleenkäynnistystä, käynnistä kone uudelleen ja aloita alusta. Jos tulee virhe, kirjaa koodi ja pysähdy.
4. Kun ensimmäinen vaihe onnistui, kirjoita seuraava komento ja paina Enter.

   ```bat
   sfc.exe /scannow
   ```

## Mistä tiedän, miten kävi?

Odota tarkistuksen loppuun. Jos rikkomuksia ei löytynyt, tarkistus on valmis. Jos tiedostoja korjattiin, käynnistä kone uudelleen ja kokeile ongelmakohtaa. Jos kaikkia tiedostoja ei voitu korjata, ota ilmoitus talteen ja pyydä apua. Pelkkä 100 % ei kerro tulosta. Korjaukselle ei ole suoraa kumouspainiketta.

[Microsoftin lisäohje](https://support.microsoft.com/fi-fi/windows/experience/backup-recovery/using-system-file-checker-in-windows) · [Takaisin alkuun](../README.md)
