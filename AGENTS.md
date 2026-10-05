# DIYLOGIC Universal Firmware — distribuzione

Repository pubblico dei due artefatti universali DIYLOGIC. Non introdurre
sorgenti, segreti o copie aggiuntive per singoli tier: ogni famiglia ESP32 ha
un solo BIN e il profilo runtime viene scelto dall'entitlement firmato.

- Conservare layout per board/versione e nomi consumati da sito e installer.
- Ogni binario deve provenire dal workflow governato, avere SHA-256 e metadati coerenti.
- Non sostituire manualmente un artefatto pubblicato; preparare una nuova versione.
- Controllare che nessun file sensibile o build intermedia entri nel diff.
- Publish/tag/push sono azioni esplicite e gated da ACC.

Verifica: hash dei file, struttura/catalogo, `git diff --check`, `git status --short`.
Fatti condivisi: `../../AutonomyControlCenter/docs/FACTS.md`.
