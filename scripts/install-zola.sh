#!/usr/bin/env bash
set -euo pipefail

# Instala el binario Linux x86_64 (musl) que usan Vercel y GitHub Actions.
# En macOS u otras arquitecturas, instala Zola con el método oficial:
# https://www.getzola.org/documentation/getting-started/installation/

if [[ "$(uname -s)" != "Linux" || "$(uname -m)" != "x86_64" ]]; then
  echo "Este script solo instala el binario Linux x86_64 (musl)." >&2
  exit 1
fi

version="$(tr -d '[:space:]' < .zola-version)"
checksum="$(awk 'NR == 1 { print $1 }' .zola-version.sha256)"
target="x86_64-unknown-linux-musl"
archive="zola-v${version}-${target}.tar.gz"
url="https://github.com/getzola/zola/releases/download/v${version}/${archive}"

tmpdir="$(mktemp -d)"
trap 'rm -rf "${tmpdir}"' EXIT

echo "Descargando Zola ${version} (${target})..."
curl -fsSL "${url}" -o "${tmpdir}/${archive}"

echo "${checksum}  ${tmpdir}/${archive}" | sha256sum -c -

tar -xzf "${tmpdir}/${archive}" -C . zola
./zola --version
