# DIYLOGIC Free Firmware — distribuzione

Repository pubblico di soli artefatti FREE. Non introdurre sorgenti, segreti,
simboli commerciali o binari HOME/INDUSTRIAL.

- Conservare layout per board/versione e nomi consumati da sito e installer.
- Ogni binario deve provenire dal workflow governato, avere SHA-256 e metadati coerenti.
- Non sostituire manualmente un artefatto pubblicato; preparare una nuova versione.
- Controllare che nessun file sensibile o build intermedia entri nel diff.
- Publish/tag/push sono azioni esplicite e gated da ACC.

Verifica: hash dei file, struttura/catalogo, `git diff --check`, `git status --short`.
Fatti condivisi: `../../AutonomyControlCenter/docs/FACTS.md`.
