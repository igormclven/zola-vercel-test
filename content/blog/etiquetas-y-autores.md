+++
title = "Etiquetas, autores y páginas de taxonomía"
description = "Cómo se generan los listados de etiquetas y las páginas de autor a partir de las taxonomías de Zola."
date = 2026-12-11

[taxonomies]
etiquetas = ["zola", "contenido"]
autores = ["Luis Mendoza"]
+++

Las taxonomías agrupan artículos por un criterio común. Bitácora Zola define dos
en `zola.toml`: `etiquetas` y `autores`.

```toml
taxonomies = [
  { name = "etiquetas", paginate_by = 3, paginate_path = "pagina" },
  { name = "autores", paginate_by = 3, paginate_path = "pagina" },
]
```

A partir de esta configuración, Zola crea automáticamente:

- `/etiquetas/` y una página por etiqueta en `/etiquetas/<etiqueta>/`.
- `/autores/` y una página por autor en `/autores/<autor>/`.

Los nombres se convierten en slugs: «Equipo editorial» pasa a
`equipo-editorial`, y «Ana Torres» a `ana-torres`.

## Plantillas propias

Cada taxonomía puede tener sus propias plantillas dentro de `templates/`:

- `etiquetas/list.html` muestra todas las etiquetas.
- `etiquetas/single.html` muestra los artículos de una etiqueta.
- `autores/list.html` presenta a los autores con su biografía.
- `autores/single.html` reúne el perfil y las publicaciones de una persona.

Las páginas de término reciben la variable `paginator`, igual que el listado del
blog. Por eso las etiquetas y los autores también se paginan.

## Añadir un autor

1. Escribe su nombre en la lista `autores` del front matter de un artículo.
2. Añade una entrada en `data/autores.toml` cuya clave sea el slug del nombre.
3. Rellena `role`, `initials` y `bio`.

Si falta la entrada de datos, la compilación fallará al renderizar la página del
autor. Es una comprobación útil: evita publicar perfiles incompletos.

## Añadir una etiqueta

Las etiquetas no necesitan datos adicionales. Escribe el término en el front
matter y Zola creará su página la próxima vez que compile el sitio.
