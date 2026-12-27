# DIYLOGIC Universal Firmware — distribuzione

Repository pubblico della distribuzione universale DIYLOGIC 1.x (attualmente
1.07). **Decisione del founder (27/12/2026):** questo repository andrà
**archiviato** al passaggio in produzione alla linea 2.0 (che distribuisce
pacchetti firmati per scheda su Cloudflare R2 via `cloudflare.deploy`). I file binari
(`.bin`, `.zip`, `SHA256SUMS.txt`) vivono esclusivamente nelle GitHub Releases;
il tree Git contiene solo manifest, `README.md` e `release-notes/` sincronizzati
da `AutonomyControlCenter/autonomy/scripts/release_github.py`.

- Non committare file `.bin`, sorgenti, segreti o copie per singoli tier: ogni
  famiglia ESP32 ha un solo BIN universale e il profilo runtime dipende
  dall'entitlement firmato.
- Conservare `catalog-manifest.json`, `diylogic-esp32/manifest.json` e
  `diylogic-esp32s3/manifest.json` coerenti con l'ultima GitHub Release.
- Non sostituire manualmente un artefatto pubblicato; preparare una nuova versione.
- Publish/tag/push sono azioni esplicite e gated da ACC.

Verifica: hash nei manifest vs `FACTS.md`, assenza di `.bin` nel tree,
`git diff --check`, `git status --short`.
Fatti condivisi: [FACTS.md](../../AutonomyControlCenter/docs/FACTS.md).
