# Windows 11 -ohjeet

**Valitse oma ongelmasi.** Avaa ensin ohje tai kuva. CMD on pieni komentotiedosto, joka auttaa juuri kyseisessä tehtävässä. Kaikkia tiedostoja ei kuulu ajaa peräkkäin.

- **Kone hidastelee?** Aloita [mittauksesta](ohjeet/01-Hitaus.md). Jos levy varoittaa viasta, [turvaa tiedostot ensin](ohjeet/10-SSD.md).
- **Haluatko suoraan työpöydälle?** [Automaattinen kirjautuminen](#automaattinen-kirjautuminen-käynnistyksen-yhteydessä) on erillinen ohje.
- **Ensimmäinen lataus?** [Katso latauskuva](Roope-GitHub-lataus.png). Kuvassa on esimerkkitiedosto. Valitse oman ohjeesi numero.

## Kymmenen kuvaohjetta

| Nro | Avaa ohje | Avaa kuva | Tarkista CMD | Mitä CMD tekee? |
| --- | --- | --- | --- | --- |
| 01 | [Miksi kone hidastelee?](ohjeet/01-Hitaus.md) | [Kuva](kuvat/01-Hitaus.png) | [01-Hitaus.cmd](cmd/01-Hitaus.cmd) | Mittaa ja avaa Tehtävienhallinnan |
| 02 | [Mitkä ohjelmat käynnistyvät itsestään?](ohjeet/02-Kaynnistys.md) | [Kuva](kuvat/02-Kaynnistys.png) | [02-Kaynnistys.cmd](cmd/02-Kaynnistys.cmd) | Avaa käynnistysasetukset |
| 03 | [Miten vapautan levytilaa?](ohjeet/03-Levytila.md) | [Kuva](kuvat/03-Levytila.png) | [03-Levytila.cmd](cmd/03-Levytila.cmd) | Avaa tallennustilan |
| 04 | [Windowsin järjestelmätiedostojen korjaus](ohjeet/04-Korjaus.md) | [Kuva](kuvat/04-Korjaus.png) | [04-Korjaus.cmd](cmd/04-Korjaus.cmd) | Korjaa vasta luvalla |
| 05 | [Windows Update jumissa?](ohjeet/05-Paivitykset.md) | [Kuva](kuvat/05-Paivitykset.png) | [05-Paivitykset.cmd](cmd/05-Paivitykset.cmd) | Avaa vianmäärityksen |
| 06 | [Miksi netti ei toimi?](ohjeet/06-Verkko.md) | [Kuva](kuvat/06-Verkko.png) | [06-Verkko.cmd](cmd/06-Verkko.cmd) | Testaa yhteyttä |
| 07 | [Mikä kone ja Windows-versio minulla on?](ohjeet/07-Laitetiedot.md) | [Kuva](kuvat/07-Laitetiedot.png) | [07-Laitetiedot.cmd](cmd/07-Laitetiedot.cmd) | Näyttää perustiedot |
| 08 | [Miten vaihdan oletusselaimen?](ohjeet/08-Selain.md) | [Kuva](kuvat/08-Selain.png) | [08-Selain.cmd](cmd/08-Selain.cmd) | Avaa oletussovellukset |
| 09 | [Miten luon palautuspisteen?](ohjeet/09-Palautuspiste.md) | [Kuva](kuvat/09-Palautuspiste.png) | [09-Palautuspiste.cmd](cmd/09-Palautuspiste.cmd) | Avaa järjestelmän suojauksen |
| 10 | [Onko SSD-levy kunnossa?](ohjeet/10-SSD.md) | [Kuva](kuvat/10-SSD.png) | [10-SSD.cmd](cmd/10-SSD.cmd) | Lukee levyjen kuntotiedot |

## Näin käytät ohjetta

1. **Ohje** sisältää vaiheet ja tulosten tulkinnan. **Kuva** avaa ison kuvan, jota voit suurentaa puhelimessa. Kuvat ovat havainnollistavia. Valikot voivat vaihdella.
2. **CMD** avaa komennot GitHubissa. Lataa tiedosto koodin oikean yläkulman nuolesta (**Download raw file**). Jokaisessa ohjeessa on myös latauslinkki.
3. Avaa **Windows + E → Lataukset**. Tarkista tiedoston nimi ja kaksoisnapsauta vain valitsemaasi tiedostoa. Musta ikkuna kuuluu asiaan. Lue sen teksti ennen sulkemista.
4. Jos lataus tai avaus estetään, **älä ohita varoitusta**. Ohjeessa on myös reitti Windowsin omilla työkaluilla.

**Windows-näppäimessä** on neljä ruutua. Plusmerkki tarkoittaa, että pidät ensimmäisen näppäimen pohjassa ja painat seuraavaa. I on kirjain kuten sanassa Iivari.

Komentotiedostot ovat allekirjoittamattomia. Uusista tiedostoista vain **04** käynnistää järjestelmätiedostojen korjauksen, ja se pyytää ensin luvan. Tarkista varmuuskopiot ennen korjaamista tai poistamista. **06** kokeilee yhteyttä Microsoftiin. Yksikään näistä kymmenestä ei pyydä kirjoittamaan salasanaa komentoikkunaan.

**Testauksen rajat.** Ohjeet ovat suomeksi Windows 11:lle. Uusien tiedostojen PowerShell-osuudet on tarkistettu eristetyillä testitiedoilla. Käyttöä oikeassa Windows 11:ssä ei ole vielä vahvistettu.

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
