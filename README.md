# Windows 11 -ohjeet

## Automaattinen kirjautuminen käynnistyksen yhteydessä

**Käytä vain omalla, suojatussa paikassa olevalla koneella.** Kuka tahansa koneen käynnistävä pääsee tilillesi. Järjestelmänvalvoja voi palauttaa tallennetun salasanan. Asetus ei nopeuta itse tietokonetta.

### Valitse kuvaohje

Valitse joko Windowsin oma asetus tai komentotiedosto. Yksi tapa riittää.

1. [Ota automaattikirjautuminen käyttöön Windowsin omalla asetuksella](Roope-Netplwiz.png)
2. [Jos rastiruutu puuttuu, tarkista Windows Hello -asetus](Roope-Windows-Hello.png)
3. [Lataa komentotiedosto GitHubista Lataukset-kansioon](Roope-GitHub-lataus.png)
4. [Käynnistä komentotiedosto ja ota Microsoft Autologon käyttöön](Roope-Autologin.png)

Kuvat ovat esimerkkejä. Ikkunoiden kieli ja ulkoasu voivat vaihdella. Käytä omaa käyttäjätunnustasi ja tilisi salasanaa. PIN-koodi ei kelpaa.

### 1. Windowsin oma asetus

Paina **Windows + R**, kirjoita `netplwiz` ja paina Enter. Jos rastiruutu puuttuu kohdassa 4, siirry toiseen kuvaan.

![Windows-näppäimen sijainti ja automaattikirjautumisen kuusi vaihetta](Roope-Netplwiz.png)

### 2. Jos rastiruutu puuttuu

Kuvan kohdassa 4 harmaa kytkin voi tarkoittaa, että asetus on jo pois käytöstä. Jos siinä lukee **Ei käytössä**, jätä se ennalleen ja jatka kohtaan 5. Jos ruutu tulee näkyviin, palaa ensimmäisen kuvan kohtaan 3.

![Windows Hello -asetuksen tarkistus ja Käyttäjätilit-ikkunan avaaminen uudelleen](Roope-Windows-Hello.png)

### 3. Lataa komentotiedosto GitHubista

Avaa [Roope-Autologin.cmd](Roope-Autologin.cmd). Tämä linkki vie suoraan kuvan vaiheeseen 3. Napsauta koodin yläpuolella oikealla olevaa latausnuolta (**Download raw file**).

Jos selain kysyy tallennuspaikkaa, valitse **Lataukset** ja paina **Tallenna**. Jos lataus alkaa heti, paina selaimessa **Ctrl + J** ja valitse tiedoston vierestä **Näytä kansiossa**. Jos tiedosto on muussa kansiossa, voit siirtää sen Lataukset-kansioon. Jos selain estää latauksen, pysähdy ja pyydä apua.

![GitHubin latausnuoli, Lataukset-kansion valinta ja tiedoston löytäminen selaimen latauslistasta](Roope-GitHub-lataus.png)

### 4. Komentotiedosto ja Microsoft Autologon

1. Tarkista, että lataus on valmis ja tiedoston nimi on **Roope-Autologin.cmd**. Jos käytät ZIP-pakettia, pura se ensin.
2. Avaa Resurssienhallinta painamalla Windows-näppäintä ja E-kirjainta yhtä aikaa. Avaa **Lataukset** ja kaksoisnapsauta tiedostoa. Tarvitset nettiyhteyden ja järjestelmänvalvojan oikeudet.
3. Komentotiedosto on allekirjoittamaton. Se lataa [Microsoftin Autologonin](https://learn.microsoft.com/en-us/sysinternals/downloads/autologon) ja tarkistaa ohjelman allekirjoituksen. Hyväksy Autologonin oikeuspyyntö vain, jos julkaisija on Microsoft Corporation. Jos Windows estää suorituksen, pysähdy ja pyydä apua.
4. Lue käyttöehdot ja hyväksy ne halutessasi painamalla **Agree**.
5. Tarkista **Username** ja **Domain**. Kuvan tiedot ovat esimerkkejä. Jos et tunnista tiliä, sulje ikkuna. Anna tilin salasana vain Autologonin **Password**-kenttään. PIN-koodi ei kelpaa. Paina **Enable**.
6. Kuittaa onnistumisviesti painamalla **OK**. Tallenna työsi ja käynnistä kone uudelleen. Ohjelma ei tarkista salasanan oikeellisuutta etukäteen.

![Kuusi vaihetta Lataukset-kansiosta uudelleenkäynnistykseen](Roope-Autologin.png)

### Miten perun asetuksen?

Avaa komentotiedosto uudelleen ja valitse Autologonissa **Disable**. Voit ohittaa automaattikirjautumisen kerran pitämällä vaihtonäppäintä (Shift) pohjassa Windowsin kirjautumisen alkaessa.
