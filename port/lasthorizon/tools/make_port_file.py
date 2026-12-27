#!/usr/bin/env python3
"""Make lasthorizon.port from your own Last Horizon APK (v1.2.0, arm64-v8a). Run on a PC with Python 3:

    python make_port_file.py <LastHorizon.apk> [split_config.arm64_v8a.apk]

Writes lasthorizon.port into the port folder, with the screen set to landscape.
"""
import re, sys, zipfile
from pathlib import Path

LIBS = ("lib/arm64-v8a/libyoyo.so", "lib/arm64-v8a/libc++_shared.so")
ORIENT = {"OrientLandscape": -1, "OrientPortrait": 0, "OrientLandscapeFlipped": -1, "OrientPortraitFlipped": 0}


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    files = {}
    for apk in sys.argv[1:]:
        with zipfile.ZipFile(apk) as z:
            for i in z.infolist():
                if not i.is_dir() and (i.filename.startswith("assets/") or i.filename in LIBS):
                    files.setdefault(i.filename, z.read(i))
    for need in ("assets/game.droid", "assets/options.ini") + LIBS:
        if need not in files:
            sys.exit(f"{need} is not in the APK(s) you gave. Use version 1.2.0 for arm64-v8a.")
    ini = files["assets/options.ini"].decode("utf-8")
    for key, value in ORIENT.items():
        ini, n = re.subn(rf"(?m)^{key}=[^\r\n]*", f"{key}={value}", ini)
        if not n:
            sys.exit(f"{key} is missing from assets/options.ini. Is this version 1.2.0?")
    files["assets/options.ini"] = ini.encode("utf-8")
    out = Path(__file__).resolve().parent.parent / "lasthorizon.port"
    with zipfile.ZipFile(out, "w", zipfile.ZIP_STORED) as z:
        for name in sorted(files):
            z.writestr(zipfile.ZipInfo(name), files[name])
    print("Wrote", out)


main()
