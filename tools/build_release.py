#!/usr/bin/env python3
"""Makes the zip for mod.io.

    python3 tools/build_release.py --email you@example.com [--out folder]

Only what the plugin runs on goes in: main.lua, plugin.json, src/ and resources/. The manifest in the zip gets the
contact address (it is public) and prettyui's mod.io id instead of the local folder name. The working copy keeps neither.
"""
import argparse, json, pathlib, re, zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
MODIO = {"prettyui": 6398181}

args = argparse.ArgumentParser()
args.add_argument("--email", required=True, help="public contact address, best not your personal one")
args.add_argument("--out", default=".", help="where the zip goes")
args = args.parse_args()
if not re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", args.email):
    raise SystemExit("That does not look like an email address: " + args.email)

manifest = json.loads((ROOT / "plugin.json").read_text())
manifest["contactEmailAddress"] = args.email
manifest["requiredDependencies"] = {name: MODIO[name] for name in manifest["requiredDependencies"]}

files = [ROOT / "main.lua"] + sorted((ROOT / "src").rglob("*.lua")) + sorted((ROOT / "resources").rglob("*.png"))
out = pathlib.Path(args.out) / ("jaca-%s.zip" % manifest["version"].replace(".", "-"))
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("plugin.json", json.dumps(manifest, indent=4) + "\n")
    for f in files:
        z.write(f, f.relative_to(ROOT).as_posix())
print("%s: %d files, %d KB" % (out, len(files) + 1, out.stat().st_size // 1024))
