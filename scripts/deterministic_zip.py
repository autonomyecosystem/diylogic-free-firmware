#!/usr/bin/env python3
"""Create a deterministic ZIP containing one release package directory."""

from __future__ import annotations

import calendar
from pathlib import Path
import sys
import time
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo


ZIP_MIN_EPOCH = calendar.timegm((1980, 1, 1, 0, 0, 0))


def main() -> int:
    if len(sys.argv) != 4:
        print("usage: deterministic_zip.py SOURCE_DIR OUTPUT.zip EPOCH", file=sys.stderr)
        return 2

    source = Path(sys.argv[1]).resolve()
    output = Path(sys.argv[2]).resolve()
    epoch = max(int(sys.argv[3]), ZIP_MIN_EPOCH)
    timestamp = time.gmtime(epoch)[:6]

    if not source.is_dir():
        print(f"source directory not found: {source}", file=sys.stderr)
        return 2

    output.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(output, "w", compression=ZIP_DEFLATED, compresslevel=9) as archive:
        for path in sorted(source.rglob("*")):
            if path.is_symlink() or not path.is_file():
                print(f"unsupported release entry: {path}", file=sys.stderr)
                return 1

            name = path.relative_to(source.parent).as_posix()
            info = ZipInfo(name, date_time=timestamp)
            info.compress_type = ZIP_DEFLATED
            info.create_system = 3
            info.external_attr = 0o100644 << 16
            archive.writestr(
                info,
                path.read_bytes(),
                compress_type=ZIP_DEFLATED,
                compresslevel=9,
            )

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
