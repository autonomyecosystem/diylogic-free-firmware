<p align="center">
  <a href="https://diylogic.it">
    <img src="assets/diylogic-logo.png" width="360" alt="DIYLOGIC">
  </a>
</p>

<h1 align="center">DIYLOGIC FREE Firmware</h1>

<p align="center">
  <strong>Trasforma un ESP32 in un controller locale per RF 433 MHz e automazioni.</strong><br>
  Si configura dal browser, lavora nella tua rete e non richiede un cloud per eseguire gli scenari.
</p>

<p align="center">
  <a href="https://diylogic.it/inizia/"><img alt="Provalo dal browser" src="https://img.shields.io/badge/PROVALO_DAL_BROWSER-171717?style=for-the-badge"></a>
  <a href="https://play.google.com/store/apps/details?id=it.diylogic.installer"><img alt="DIYLOGIC Installer per Android" src="https://img.shields.io/badge/INSTALLER_ANDROID-3DDC84?style=for-the-badge&logo=googleplay&logoColor=171717"></a>
  <a href="https://diylogic.it"><img alt="Scopri DIYLOGIC" src="https://img.shields.io/badge/SCOPRI_DIYLOGIC-277A62?style=for-the-badge"></a>
  <a href="https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest"><img alt="Ultima release" src="https://img.shields.io/github/v/release/autonomyecosystem/diylogic-free-firmware?style=for-the-badge&label=RELEASE&color=E66A1A"></a>
</p>

<p align="center">
  <a href="#english">English</a> ·
  <a href="https://diylogic.it/compatibilita-rf433/">Compatibilità RF 433</a> ·
  <a href="https://diylogic.it/docs/">Documentazione</a> ·
  <a href="https://diylogic.it/security/">Trust Center</a>
</p>

---

DIYLOGIC FREE porta su schede **ESP32** ed **ESP32-S3** una WebUI completa,
un motore di scenari e un gateway RF 433 MHz. Il controllo resta vicino ai
dispositivi: le automazioni vengono eseguite localmente anche quando Internet
non è disponibile.

Questo repository contiene la distribuzione binaria pubblica ufficiale. Il
firmware sorgente e le edizioni commerciali non fanno parte di questo
repository.

## Inizia dal browser

Il percorso consigliato non richiede di installare tool di sviluppo:

1. collega una scheda ESP32 o ESP32-S3 via USB;
2. apri **[diylogic.it/inizia](https://diylogic.it/inizia/)** con un browser
   compatibile;
3. scegli il profilo corretto e avvia l'installazione guidata;
4. configura il Wi-Fi dal portale DIYLOGIC e apri la WebUI nella rete locale.

Il flasher ufficiale seleziona le parti corrette e ne verifica l'integrità. I
file della [release GitHub](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest)
sono destinati anche a installazioni manuali e procedure offline.

## Installa da Android

**[DIYLOGIC Installer](https://play.google.com/store/apps/details?id=it.diylogic.installer)**
è l'app Android ufficiale per installare il firmware con un telefono, un cavo
dati USB-C e una connessione OTG. L'app riconosce la scheda, scarica il manifest
dal servizio DIYLOGIC, verifica gli SHA-256 e scrive tutte le partizioni del
target corretto senza richiedere strumenti di sviluppo.

<p align="center">
  <a href="https://play.google.com/store/apps/details?id=it.diylogic.installer"><img alt="Scarica DIYLOGIC Installer da Google Play" src="https://img.shields.io/badge/SCARICA_DA_GOOGLE_PLAY-171717?style=for-the-badge&logo=googleplay&logoColor=white"></a>
</p>

Google Play è l'unico canale ufficiale di distribuzione dell'app. Non installare
APK ricevuti tramite chat, email o siti di terze parti.

## Cosa puoi costruire

| Idea | Ingresso | Azione locale |
| --- | --- | --- |
| Avviso cancello | telecomando o sensore RF 433 MHz | notifica e registrazione evento |
| Luce al tramonto | orario astronomico e condizioni | timer, ritardo o impulso GPIO |
| Ponte per supervisione | stato RF o GPIO | registri e coil Modbus TCP |

Sono inclusi:

- ricezione e trasmissione RF 433 MHz OOK con apprendimento dispositivi e cloni;
- scenari SE/ALLORA, timer, ritardi e impulsi;
- Modbus TCP per integrare DIYLOGIC con software di supervisione;
- notifiche tramite ntfy, Telegram, Pushover, webhook e CallMeBot;
- meteo e automazioni crepuscolari;
- captive portal e provisioning Improv seriale;
- WebUI integrata, credenziali protette su flash e recovery della configurazione;
- configurazione dei GPIO RF dedicata all'edizione FREE.

Guarda i dispositivi già testati nella pagina
**[Compatibilità RF 433](https://diylogic.it/compatibilita-rf433/)** e scopri
altri esempi su **[diylogic.it](https://diylogic.it)**.

## Schede supportate

| Pacchetto | Target | Profilo | Application binary |
| --- | --- | --- | --- |
| `diylogic-free-esp32` | ESP32 classico | `generic-esp32` | `diylogic-free-esp32.bin` |
| `diylogic-free-esp32s3` | ESP32-S3 | `generic-esp32s3` | `diylogic-free-esp32s3.bin` |

I profili generici permettono di configurare RX, TX e, quando utili, i GPIO di
alimentazione e massa logica del ricevitore RF. Verifica sempre pinout,
tensione e compatibilità della tua scheda prima del collegamento.

## Release corrente

**Firmware 1.01 · build `084502afa4ae` · canale stable**

| Target | Dimensione app | SHA-256 application binary |
| --- | ---: | --- |
| ESP32 | 1,399,360 B | `ea350af2cac1c206c273b14ef7482fa4f513db4cde2310757f1374c4302efcbe` |
| ESP32-S3 | 1,358,800 B | `4a95cee6ef75f223ca4b14e00c454ebbda1c428c5a9719646d1baaaa7320399e` |

La release `v1.01` deriva dal commit sorgente
`084502afa4aeb8c7bca5cfe983c26ddb6cab16e2`. Entrambi gli artefatti hanno
superato i gate di build, manifest, dimensione e sicurezza previsti dalla
procedura di rilascio e sono legati a checklist firmate.

Consulta le **[note della versione 1.01](release-notes/v1.01.md)** oppure vai
direttamente ai **[download](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/tag/v1.01)**.

## Flash manuale

Ogni ZIP contiene un set completo e indivisibile:

- `bootloader.bin`;
- `partitions.bin`;
- `ota_data_initial.bin`;
- l'application binary del target;
- `manifest.json` con offset, dimensioni e SHA-256 di ogni parte.

Usa esclusivamente gli offset dichiarati nel `manifest.json` incluso nello
stesso pacchetto. Non mescolare parti ESP32 ed ESP32-S3. Un erase completo può
cancellare credenziali e configurazione: esporta prima i dati che vuoi
conservare.

Per verificare gli asset scaricati dalla release:

```bash
sha256sum -c SHA256SUMS.txt
```

## Sicurezza e uso responsabile

- scarica gli artefatti soltanto da questo repository o da `diylogic.it`;
- verifica gli SHA-256 prima del flash manuale;
- non esporre la WebUI o Modbus TCP direttamente a Internet;
- rispetta tensioni, pin di boot e norme applicabili ai dispositivi radio;
- consulta le [avvertenze hardware](https://diylogic.it/hardware-disclaimer/),
  la [pagina sicurezza](https://diylogic.it/security/) e la
  [EULA firmware](https://diylogic.it/legal/eula-firmware/) prima dell'uso.

DIYLOGIC è firmware/software: non include schede, sensori o moduli radio.

## Oltre FREE

FREE è il punto di partenza per sperimentare su hardware generico. Per un
gateway domestico con profilo hardware dedicato o per integrazioni di impianto,
scopri **[DIYLOGIC Home RF Gateway](https://diylogic.it/home-rf-gateway/)** e
**[Industrial Family A2](https://diylogic.it/industrial-family-a2/)**.

Supporto: [support@diylogic.it](mailto:support@diylogic.it) · Sicurezza:
[security@diylogic.it](mailto:security@diylogic.it)

---

## English

**DIYLOGIC FREE turns an ESP32 or ESP32-S3 into a local-first RF 433 MHz and
automation controller.** Learn devices, build IF/THEN scenarios, expose data
over Modbus TCP and manage everything from the embedded WebUI.

The fastest way to start is the guided browser installer at
**[diylogic.it/inizia](https://diylogic.it/inizia/)**. On Android, use the
official **[DIYLOGIC Installer on Google Play](https://play.google.com/store/apps/details?id=it.diylogic.installer)**
with a USB-C data cable and USB OTG. Advanced users can find complete offline
flashing packages and SHA-256 checksums in the
**[latest GitHub release](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest)**.

This is the official public binary distribution for the FREE edition. Source
code and commercial-edition firmware are not included.
