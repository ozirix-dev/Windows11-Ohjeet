# 10 · Onko SSD-levy kunnossa?

[Kaikki ohjeet](../README.md) · [Avaa iso kuva](../kuvat/10-SSD.png) · [Tarkista komennot](../cmd/10-SSD.cmd)

**Jos näet kriittisen varoituksen, kopioi tärkeimmät tiedostot toiselle levylle heti.** Jos levy katoaa tai luku epäonnistuu, lopeta ylimääräiset kokeilut ja kysy apua. CMD näyttää fyysiset levyt sekä niiden ilmoittaman tilan ja mahdollisen lämpötilan.

**[Lataa 10-SSD.cmd](https://github.com/ozirix-dev/Windows11-Ohjeet/releases/download/v1.1.0/10-SSD.cmd)** · [Latausnuoli kuvassa](../Roope-GitHub-lataus.png)

Jos käytät kuvan latausnuolta, avaa ensin **Tarkista komennot**. Kuvan esimerkin sijaan valitse **10-SSD.cmd**.

Tallenna tiedosto **Lataukset**-kansioon. Paina **Windows + E**, avaa **Lataukset** ja kaksoisnapsauta tiedostoa **10-SSD.cmd**. Jos suojaus estää avaamisen, älä ohita varoitusta. Voit käyttää alla olevaa reittiä ilman tiedostoa.

![Onko SSD-levy kunnossa? neljässä vaiheessa](../kuvat/10-SSD.png)

## Vaiheet ilman komentotiedostoa

1. Paina **Windows + I → Järjestelmä → Tallennustila**.
2. Avaa tallennustilan lisäasetukset ja valitse **Levyt ja asemat** (joissakin versioissa **Levyt ja taltiot**).
3. Valitse fyysinen levy, esimerkiksi **Levy 0**. Pelkkä C-asema on levyn osa. Jos levyjä on useita, vertaa mallia ja kokoa.
4. Valitse **Ominaisuudet** ja etsi aseman kunto. Älä alusta levyä tai muuta osioita.

## Mistä tiedän, miten kävi?

**Healthy** tarkoittaa, ettei Windows ilmoita kuntovaroitusta. **Warning** tai **Unhealthy** tarkoittaa, että tiedot on turvattava. **Unknown** tai puuttuva tieto jättää kunnon avoimeksi. Käytä tarvittaessa valmistajan omaa levytyökalua.

Windowsin asetusten yksityiskohtainen kuntonäkymä koskee NVMe-levyjä. SATA- tai USB-levyllä se voi puuttua. Yksittäinen lämpötilalukema tai hyvä tila ei takaa levyn toimintaa.

[Microsoftin lisäohje](https://support.microsoft.com/fi-fi/windows/experience/storage-filemanagement/what-to-do-about-a-critical-warning-for-a-storage-device) · [Takaisin alkuun](../README.md)
