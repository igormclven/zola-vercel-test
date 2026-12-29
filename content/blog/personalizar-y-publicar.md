+++
title = "Personalizar la identidad y publicar en Vercel"
description = "Qué archivos cambian la identidad visual y cómo se construye el sitio en Vercel con una versión fijada de Zola."
date = 2026-12-05

[taxonomies]
etiquetas = ["plantilla", "publicacion", "vercel"]
autores = ["Equipo editorial"]
+++

Bitácora Zola está pensada para adaptarse sin reescribir el proyecto. La
identidad textual se concentra en `zola.toml`; la visual, en
`static/css/site.css` y en el favicon.

## Identidad y estilo

En `zola.toml` puedes cambiar el título, la descripción, el idioma y el lema:

```toml
title = "Mi bitácora"
description = "Una descripción breve del sitio."
default_language = "es"

[extra]
tagline = "Mi lema"
```

Los colores, las tipografías del sistema, los radios y las sombras están
definidos como variables CSS al principio de `static/css/site.css`. Modificar
esas variables actualiza la cabecera, los botones, las tarjetas, el pie y el
resto de componentes sin tocar las plantillas.

Bulma 1.0.4 se sirve desde `static/vendor/bulma/`. No hay peticiones a CDN ni
dependencias de npm en tiempo de compilación.

## Publicar en Vercel

Vercel incluye un preset de Zola, pero las versiones posteriores a 0.19.2
necesitan una biblioteca del sistema que no está disponible en sus imágenes de
compilación. Por eso la plantilla descarga el binario estático
`x86_64-unknown-linux-musl` de Zola 0.23.6 y verifica su suma SHA-256 antes de
compilar.

`vercel.json` desactiva el preset y define el proceso:

```json
{
  "framework": null,
  "installCommand": "bash scripts/install-zola.sh",
  "buildCommand": "bash scripts/vercel-build.sh",
  "outputDirectory": "public",
  "trailingSlash": true
}
```

En producción se usa la URL canónica de `zola.toml`. En las vistas previas,
`scripts/vercel-build.sh` sustituye la URL base por la del despliegue para que
los enlaces internos no salgan del entorno de prueba.

## Antes de publicar

Ejecuta las mismas comprobaciones que la integración continua:

```bash
zola check
zola build
```

Si todo pasa, `public/` contiene el sitio completo. La carpeta se regenera en
cada compilación y no debe subirse al repositorio.
