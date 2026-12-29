+++
title = "Bienvenida a Bitácora Zola"
description = "Qué es Bitácora Zola, qué incluye la plantilla y cómo empezar a usarla."
date = 2026-12-20
aliases = ["/blog/first/"]

[taxonomies]
etiquetas = ["zola", "plantilla"]
autores = ["Equipo editorial"]
+++

**Bitácora Zola** es una plantilla base para crear un blog estático con
[Zola](https://www.getzola.org/), un generador escrito en Rust que convierte
Markdown y plantillas en HTML listo para publicar.

El objetivo es empezar con una base cuidada sin arrastrar dependencias
innecesarias: no hay JavaScript de cliente, no se carga CSS desde un CDN y el
sitio se genera por completo en tiempo de compilación.

## Qué incluye

- Una portada con los últimos artículos y accesos a las secciones principales.
- Un blog paginado, con tres entradas por página.
- Etiquetas y autores como taxonomías de Zola, con sus propios listados.
- Páginas de autor con biografía y publicaciones paginadas.
- Diseño responsive y accesible construido con Bulma 1.0.4 y CSS propio.
- Metadatos básicos, sitemap, `robots.txt` y una página 404 personalizada.
- Configuración lista para Vercel y comprobaciones automáticas en GitHub Actions.

## Cómo empezar

Instala Zola siguiendo la
[guía oficial de instalación](https://www.getzola.org/documentation/getting-started/installation/)
y, desde la raíz del proyecto, ejecuta:

```bash
zola serve
```

El servidor local estará disponible en `http://127.0.0.1:1111`. Para generar la
versión final del sitio:

```bash
zola build
```

El resultado se escribe en `public/`, una carpeta que se regenera en cada
compilación y que no se versiona.

## Siguiente parada

Si quieres entender qué hace cada carpeta, continúa con
[Cómo se organiza la plantilla](@/blog/estructura-del-proyecto.md). Si prefieres
empezar a escribir, ve directamente a
[Escribir un artículo](@/blog/escribir-un-articulo.md).

Todo el contenido de ejemplo —incluidos los autores— está pensado para que lo
sustituyas por el tuyo.
