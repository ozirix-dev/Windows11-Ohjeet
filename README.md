# Windows 11 -ohjeet

## Automaattinen kirjautuminen käynnistyksen yhteydessä

**Käytä vain omalla, suojatussa paikassa olevalla koneella.** Kuka tahansa koneen käynnistävä pääsee tilillesi. Järjestelmänvalvoja voi palauttaa tallennetun salasanan. Asetus ei nopeuta itse tietokonetta.

1. Avaa [Roope-Autologin.cmd](Roope-Autologin.cmd) GitHubissa ja valitse **Download raw file**. Tallenna tiedosto Lataukset-kansioon. Jos käytät ZIP-pakettia, pura se ensin.
2. Avaa Resurssienhallinta painamalla Windows-näppäintä ja E-kirjainta yhtä aikaa. Avaa **Lataukset** ja kaksoisnapsauta tiedostoa. Tarvitset nettiyhteyden ja järjestelmänvalvojan oikeudet.
3. Komentotiedosto on allekirjoittamaton. Se lataa [Microsoftin Autologonin](https://learn.microsoft.com/en-us/sysinternals/downloads/autologon) ja tarkistaa ohjelman allekirjoituksen. Hyväksy Autologonin oikeuspyyntö vain, jos julkaisija on Microsoft Corporation. Jos Windows estää suorituksen, pysähdy ja pyydä apua.
4. Lue käyttöehdot ja hyväksy ne halutessasi painamalla **Agree**.
5. Tarkista **Username** ja **Domain**. Kuvan tiedot ovat esimerkkejä. Jos et tunnista tiliä, sulje ikkuna. Anna tilin salasana vain Autologonin **Password**-kenttään. PIN-koodi ei kelpaa. Paina **Enable**.
6. Kuittaa onnistumisviesti painamalla **OK**. Tallenna työsi ja käynnistä kone uudelleen. Ohjelma ei tarkista salasanan oikeellisuutta etukäteen.

![Kuusi vaihetta Lataukset-kansiosta uudelleenkäynnistykseen](Roope-Autologin.png)

Kuva on havainnollistava. Ikkunoiden kieli ja ulkoasu voivat vaihdella.

### Miten perun asetuksen?

Avaa komentotiedosto uudelleen ja valitse Autologonissa **Disable**. Voit ohittaa automaattikirjautumisen kerran pitämällä vaihtonäppäintä (Shift) pohjassa Windowsin kirjautumisen alkaessa.
