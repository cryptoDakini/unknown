#!/usr/bin/env python3
"""Apply the reproducible CryptoDakini rebrand to the pinned SideStore tree."""
import plistlib
import sys
from pathlib import Path

OLD_ID = "com.SideStore.SideStore"
NEW_ID = "net.cryptodakini.DakiniStore"
OLD_GROUP = "group.com.SideStore.SideStore"
NEW_GROUP = "group.net.cryptodakini.DakiniStore"
TEXT = {".swift", ".plist", ".entitlements", ".xcconfig", ".pbxproj", ".strings", ".json", ".xml", ".sh", ".md", ".txt", ".h", ".m", ".mm", ".c", ".cpp"}

root = Path(sys.argv[1]).resolve()
required = [root / "Makefile", root / "Build.xcconfig", root / "AltStore/Info.plist", root / "AltStore/Resources/ReleaseEntitlements.plist"]
missing = [str(p) for p in required if not p.is_file()]
if missing:
    raise SystemExit("Not a SideStore source tree: " + ", ".join(missing))

changed = 0
for p in root.rglob("*"):
    if not p.is_file() or ".git" in p.parts or (p.suffix.lower() not in TEXT and p.name != "Makefile"):
        continue
    try:
        old = p.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    new = old.replace(OLD_GROUP, NEW_GROUP).replace(OLD_ID, NEW_ID)
    new = new.replace("ORG_IDENTIFIER=com.SideStore", "ORG_IDENTIFIER=net.cryptodakini")
    new = new.replace("ORG_IDENTIFIER = com.SideStore", "ORG_IDENTIFIER = net.cryptodakini")
    new = new.replace("$(ORG_IDENTIFIER).SideStore", "$(ORG_IDENTIFIER).DakiniStore")
    if new != old:
        p.write_text(new, encoding="utf-8", newline="")
        changed += 1

info_path = root / "AltStore/Info.plist"
with info_path.open("rb") as f:
    info = plistlib.load(f)
info["CFBundleDisplayName"] = "DakiniStore"
info["CFBundleName"] = "DakiniStore"
anisette_url = info.get("ALTAnisetteURL", "")
if anisette_url != "https://ani.sidestore.io":
    raise SystemExit(f"Unexpected upstream Anisette default: {anisette_url!r}; review before changing it")
info["NSLocalNetworkUsageDescription"] = "DakiniStore uses your local network for device pairing and on-device app refresh."
info_path.write_bytes(plistlib.dumps(info, fmt=plistlib.FMT_XML, sort_keys=False))

with (root / "AltStore/Resources/ReleaseEntitlements.plist").open("rb") as f:
    entitlements = plistlib.load(f)
if NEW_GROUP not in entitlements.get("com.apple.security.application-groups", []):
    raise SystemExit("CryptoDakini application group missing from release entitlements")
if "ORG_IDENTIFIER=net.cryptodakini" not in (root / "Makefile").read_text():
    raise SystemExit("Makefile bundle prefix patch failed")
if "$(ORG_IDENTIFIER).DakiniStore" not in (root / "Build.xcconfig").read_text():
    raise SystemExit("Build.xcconfig bundle name patch failed")
print(f"DakiniStore branding applied to {changed} upstream text files")
print(f"Bundle ID: {NEW_ID}; app group: {NEW_GROUP}; upstream Anisette default preserved: {anisette_url}")
