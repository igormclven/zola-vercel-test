+++
title = "Paginación en el blog"
description = "Dónde se configura la paginación, cómo se construyen sus URLs y cómo se reutiliza el control en varias plantillas."
date = 2026-12-08

[taxonomies]
etiquetas = ["zola", "plantilla"]
autores = ["Equipo editorial", "Ana Torres"]
+++

La paginación se activa con dos claves en el front matter de una sección o en la
configuración de una taxonomía: `paginate_by` y `paginate_path`.

En `content/blog/_index.md` encontrarás:

```toml
paginate_by = 3
paginate_path = "pagina"
```

Con seis artículos de ejemplo, el blog genera dos páginas:

- `/blog/` muestra los tres artículos más recientes.
- `/blog/pagina/2/` muestra los tres restantes.

Las taxonomías usan la misma configuración en `zola.toml`, así que una etiqueta
o un autor con más de tres artículos también tendrán su segunda página.

## La variable `paginator`

Cuando una plantilla está paginada, Zola le pasa un objeto `paginator` con los
artículos de la página actual y los enlaces de navegación. En lugar de recorrer
`section.pages`, las plantillas de Bitácora Zola recorren `paginator.pages`.

El control visual está en `templates/partials/pagination.html`. Se incluye desde
el listado del blog, las páginas de etiqueta y las páginas de autor. Solo se
muestra si hay más de una página, e incluye enlaces «Anterior» y «Siguiente» con
texto accesible.

## Detalles útiles

- Las páginas paginadas no se incluyen en el sitemap gracias a
  `exclude_paginated_pages_in_sitemap = "all"`.
- Cada página paginada usa su propia URL como canónica.
- Si cambias `paginate_by`, revisa cuántos artículos de ejemplo tienes: con tres
  o menos, la segunda página dejará de existir.

La paginación es una buena forma de mantener el listado legible sin renunciar a
un archivo completo de entradas.
