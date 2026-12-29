+++
title = "Cómo se organiza la plantilla"
description = "Recorrido por las carpetas y archivos principales de Bitácora Zola."
date = 2026-12-17
aliases = ["/blog/second/"]

[taxonomies]
etiquetas = ["zola", "plantilla", "contenido"]
autores = ["Ana Torres"]
+++

La plantilla sigue la estructura habitual de un proyecto de Zola, con algunas
carpetas adicionales para separar datos, estilos y automatizaciones.

```text
.
├── content/              # Artículos y secciones en Markdown
├── data/                 # Biografías de autores en TOML
├── scripts/              # Instalación de Zola y comprobaciones
├── static/               # CSS, fuentes propias e iconos
├── templates/            # Plantillas Tera
├── zola.toml             # Configuración del sitio
└── vercel.json           # Configuración de despliegue
```

## `content/`

Aquí vive el contenido. `content/_index.md` representa la portada y
`content/blog/_index.md` define el listado del blog: su plantilla, el orden y
la paginación. Cada archivo `.md` dentro de `content/blog/` es un artículo.

El nombre del archivo determina su URL. Por ejemplo,
`content/blog/escribir-un-articulo.md` se publica en
`/blog/escribir-un-articulo/`.

## `templates/`

Las plantillas usan Tera, el motor incluido en Zola. `base.html` contiene la
estructura HTML compartida; el resto de plantillas la extiende y rellena sus
bloques. Las piezas repetidas —cabecera, pie, tarjetas de artículo y
paginación— viven en `templates/partials/`.

## `static/` y `data/`

Todo lo que hay en `static/` se copia tal cual a `public/`. Aquí están Bulma
1.0.4, los estilos propios y el favicon. En `data/autores.toml` se guardan los
roles, las iniciales y las biografías que acompañan a cada autor.

## Configuración y despliegue

`zola.toml` reúne la identidad del sitio, las taxonomías y las opciones de
generación. `vercel.json` y los scripts asociados indican cómo descargar Zola
0.23.6 y construir el sitio en Vercel sin depender de su preset integrado.

Con esta separación, cambiar el aspecto no obliga a tocar el contenido, y
añadir un artículo no requiere editar plantillas.
