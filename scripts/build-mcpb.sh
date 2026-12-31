#!/usr/bin/env bash
#
# Build the MCPB bundle of solomd-mcp for a published release, and a variant
# for Smithery.
#
#   scripts/build-mcpb.sh <X.Y.Z>
#
# Produces dist/solomd-mcp-<ver>.mcpb (upload to the GitHub release; it is what
# server.json registers in the official MCP Registry) and
# dist/solomd-mcp-<ver>-smithery.mcpb (publish with
# `npx @smithery/cli mcp publish <file> -n lixd220/solomd`).
#
# Contents:
#   server/solomd-mcp        macOS universal, built here from mcp-server/,
#                            signed with the Developer ID and notarized.
#                            The sidecar inside SoloMD.app can't be reused:
#                            it dies with SIGTRAP outside the app bundle.
#   server/solomd-mcp.exe    Windows x64, from the release's solomd-mcp-win-x64.zip
#   server/solomd-mcp-linux  Linux x64, from the release's solomd-mcp-linux-x64.tar.gz
#
# Cross-host support: on macOS the script builds, signs and notarizes the macOS
# binary itself as above. On Windows (Git Bash) / Linux it builds the host
# binary with cargo instead, fetches the other-platform binaries from the
# release, and extracts the signed macOS binary from the upstream .mcpb when
# that asset exists.
#
# The tool list in manifest.json is regenerated from a live `tools/list`, so it
# can't drift from the binary. Smithery additionally requires every tool to carry
# its inputSchema (it rejects the plain MCPB manifest with 400 "expected object,
# received undefined", once per tool), so that goes only into the -smithery copy.
#
# Requires: cargo with aarch64/x86_64-apple-darwin targets (macOS), gh or
# python3 (asset download), python3, and the Apple signing/notary credentials
# used by build-mac.sh (.env.local) on macOS.

set -euo pipefail
cd "$(dirname "$0")/.."

VER="${1:?usage: $0 <X.Y.Z>}"
TAG="v$VER"
REPO="${REPO:-zhitongblog/solomd}"
# Where the signed macOS binary is taken from when not building on macOS.
MAC_REPO="${MAC_REPO:-zhitongblog/solomd}"
OUT="$PWD/dist"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$OUT"

HOST="$(uname -s 2>/dev/null || echo unknown)"
case "$HOST" in
  MINGW*|MSYS*|CYGWIN*) HOST_KIND=windows ;;
  Darwin) HOST_KIND=macos ;;
  Linux) HOST_KIND=linux ;;
  *) HOST_KIND=other ;;
esac

# Native Windows python cannot read MSYS paths like /tmp/... or /d/...: convert
# paths passed to python helpers when running under Git Bash.
winpath() {
  if [ "$HOST_KIND" = windows ]; then cygpath -m "$1"; else printf '%s' "$1"; fi
}

sha256_of() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1" | cut -d' ' -f1
  elif command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -d' ' -f1
  else
    python3 - <<'PY' "$(winpath "$1")"
import hashlib, sys
print(hashlib.sha256(open(sys.argv[1], 'rb').read()).hexdigest())
PY
  fi
}

download_asset() { # <repo> <asset-name> <dest-dir>
  local repo="$1" name="$2" dest="$3"
  mkdir -p "$dest"
  if command -v gh >/dev/null 2>&1; then
    gh release download "$TAG" -R "$repo" -D "$dest" --clobber -p "$name"
  else
    python3 - "$TAG" "$repo" "$name" "$(winpath "$dest")" <<'PY'
import os, sys, urllib.request
tag, repo, name, dest = sys.argv[1:5]
url = f"https://github.com/{repo}/releases/download/{tag}/{name}"
os.makedirs(dest, exist_ok=True)
urllib.request.urlretrieve(url, os.path.join(dest, name))
PY
  fi
}

make_zip() { # <base-dir> <out-zip> ; mirrors `zip -qr -X manifest.json icon.png server`
  local base="$1" out="$2"
  if command -v zip >/dev/null 2>&1; then
    rm -f "$out"
    ( cd "$base" && zip -qr -X "$out" manifest.json icon.png server )
  else
    python3 - "$(winpath "$base")" "$(winpath "$out")" <<'PY'
import os, stat, sys, zipfile
base, out = sys.argv[1:3]
if os.path.exists(out):
    os.remove(out)
files = ['manifest.json', 'icon.png']
for name in sorted(os.listdir(os.path.join(base, 'server'))) if os.path.isdir(os.path.join(base, 'server')) else []:
    files.append('server/' + name)
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for rel in files:
        p = os.path.join(base, *rel.split('/'))
        if not os.path.isfile(p):
            continue
        st = os.stat(p)
        zi = zipfile.ZipInfo(rel, date_time=(2026, 1, 1, 0, 0, 0))
        zi.compress_type = zipfile.ZIP_DEFLATED
        mode = 0o755 if rel.startswith('server/') else 0o644
        zi.external_attr = (stat.S_IFREG | mode) << 16
        zi.create_system = 3
        with open(p, 'rb') as f:
            z.writestr(zi, f.read())
PY
  fi
}

if [ "$HOST_KIND" = macos ]; then
  if [ -f .env.local ]; then
    set -a
    # shellcheck disable=SC1091
    source .env.local
    set +a
  fi
  : "${APPLE_SIGNING_IDENTITY:?Set APPLE_SIGNING_IDENTITY}"
  # shellcheck disable=SC1091
  source scripts/lib/asc-auth.sh
  asc_resolve_auth

  echo "==> Building solomd-mcp (macOS universal)"
  ( cd mcp-server
    cargo build --release --target aarch64-apple-darwin >/dev/null
    cargo build --release --target x86_64-apple-darwin >/dev/null )
  mkdir -p "$WORK/b/server"
  lipo -create \
    mcp-server/target/aarch64-apple-darwin/release/solomd-mcp \
    mcp-server/target/x86_64-apple-darwin/release/solomd-mcp \
    -output "$WORK/b/server/solomd-mcp"

  echo "==> Signing and notarizing"
  codesign --force --options runtime --timestamp \
    --sign "$APPLE_SIGNING_IDENTITY" "$WORK/b/server/solomd-mcp"
  ditto -c -k "$WORK/b/server/solomd-mcp" "$WORK/notarize.zip"
  xcrun notarytool submit "$WORK/notarize.zip" "${ASC_NOTARY_AUTH[@]}" --no-s3-acceleration --wait \
    | tee "$WORK/notary.log" | grep -E "status:|id:" | tail -2
  grep -q "status: Accepted" "$WORK/notary.log" || { echo "notarization not accepted" >&2; exit 1; }

  echo "==> Fetching Windows and Linux binaries from $TAG"
  for i in 1 2 3 4 5; do
    download_asset "$REPO" solomd-mcp-win-x64.zip "$WORK/dl"
    download_asset "$REPO" solomd-mcp-linux-x64.tar.gz "$WORK/dl"
    break
  done
  ( cd "$WORK/dl" && unzip -oq solomd-mcp-win-x64.zip && tar xzf solomd-mcp-linux-x64.tar.gz )
  cp "$(find "$WORK/dl" -name 'solomd-mcp.exe' | head -1)" "$WORK/b/server/solomd-mcp.exe"
  cp "$(find "$WORK/dl" -type f -name 'solomd-mcp' | head -1)" "$WORK/b/server/solomd-mcp-linux"
else
  echo "==> Building solomd-mcp for host ($HOST)"
  ( cd mcp-server && cargo build --release )
  mkdir -p "$WORK/b/server"
  case "$HOST_KIND" in
    windows)
      cp mcp-server/target/release/solomd-mcp.exe "$WORK/b/server/solomd-mcp.exe"
      ;;
    linux)
      cp mcp-server/target/release/solomd-mcp "$WORK/b/server/solomd-mcp-linux"
      ;;
    *)
      echo "unsupported host: $HOST" >&2
      exit 1
      ;;
  esac

  echo "==> Fetching cross-platform binaries from $TAG"
  mkdir -p "$WORK/dl"
  if [ "$HOST_KIND" = windows ]; then
    download_asset "$REPO" solomd-mcp-linux-x64.tar.gz "$WORK/dl"
    ( cd "$WORK/dl" && tar xzf solomd-mcp-linux-x64.tar.gz )
    cp "$(find "$WORK/dl" -type f -name 'solomd-mcp' | head -1)" "$WORK/b/server/solomd-mcp-linux"
  else
    download_asset "$REPO" solomd-mcp-win-x64.zip "$WORK/dl"
    ( cd "$WORK/dl" && unzip -oq solomd-mcp-win-x64.zip )
    cp "$(find "$WORK/dl" -name 'solomd-mcp.exe' | head -1)" "$WORK/b/server/solomd-mcp.exe"
  fi

  # macOS universal binary: reuse the signed one from the upstream .mcpb when
  # the release has it (the fork does not ship its own macOS build).
  echo "==> Fetching macOS binary from $MAC_REPO $TAG .mcpb"
  if download_asset "$MAC_REPO" "solomd-mcp-$VER.mcpb" "$WORK/mac"; then
    mkdir -p "$WORK/mac/x"
    if ( cd "$WORK/mac/x" && unzip -oq "../solomd-mcp-$VER.mcpb" 'server/solomd-mcp' ); then
      # Use python for the copy: Git Bash cp can rewrite a bare `solomd-mcp`
      # destination onto the existing `solomd-mcp.exe`.
      python3 - "$(winpath "$WORK/mac/x/server/solomd-mcp")" "$(winpath "$WORK/b/server")" <<'PY'
import os, shutil, sys
src, dest_dir = sys.argv[1:3]
shutil.copyfile(src, os.path.join(dest_dir, 'solomd-mcp'))
PY
      chmod +x "$WORK/b/server/solomd-mcp"
    else
      echo "warning: upstream .mcpb has no macOS binary; bundle will be win32/linux only" >&2
    fi
  else
    echo "warning: no upstream .mcpb for $TAG; bundle will be win32/linux only" >&2
  fi
fi

chmod +x "$WORK/b/server/solomd-mcp" 2>/dev/null || true
chmod +x "$WORK/b/server/solomd-mcp-linux" 2>/dev/null || true
if command -v file >/dev/null 2>&1; then
  [ -f "$WORK/b/server/solomd-mcp.exe" ] && { file "$WORK/b/server/solomd-mcp.exe" | grep -q "x86-64" || { echo "Windows binary is not x86-64" >&2; exit 1; }; }
  [ -f "$WORK/b/server/solomd-mcp-linux" ] && { file "$WORK/b/server/solomd-mcp-linux" | grep -q "x86-64" || { echo "Linux binary is not x86-64" >&2; exit 1; }; }
fi

cp app/src-tauri/icons/128x128.png "$WORK/b/icon.png"

echo "==> Writing manifests from a live tools/list"
mkdir -p "$WORK/ws"
case "$HOST_KIND" in
  windows) PROBE_BIN="$WORK/b/server/solomd-mcp.exe" ;;
  linux) PROBE_BIN="$WORK/b/server/solomd-mcp-linux" ;;
  *) PROBE_BIN="$WORK/b/server/solomd-mcp" ;;
esac
VER="$VER" WORK_DIR="$(winpath "$WORK")" PROBE_BIN="$(winpath "$PROBE_BIN")" python3 - <<'PY'
import json, os, subprocess, sys
work = os.environ["WORK_DIR"]
probe = os.environ["PROBE_BIN"]
# Run it the way the bundle runs: outside any source checkout and without
# SOLOMD_EXPORT_SCRIPT, so export_note (Node + the repo's export script)
# is left out exactly as it is for people who install the .mcpb.
env = {k: v for k, v in os.environ.items() if k != "SOLOMD_EXPORT_SCRIPT"}
p = subprocess.Popen([probe, "--workspace", os.path.join(work, "ws")], cwd=work, env=env,
                     stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
def call(o):
    p.stdin.write(json.dumps(o) + "\n"); p.stdin.flush()
    if "id" in o:
        return json.loads(p.stdout.readline())
call({"jsonrpc": "2.0", "id": 1, "method": "initialize",
      "params": {"protocolVersion": "2025-06-18", "capabilities": {}, "clientInfo": {"name": "build-mcpb", "version": "1"}}})
call({"jsonrpc": "2.0", "method": "notifications/initialized"})
tools = call({"jsonrpc": "2.0", "id": 2, "method": "tools/list"})["result"]["tools"]
# Keep stdin open until we are done reading: solomd-mcp hangs if several
# requests arrive and stdin closes immediately.
p.kill()
m = json.load(open("mcp-server/mcpb/manifest.json", encoding="utf-8"))
m["version"] = os.environ["VER"]
m["tools"] = [{"name": t["name"], "description": t.get("description", "")} for t in tools]
with open("mcp-server/mcpb/manifest.json", "w", encoding="utf-8", newline="\n") as f:
    json.dump(m, f, indent=2, ensure_ascii=False)
    f.write("\n")
with open(os.path.join(work, "b", "manifest.json"), "w", encoding="utf-8", newline="\n") as f:
    json.dump(m, f, indent=2, ensure_ascii=False)
ms = json.loads(json.dumps(m))
by = {t["name"]: t for t in tools}
for t in ms["tools"]:
    t["inputSchema"] = by[t["name"]]["inputSchema"]
os.makedirs(os.path.join(work, "s"), exist_ok=True)
with open(os.path.join(work, "s", "manifest.json"), "w", encoding="utf-8", newline="\n") as f:
    json.dump(ms, f, indent=2, ensure_ascii=False)
print(f"   {len(tools)} tools")
PY

BUNDLE="$OUT/solomd-mcp-$VER.mcpb"
SMITHERY="$OUT/solomd-mcp-$VER-smithery.mcpb"
make_zip "$WORK/b" "$BUNDLE"
if command -v zip >/dev/null 2>&1; then
  cp -R "$WORK/b/server" "$WORK/b/icon.png" "$WORK/s/"
else
  python3 - "$(winpath "$WORK/b/server")" "$(winpath "$WORK/b/icon.png")" "$(winpath "$WORK/s")" <<'PY'
import os, shutil, sys
srv, icon, dst = sys.argv[1:4]
shutil.copytree(srv, os.path.join(dst, 'server'), dirs_exist_ok=True)
shutil.copyfile(icon, os.path.join(dst, 'icon.png'))
PY
fi
make_zip "$WORK/s" "$SMITHERY"

echo "==> $BUNDLE ($(wc -c < "$BUNDLE" | tr -d ' ') bytes, sha256 $(sha256_of "$BUNDLE"))"
echo "==> $SMITHERY"
echo "Next: upload the .mcpb to $TAG, then update server.json (version, identifier, fileSha256) and"
echo "      mcp-publisher publish; and npx @smithery/cli mcp publish $SMITHERY -n lixd220/solomd"
