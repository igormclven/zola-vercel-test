+++
title = "Escribir un artículo"
description = "Cómo crear una entrada nueva, qué significan sus metadatos y cómo enlazarla con el resto del sitio."
date = 2026-12-14

[taxonomies]
etiquetas = ["contenido", "plantilla"]
autores = ["Equipo editorial"]
+++

Para publicar una entrada nueva, crea un archivo Markdown dentro de
`content/blog/`. El nombre del archivo, sin extensión, será su slug y formará
parte de la URL.

```markdown
+++
title = "Mi nuevo artículo"
description = "Una frase breve que resume el contenido."
date = 2026-12-14

[taxonomies]
etiquetas = ["zola", "contenido"]
autores = ["Equipo editorial"]
+++

Aquí empieza el texto del artículo.
```

## Metadatos

- **`title`**: título visible y texto usado en el `<title>` de la página.
- **`description`**: resumen que aparece en las tarjetas y en la meta
  descripción.
- **`date`**: fecha en formato `AAAA-MM-DD`. El blog ordena las entradas de más
  reciente a más antigua.
- **`aliases`**: lista opcional de rutas antiguas que deben redirigir a esta
  entrada.
- **`[taxonomies]`**: etiquetas y autores. Los nombres deben coincidir con los
  términos que quieras enlazar.

## Etiquetas y autores

Las etiquetas son libres: basta con escribir su nombre en el front matter. Los
autores también, pero cada autor nuevo necesita una entrada en
`data/autores.toml` para que su página tenga biografía, rol e iniciales.

Un artículo puede tener varias etiquetas y varios autores. En la portada se
muestran los tres más recientes; el listado completo está en `/blog/`.

## Enlazar con otros artículos

Zola permite usar enlaces internos con la ruta del archivo fuente:

```markdown
[Etiquetas y autores](@/blog/etiquetas-y-autores.md)
```

Así, si más adelante cambias el slug, Zola actualiza el enlace y avisa si el
destino no existe. Para comprobar el sitio y sus enlaces antes de publicar:

```bash
zola check
```
