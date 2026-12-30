# 06 · Miksi netti ei toimi?

[Kaikki ohjeet](../README.md) · [Avaa iso kuva](../kuvat/06-Verkko.png) · [Tarkista komennot](../cmd/06-Verkko.cmd)

CMD tarkistaa oletusreitin, tekee nimihaun ja kokeilee TCP-yhteyttä osoitteen `www.microsoft.com` porttiin 443. Kohde näkee yhteyden tavalliseen tapaan. Testi ei muuta asetuksia. Jos netti on jo poikki, käytä ensin alla olevia vaiheita.

**[Lataa 06-Verkko.cmd](https://github.com/ozirix-dev/Windows11-Ohjeet/releases/download/v1.0.0/06-Verkko.cmd)** · [Latausnuoli kuvassa](../Roope-GitHub-lataus.png)

Jos käytät kuvan latausnuolta, avaa ensin **Tarkista komennot**. Kuvan esimerkin sijaan valitse **06-Verkko.cmd**.

Tallenna tiedosto **Lataukset**-kansioon. Paina **Windows + E**, avaa **Lataukset** ja kaksoisnapsauta tiedostoa **06-Verkko.cmd**. Jos suojaus estää avaamisen, älä ohita varoitusta. Voit käyttää alla olevaa reittiä ilman tiedostoa.

![Miksi netti ei toimi? neljässä vaiheessa](../kuvat/06-Verkko.png)

## Vaiheet ilman komentotiedostoa

1. Paina **Windows + A**. Tarkista, että **Wi-Fi** on päällä ja **Lentotila** pois. Jos käytät kaapelia, tarkista sen molemmat päät.
2. Varmista, että olet omassa langattomassa verkossa. Kokeile kahta tuttua verkkosivua.
3. Yhdistä puhelin samaan Wi-Fi-verkkoon. Sulje mobiilidata testin ajaksi, kokeile sivuja ja palauta mobiilidata entiseen tilaan.
4. Jos vain tietokone oireilee, avaa **Ohjeita** (Get Help) ja etsi verkon vianmääritys. Jos molemmat laitteet oireilevat, tarkista operaattorin häiriötiedote mobiilidatalla.

## Mistä tiedän, miten kävi?

Jos nimihaku epäonnistuu, kone ei saanut palvelimen osoitetta. Jos vain porttitesti epäonnistuu, syy voi olla myös palomuuri tai kohdepalvelu. Onnistuminen kertoo yhdestä yhteydestä, ei kaikkien verkkosivujen toiminnasta. Älä poista palomuuria käytöstä tai paina reitittimen Reset-painiketta.

[Microsoftin lisäohje](https://support.microsoft.com/fi-fi/windows/experience/connectivity-networking/fix-wi-fi-connection-issues-in-windows) · [Takaisin alkuun](../README.md)
