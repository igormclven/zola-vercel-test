#!/usr/bin/env bash
set -euo pipefail

# En producción se usa la URL canónica de zola.toml. En previews se usa la URL
# del despliegue para que los enlaces internos no apunten a producción.
if [[ "${VERCEL_ENV:-}" == "preview" && -n "${VERCEL_URL:-}" ]]; then
  echo "Compilando preview con base_url=https://${VERCEL_URL}"
  ./zola build --base-url "https://${VERCEL_URL}"
else
  ./zola build
fi
