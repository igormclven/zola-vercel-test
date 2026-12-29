#!/usr/bin/env bash
set -euo pipefail

site="public"
canonical="$(sed -n 's/^base_url = "\(.*\)"$/\1/p' zola.toml | head -n 1)"
canonical="${canonical%/}"
fallos=0

if [[ -z "${canonical}" ]]; then
  echo "FALLO: no se pudo leer base_url de zola.toml" >&2
  exit 1
fi

check_file() {
  if [[ ! -f "$1" ]]; then
    echo "FALLO: falta $1" >&2
    fallos=$((fallos + 1))
  fi
}

check_contains() {
  if ! grep -Fq -- "$2" "$1"; then
    echo "FALLO: $1 no contiene «$2»" >&2
    fallos=$((fallos + 1))
  fi
}

check_not_contains() {
  if grep -Fq -- "$2" "$1"; then
    echo "FALLO: $1 contiene algo no esperado: «$2»" >&2
    fallos=$((fallos + 1))
  fi
}

for archivo in \
  index.html \
  404.html \
  sitemap.xml \
  robots.txt \
  favicon.svg \
  css/site.css \
  vendor/bulma/bulma.min.css \
  blog/index.html \
  blog/pagina/2/index.html \
  blog/bienvenida/index.html \
  blog/estructura-del-proyecto/index.html \
  blog/escribir-un-articulo/index.html \
  blog/etiquetas-y-autores/index.html \
  blog/paginar-el-blog/index.html \
  blog/personalizar-y-publicar/index.html \
  blog/first/index.html \
  blog/second/index.html \
  etiquetas/index.html \
  etiquetas/zola/index.html \
  etiquetas/zola/pagina/2/index.html \
  etiquetas/plantilla/pagina/2/index.html \
  autores/index.html \
  autores/equipo-editorial/index.html \
  autores/equipo-editorial/pagina/2/index.html; do
  check_file "${site}/${archivo}"
done

check_contains "${site}/index.html" '<html lang="es">'
check_contains "${site}/index.html" "<link rel=\"canonical\" href=\"${canonical}/\">"
check_contains "${site}/index.html" "Bitácora Zola"
check_not_contains "${site}/index.html" "cdn.jsdelivr.net"
check_not_contains "${site}/index.html" "Pruebas ACM"
check_not_contains "${site}/index.html" "<script"

check_contains "${site}/blog/index.html" 'rel="next"'
check_contains "${site}/blog/index.html" 'Página 1 de 2'
check_contains "${site}/blog/pagina/2/index.html" 'rel="prev"'
check_contains "${site}/blog/pagina/2/index.html" "<link rel=\"canonical\" href=\"${canonical}/blog/pagina/2/\">"

check_contains "${site}/blog/first/index.html" "/blog/bienvenida/"
check_contains "${site}/blog/second/index.html" "/blog/estructura-del-proyecto/"

check_contains "${site}/etiquetas/index.html" "#zola"
check_contains "${site}/etiquetas/zola/pagina/2/index.html" 'Página 2 de 2'
check_contains "${site}/autores/index.html" "Equipo editorial"
check_contains "${site}/autores/index.html" "Ana Torres"
check_contains "${site}/autores/index.html" "Luis Mendoza"
check_contains "${site}/autores/equipo-editorial/pagina/2/index.html" 'rel="prev"'

check_contains "${site}/404.html" 'name="robots" content="noindex"'
check_not_contains "${site}/404.html" 'rel="canonical"'

check_contains "${site}/sitemap.xml" "<loc>${canonical}/blog/bienvenida/</loc>"
check_not_contains "${site}/sitemap.xml" "/pagina/"
check_not_contains "${site}/sitemap.xml" "<loc>/"
check_contains "${site}/robots.txt" "Sitemap: ${canonical}/sitemap.xml"

if grep -R -Fq -- "My first blog post" "${site}"; then
  echo "FALLO: queda contenido de ejemplo antiguo en ${site}" >&2
  fallos=$((fallos + 1))
fi

if (( fallos > 0 )); then
  echo "Pruebas de humo: ${fallos} fallo(s)." >&2
  exit 1
fi

echo "Pruebas de humo: todo correcto."
