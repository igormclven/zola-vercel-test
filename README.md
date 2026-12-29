# Bitácora Zola

Plantilla base para publicar un blog estático con [Zola](https://www.getzola.org/): portada, blog paginado, etiquetas, autores con biografía y despliegue documentado en Vercel.

El sitio está pensado como punto de partida reutilizable. No usa JavaScript de cliente, no carga CSS desde un CDN y no necesita Node ni npm para compilarse.

## Stack y versiones

| Pieza | Versión | Notas |
|---|---|---|
| [Zola](https://www.getzola.org/) | 0.23.6 | Generador estático y Tera 2 incluido |
| [Bulma](https://bulma.io/) | 1.0.4 | CSS local en `static/vendor/bulma/` (licencia MIT) |
| Vercel | — | Build, despliegue estático y previews con binario `musl` de Zola |

La URL canónica configurada es `https://zola-vercel-test.vercel.app`.

## Empezar en local

1. Instala Zola 0.23.6 siguiendo la [guía oficial de instalación](https://www.getzola.org/documentation/getting-started/installation/).
2. Desde la raíz del proyecto, arranca el servidor de desarrollo:

   ```bash
   zola serve
   ```

3. Abre `http://127.0.0.1:1111`.

Comandos útiles:

```bash
zola check   # comprueba la compilación y los enlaces
zola build   # genera el sitio en public/
```

`public/` se regenera en cada compilación y está ignorada por Git.

En Linux x86_64 también puedes usar el binario que descarga Vercel:

```bash
bash scripts/install-zola.sh
./zola serve
```

El script descarga el binario estático `x86_64-unknown-linux-musl`, comprueba su SHA-256 y lo extrae como `./zola` en la raíz. En macOS, Windows u otras arquitecturas usa la instalación oficial de Zola.

## Estructura del proyecto

```text
.
├── .github/
│   ├── workflows/external-links.yml  # comprobación semanal de enlaces externos
│   └── dependabot.yml                # actualización de GitHub Actions
├── content/
│   ├── _index.md                     # sección raíz (portada)
│   └── blog/
│       ├── _index.md                 # listado del blog y paginación
│       └── *.md                      # seis artículos de ejemplo
├── data/autores.toml                 # rol, iniciales y biografía por autor
├── scripts/
│   ├── install-zola.sh               # descarga verificada de Zola para Linux x86_64
│   ├── vercel-build.sh               # build de producción o preview
│   └── smoke-test.sh                 # comprobaciones sobre public/
├── static/
│   ├── css/site.css                  # estilos propios y variables de diseño
│   ├── vendor/bulma/                 # Bulma 1.0.4 y su licencia
│   └── favicon.svg
├── templates/
│   ├── base.html                     # estructura HTML común
│   ├── index.html                    # portada
│   ├── blog.html                     # listado paginado
│   ├── blog-page.html                # artículo individual
│   ├── 404.html
│   ├── partials/                     # cabecera, pie, tarjeta y paginación
│   ├── etiquetas/{list,single}.html
│   └── autores/{list,single}.html
├── .zola-version                     # versión de Zola usada por Vercel y external-links
├── .zola-version.sha256              # SHA-256 del archivo .tar.gz de esa versión
├── vercel.json
└── zola.toml
```

## Contenido y rutas

| Ruta | Qué muestra |
|---|---|
| `/` | Portada con los tres artículos más recientes y accesos a taxonomías |
| `/blog/` | Listado paginado, tres artículos por página |
| `/blog/pagina/2/` | Segunda página del listado |
| `/blog/<slug>/` | Artículo individual |
| `/etiquetas/` | Índice de etiquetas con número de artículos |
| `/etiquetas/<etiqueta>/` | Artículos de una etiqueta, paginados |
| `/autores/` | Índice de autores con su biografía |
| `/autores/<autor>/` | Perfil y publicaciones de un autor, paginados |
| `/blog/first/`, `/blog/second/` | Aliases de ejemplo hacia `bienvenida` y `estructura-del-proyecto` |
| `/404.html`, `/sitemap.xml`, `/robots.txt` | Generados por Zola |

Los posts nuevos se crean como archivos Markdown dentro de `content/blog/`:

```markdown
+++
title = "Mi nuevo artículo"
description = "Una frase breve que resume el contenido."
date = 2026-12-14
aliases = ["/blog/una-ruta-antigua/"]

[taxonomies]
etiquetas = ["zola", "contenido"]
autores = ["Equipo editorial"]
+++

Aquí empieza el artículo.
```

- El nombre del archivo define el slug y la URL.
- `description` se usa en las tarjetas, en la meta descripción y en el listado.
- `date` ordena el blog de más reciente a más antigua.
- `aliases` genera páginas de redirección de Zola para conservar URLs anteriores. Son redirecciones HTML con canonical, no respuestas HTTP 301.
- Los enlaces internos pueden escribirse como `[texto](@/blog/otro-articulo.md)`.
- Cada autor nuevo necesita una entrada en `data/autores.toml` cuya clave sea su slug. Si falta, la compilación falla al renderizar su página.

Los autores `Ana Torres` y `Luis Mendoza` son ficticios y todo el contenido de ejemplo está pensado para sustituirse.

## Taxonomías y paginación

En `zola.toml` están declaradas las dos taxonomías:

```toml
taxonomies = [
  { name = "etiquetas", paginate_by = 3, paginate_path = "pagina" },
  { name = "autores", paginate_by = 3, paginate_path = "pagina" },
]
```

`content/blog/_index.md` aplica la misma paginación al listado principal (`paginate_by = 3` y `paginate_path = "pagina"`). Con los seis artículos de ejemplo se generan dos páginas; «Equipo editorial» tiene cuatro artículos y las etiquetas `#zola` y `#plantilla` también superan los tres, así que sus páginas de término muestran paginación.

El control visual vive en `templates/partials/pagination.html` y se incluye en el blog y en las páginas de etiqueta y autor. Las páginas paginadas quedan fuera del sitemap gracias a `exclude_paginated_pages_in_sitemap = "all"`.

## Personalización

### Identidad y textos del sitio

Edita `zola.toml`:

```toml
base_url = "https://tu-dominio.example"
title = "Mi bitácora"
description = "Una descripción breve del sitio."
default_language = "es"
author = "Mi nombre"

[extra]
tagline = "Mi lema"
```

`base_url` debe ser una URL absoluta: se usa en canonical, sitemap y enlaces internos generados por Zola. Si la cambias, actualiza también la URL de ejemplo en este README; las pruebas de humo leen el valor directamente de `zola.toml`.

### Estilos

`static/css/site.css` se carga después de Bulma y define la identidad visual a partir de variables CSS en `:root`:

```css
:root {
  --bz-paper: #f4f0e6;
  --bz-surface: #fffdf8;
  --bz-accent: #0e5a68;
  --bz-accent-deep: #093d48;
  --bz-warm: #c66a1b;
  --bz-font-display: "Iowan Old Style", "Palatino Linotype", Palatino, "Book Antiqua", Georgia, serif;
}
```

Cambiar esas variables ajusta cabecera, botones, tarjetas, etiquetas y pie. No hay fuentes externas ni peticiones a CDN: las tipografías son del sistema.

Bulma 1.0.4 se sirve desde `static/vendor/bulma/bulma.min.css`, junto a su archivo `LICENSE`. Para actualizarla, sustituye ambos archivos desde el paquete oficial de npm o jsDelivr.

### Navegación y plantillas

- `templates/base.html` define `<head>`, el enlace «Saltar al contenido», la cabecera, el `<main>` y el pie.
- `templates/partials/header.html` construye la navegación y marca la sección activa con `aria-current="page"`.
- `templates/partials/post-card.html` es la tarjeta reutilizada en portada, blog y taxonomías.
- Las plantillas de `templates/etiquetas/` y `templates/autores/` reciben `terms`, `term`, `taxonomy` y `paginator` según corresponda.
- No se usan macros ni shortcodes; las piezas compartidas se incluyen con `{% include %}`.

## Despliegue en Vercel

El proyecto de Vercel no se administra desde este repositorio: la configuración vive en `vercel.json` y se aplica en el siguiente despliegue que Vercel haga desde la rama de producción.

Vercel tiene un preset integrado de Zola, pero las versiones posteriores a 0.19.2 no funcionan con él por una incompatibilidad de `glibc` en sus imágenes de compilación. Por eso la plantilla desactiva el preset y descarga el binario estático `musl`:

```json
{
  "framework": null,
  "installCommand": "bash scripts/install-zola.sh",
  "buildCommand": "bash scripts/vercel-build.sh",
  "outputDirectory": "public",
  "trailingSlash": true
}
```

- `installCommand` ejecuta `scripts/install-zola.sh`, que lee `.zola-version`, descarga la release oficial de Zola 0.23.6 para Linux x86_64, verifica `.zola-version.sha256`, extrae `zola` en la raíz y lo deja listo para el build.
- `buildCommand` ejecuta `scripts/vercel-build.sh`. En producción compila con la URL canónica de `zola.toml`; en previews usa `VERCEL_URL` como `base_url` para que los enlaces internos no apunten al sitio de producción.
- `trailingSlash: true` alinea las redirecciones de Vercel con las URLs de Zola, que terminan en `/`.

### Comprobación manual tras fusionar

`vercel.json` sobrescribe en el dashboard el framework preset, el instalador, el comando de build y el directorio de salida. No es necesario cambiar esos campos a mano. Sí conviene revisar:

1. **Root Directory**: el proyecto debe apuntar a la raíz del repositorio, no a una subcarpeta. Es un ajuste del proyecto que `vercel.json` no controla.
2. **Disparo del despliegue**: si la integración de Git está activa, fusionar en `main` inicia la producción. Si no, lanza un redeploy manual.
3. **Log de build**: debe aparecer la descarga de Zola 0.23.6, la verificación de la suma y una compilación correcta.
4. **Rutas publicadas**:
   - `/` y `/blog/` con los estilos cargados desde el propio dominio.
   - `/blog/pagina/2/`, `/etiquetas/zola/pagina/2/` y `/autores/equipo-editorial/pagina/2/`.
   - `/blog/first/` y `/blog/second/` redirigen a sus artículos nuevos.
   - Una URL inexistente devuelve la 404 personalizada.
   - `/sitemap.xml` y `/robots.txt` usan la URL absoluta.
5. **Rollback**: si algo falla, Vercel conserva el despliegue anterior; también puedes revertir el commit y volver a desplegar.

Si el proyecto pertenece a otra cuenta u equipo, la configuración versionada no requiere acceso desde la CLI: basta con que ese proyecto esté conectado al repositorio y use la raíz como directorio.

## Comprobaciones y enlaces externos

El flujo de build y despliegue lo lleva Vercel mediante `scripts/vercel-build.sh`. Antes de publicar cambios, puedes repetir las comprobaciones en local:

1. Instala Zola con `bash scripts/install-zola.sh` y comprueba que la versión coincide con `.zola-version`.
2. Ejecuta `./zola check --skip-external-links` para validar la compilación y los enlaces internos.
3. Ejecuta `./zola build`.
4. Ejecuta `bash scripts/smoke-test.sh`, que verifica rutas, aliases, canonical, paginación, sitemap, robots y 404, y que no queden restos del contenido antiguo ni del CDN.

Los enlaces externos se comprueban por separado en `.github/workflows/external-links.yml` cada lunes y mediante ejecución manual, para que la caída de un sitio de terceros no bloquee los despliegues.

Dependabot actualiza únicamente las GitHub Actions. Zola y Bulma se actualizan a mano porque el binario y el CSS están fijados en el repositorio.

## Actualizar versiones

### Zola

1. Elige la nueva versión, por ejemplo `0.24.0`, y actualiza `.zola-version`.
2. Obtén el SHA-256 del archivo `zola-v<versión>-x86_64-unknown-linux-musl.tar.gz` de la release oficial y pégalo en `.zola-version.sha256`:

   ```bash
   version="0.24.0"
   curl -fsSL "https://github.com/getzola/zola/releases/download/v${version}/zola-v${version}-x86_64-unknown-linux-musl.tar.gz" | sha256sum
   ```

3. Ejecuta `bash scripts/install-zola.sh`, `./zola check`, `./zola build` y `bash scripts/smoke-test.sh`.
4. Revisa las migraciones que indique el changelog de Zola y actualiza las menciones de versión en este README y en los artículos de ejemplo.

### Bulma

1. Descarga `css/bulma.min.css` y `LICENSE` de la versión deseada desde [npm](https://www.npmjs.com/package/bulma) o jsDelivr.
2. Sustituye `static/vendor/bulma/bulma.min.css` y `static/vendor/bulma/LICENSE`.
3. Revisa la guía de migración de Bulma, recompila y actualiza las menciones de versión en este README y en los artículos de ejemplo.

### GitHub Actions

Dependabot abre un pull request mensual con las acciones actualizadas. Si prefieres hacerlo a mano, actualiza el SHA fijado y el comentario de versión en `.github/workflows/external-links.yml`.

## Alcance

Incluido:

- Portada, blog paginado, etiquetas, autores y páginas de término.
- Metadatos básicos (`title`, `description`, `canonical`), sitemap, `robots.txt` y 404 con `noindex`.
- Diseño responsive y accesible, sin JavaScript de cliente.
- Configuración de Vercel y comprobación semanal de enlaces externos.

No incluido de forma deliberada:

- Búsqueda, tema claro/oscuro, feeds Atom/RSS, Open Graph, artículos relacionados, resaltado de código, comentarios, analítica o soporte multiidioma.
- Sass, npm o cualquier cadena de compilación de frontend.
- Gestión del proyecto de Vercel desde la CLI.

## Licencia

Este repositorio no incluye un archivo `LICENSE`; antes de reutilizarlo o hacerlo público, añade la licencia que corresponda. Bulma conserva su propia licencia MIT en `static/vendor/bulma/LICENSE`.
