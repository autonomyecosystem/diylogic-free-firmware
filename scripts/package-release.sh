#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${1:?usage: scripts/package-release.sh VERSION [OUTPUT_DIR]}"
OUTPUT="${2:-$ROOT/.release/v$VERSION}"
SOURCE_DATE_EPOCH="${SOURCE_DATE_EPOCH:-$(git -C "$ROOT" show -s --format=%ct HEAD)}"

case "$OUTPUT" in
  "$ROOT"/.release/*|/tmp/*) ;;
  *)
    echo "refusing output outside .release or /tmp: $OUTPUT" >&2
    exit 2
    ;;
esac

mkdir -p "$OUTPUT"
STAGE="$(mktemp -d /tmp/diylogic-universal-release.XXXXXX)"
trap 'rm -rf -- "$STAGE"' EXIT

for target in diylogic-esp32 diylogic-esp32s3; do
  target_dir="$ROOT/$target"
  manifest="$target_dir/manifest.json"
  chip_target="${target#diylogic-}"

  jq -e \
    --arg version "$VERSION" \
    --arg target "$chip_target" \
    --arg artifact "$target.bin" \
    '.firmware_version == $version and
     .firmware_family == "universal" and
     .artifact_kind == "universal" and
     .target == $target and
     .artifact == $artifact and
     (.supported_tiers | sort) == ["free", "home", "industrial"] and
     .release_channel == "stable"' \
    "$manifest" >/dev/null

  while IFS=$'\t' read -r path expected; do
    actual="$(sha256sum "$target_dir/$path" | cut -d ' ' -f 1)"
    if [[ "$actual" != "$expected" ]]; then
      echo "$target/$path: SHA-256 mismatch" >&2
      exit 1
    fi
  done < <(jq -r '.flash_parts[] | [.path, .sha256] | @tsv' "$manifest")

  package="$target-v$VERSION"
  mkdir -p "$STAGE/$package"
  cp \
    "$target_dir/bootloader.bin" \
    "$target_dir/partitions.bin" \
    "$target_dir/ota_data_initial.bin" \
    "$target_dir/$target.bin" \
    "$manifest" \
    "$STAGE/$package/"

  python3 "$ROOT/scripts/deterministic_zip.py" \
    "$STAGE/$package" \
    "$OUTPUT/$package.zip" \
    "$SOURCE_DATE_EPOCH"

  install -m 0644 \
    "$target_dir/$target.bin" \
    "$OUTPUT/$target-v$VERSION.bin"
done

(
  cd "$OUTPUT"
  sha256sum ./*.bin ./*.zip | sed 's#  \./#  #' > SHA256SUMS.txt
  sha256sum -c SHA256SUMS.txt
)

echo "release assets ready: $OUTPUT"
