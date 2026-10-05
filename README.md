<p align="center">
  <a href="https://diylogic.it">
    <img src="assets/diylogic-logo.png" width="360" alt="DIYLOGIC">
  </a>
</p>

<h1 align="center">DIYLOGIC Universal Firmware</h1>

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

DIYLOGIC porta su schede **ESP32** ed **ESP32-S3** una WebUI completa,
un motore di scenari e un livello hardware configurabile. Il controllo resta
vicino ai dispositivi: le automazioni vengono eseguite localmente anche quando
Internet non è disponibile.

Questo repository contiene la distribuzione binaria pubblica ufficiale. Per
ogni famiglia ESP32 viene pubblicato un solo BIN universale; il profilo firmato
seleziona a runtime le capacità FREE, HOME o INDUSTRIAL. Il firmware sorgente,
le chiavi e le prove di rilascio restano nel repository privato.

## Inizia dal browser

Il percorso consigliato non richiede di installare tool di sviluppo:

1. collega una scheda ESP32 o ESP32-S3 via USB;
2. apri **[diylogic.it/inizia](https://diylogic.it/inizia/)** con un browser
   compatibile;
3. scegli la scheda e avvia l'installazione guidata;
4. configura il Wi-Fi dal portale DIYLOGIC e apri la WebUI nella rete locale.

Il flasher ufficiale seleziona le parti corrette e ne verifica l'integrità. I
file della [release GitHub](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest)
sono destinati anche a installazioni manuali e procedure offline. GitHub,
landing e app ricevono gli stessi due artefatti dalla pipeline ACC.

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
- preset `generic-custom` per schede con GPIO liberi;
- pannello **Hardware e I/O** con uscite, ingressi, I²C, PCF8574/PCF8574A,
  DS3231, OneWire/DS18B20 e contatore impulsi;
- sezione **Impostazioni RF** separata, con validazione dei GPIO e stato sicuro
  delle uscite al riavvio. Le funzioni e i relativi parametri restano
  disabilitati finché non vengono abilitati esplicitamente.

Guarda i dispositivi già testati nella pagina
**[Compatibilità RF 433](https://diylogic.it/compatibilita-rf433/)** e scopri
altri esempi su **[diylogic.it](https://diylogic.it)**.

## Schede supportate

| Pacchetto | Target | Profili runtime | Application binary |
| --- | --- | --- | --- |
| `diylogic-esp32` | ESP32 classico | FREE, HOME, INDUSTRIAL | `diylogic-esp32.bin` |
| `diylogic-esp32s3` | ESP32-S3 | FREE, HOME, INDUSTRIAL | `diylogic-esp32s3.bin` |

Il BIN universale contiene la matrice dei profili e usa il preset
`generic-custom` per l'hardware non catalogato: permette di configurare
RF RX/TX, GPIO di alimentazione e massa logica, ingressi e uscite locali,
OneWire, impulsi e periferiche I²C. Il selettore dei preset e' disponibile in
**Hardware e I/O**; per una scheda non presente nel catalogo usare soltanto
`generic-custom` e verificare sempre pinout, tensione e compatibilità prima del
collegamento. Il profilo firmato abilita solo le funzioni previste dal proprio
entitlement.

## Hardware e I/O

Apri **Impostazioni → Hardware e I/O** per scegliere il preset della scheda.
Con `generic-custom` puoi abilitare separatamente:

- GPIO output e input, con fino a due canali locali;
- bus I²C con scanner e dispositivi PCF8574, PCF8574A e DS3231;
- OneWire/DS18B20 e un ingresso per il conteggio impulsi/frequenza;
- impostazioni RF RX/TX, massa e alimentazione logica.

Il firmware valida target, duplicati, pin riservati, direzione elettrica,
polarità e tensione prima di applicare la configurazione. Le uscite vengono
portate allo stato inattivo durante l'avvio. Dopo aver abilitato una funzione,
compaiono solo i parametri pertinenti; le altre periferiche restano inattive.

## Release corrente

**Firmware 1.03 · matrice universale · build pronta per distribuzione ACC**

| Target | Dimensione app | SHA-256 application binary |
| --- | ---: | --- |
| ESP32 | 1,338,256 B | `ad0953ad4c0f8a55d67b7761f095e5f1f4846b23c58a666bc2c6fcc9c178d34f` |
| ESP32-S3 | 1,352,944 B | `7ced38c55c4a6534017689a3ef5eeab141ca7febc8cbe69d3553187ec1584233` |

I manifest nei due pacchetti sono la fonte degli offset, delle dimensioni e
degli SHA-256 di tutte le parti. Il tag GitHub `v1.03` viene creato da ACC dopo
la chiusura automatica delle prove di rilascio e la verifica del commit sorgente
`dd774eed44cc`.

Consulta le **[note della versione 1.03](release-notes/v1.03.md)** oppure vai
direttamente ai **[download GitHub](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest)**.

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

## Profili runtime

Lo stesso BIN può essere installato su hardware compatibile e ricevere il
profilo firmato previsto dal dispositivo: `FREE`, `HOME` o `INDUSTRIAL`. Per
schede e integrazioni supportate consulta **[DIYLOGIC Home RF Gateway](https://diylogic.it/home-rf-gateway/)** e
**[Industrial Family A2](https://diylogic.it/industrial-family-a2/)**.

Supporto: [support@diylogic.it](mailto:support@diylogic.it) · Sicurezza:
[security@diylogic.it](mailto:security@diylogic.it)

---

## English

**DIYLOGIC Universal Firmware turns an ESP32 or ESP32-S3 into a local-first hardware,
RF 433 MHz and automation controller.** Learn devices, build IF/THEN
scenarios, expose data over Modbus TCP and manage everything from the embedded
WebUI.

The fastest way to start is the guided browser installer at
**[diylogic.it/inizia](https://diylogic.it/inizia/)**. On Android, use the
official **[DIYLOGIC Installer on Google Play](https://play.google.com/store/apps/details?id=it.diylogic.installer)**
with a USB-C data cable and USB OTG. Advanced users can find complete offline
flashing packages and SHA-256 checksums in the
**[latest GitHub release](https://github.com/autonomyecosystem/diylogic-free-firmware/releases/latest)**.

This is the official public binary distribution. It contains one universal
package per target, with FREE, HOME and INDUSTRIAL runtime profiles selected by
signed entitlement. Source code, signing material and customer data are kept in
the private source repository. GitHub releases, the browser landing and the
Android installer consume the same manifest and hashes.

### Hardware and I/O

Open **Settings → Hardware and I/O** to select a board preset. The
`generic-custom` preset supports independent GPIO inputs and outputs, I²C with
PCF8574/PCF8574A and DS3231, OneWire/DS18B20, pulse counting, and RF RX/TX
settings. Controls appear only after their function is enabled. The firmware
validates target, duplicate and reserved pins, electrical direction,
polarity, and voltage before applying changes, and initializes outputs in their
inactive state. Use `generic-custom` for boards not listed in the catalog and
check the board pinout and voltage before wiring it.
