#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PLUG="$ROOT/plugin/rcvda-vcse-sector"
SSH_ID="user@ssh.example.com"

VER="$(sed -nE "s/.*RCVDA_VCSE_SECTOR_VER', '([0-9.]+)'.*/\1/p" "$PLUG/rcvda-vcse-sector.php")"
[ -n "$VER" ] || { echo "ERROR: could not read RCVDA_VCSE_SECTOR_VER from the plugin php"; exit 1; }
MSG="${1:-release v$VER}"

cd "$ROOT"
git add -A
git diff --cached --quiet || git commit -m "$MSG"
git pull --rebase origin main
git push origin main
if git rev-parse "v$VER" >/dev/null 2>&1; then
  echo "tag v$VER already exists, not re-tagging"
else
  git tag "v$VER"
  git push origin "v$VER"
fi

"$ROOT/build/build.sh"

ZIP="$ROOT/dist/rcvda-vcse-sector.zip"
[ -f "$ZIP" ] || { echo "ERROR: $ZIP not built"; exit 1; }
scp -O "$ZIP" "$SSH_ID:/tmp/rcvda-vcse-sector.zip"
ssh "$SSH_ID" 'PD="$(wp --skip-plugins=jetpack --skip-themes eval "echo WP_PLUGIN_DIR;" 2>/dev/null)"; cd "$PD" && unzip -oq /tmp/rcvda-vcse-sector.zip && cd rcvda-vcse-sector && find . -type d -exec chmod 755 {} + && find . -type f -exec chmod 644 {} + && wp --skip-plugins=jetpack --skip-themes cache flush'

echo "Deployed v$VER to the live site."
