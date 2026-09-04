# AGENTS.md — DIYLOGIC Free Firmware (distribuzione binaria pubblica)

Repo **solo artefatti binari** dell'edizione FREE (repo pubblico
`autonomyecosystem/diylogic-free-firmware`). Niente sorgenti, niente edizioni
commerciali. Fatti condivisi: `~/Scrivania/AutonomyControlCenter/docs/FACTS.md`.

## Regole non negoziabili

- I binari arrivano **solo** dalla pipeline di `~/Scrivania/Firmware/Diylogic-fw`
  con checklist firmata (`Checklist-Status: signed`): mai editare, ricostruire
  o pacchettizzare a mano fuori da quella pipeline.
- Ogni release è un **set indivisibile**: bootloader + partitions + ota_data +
  firmware + `manifest.json` (offset/size/SHA-256 per partizione). Mai
  mescolare parti tra esp32 e esp32s3 o tra release diverse.
- `scripts/package-release.sh` valida `edition=="free"`, `tier==0`,
  `release_channel=="stable"` prima di pacchettizzare: non bypassare.
- `.release/` è git-ignored. Niente segreti/token in questo repo.
- Google Play (`DiylogicInstaller`) è l'unico canale app; il download diretto
  qui è la fonte pubblica dei binari Free.

## Verifica

- `manifest.json` di ogni target: `firmware_version`, `configuration_schema`,
  `minimum_compatible_version` devono coincidere col contratto firmware
  (`FACTS.md`); SHA-256 di ogni parte verificabile con `SHA256SUMS.txt`.
- Cross-check col catalogo landing: `firmware-catalog.generated.js` nel repo
  `Diylogic-lp` deve riferire la stessa versione/build dei binari qui.