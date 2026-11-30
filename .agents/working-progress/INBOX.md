# Inbox

- (pedido del 29/11/26, desde ~/Projects/portfolio) Página "demo en construcción" en `https://lucianodlf.com.ar/en-construccion/` (`content/en-construccion.md`, con layout propio solo si `_default/single.html` no alcanza). Destino de una redirección 302 de Cloudflare desde `fenixapp-demo.lucianodlf.com.ar` y `minguitod-demo.lucianodlf.com.ar` (demos aún sin deploy). Contenido: título tipo "Demo en construcción", una o dos frases (la demo todavía no está desplegada) y enlaces a `/projects/fenix-app/` y `/projects/minguitod/`; con el design system del sitio. Debe llevar `noindex`, quedar fuera del menú, de la búsqueda (Pagefind) y del sitemap, y ser genérica (la misma para las dos demos). Se quita cuando haya deploy.
- (pedido del 29/11/26, desde ~/Projects/portfolio) Cambiar la forma de publicación: gestionar los posts directamente desde este repo y dejar Obsidian + Enveloppe. Antes, un análisis: flujo de escritura y borradores (`draft`), imágenes y `scripts/fix-assets.sh`, el paso de Enveloppe en `deploy.yml`, qué pasa con los posts y assets ya publicados y con el vault (`~/obsidian/universo.digital/1_Proyectos/blog/posts/`). Caso que lo dispara: los borradores `udr-web-ui.md` y `fenix-app.md` viven en el vault y tienen una copia sin commitear en `content/posts/` para verlos con `hugo server -D`, que choca con el push de Enveloppe. Ubicación: `CLAUDE.md` (sección Enveloppe), `.github/workflows/deploy.yml`, `scripts/fix-assets.sh`

## Ideas para actualizar el blog (de `LAST-STATUS.md`)
- https://www.getzola.org/
- https://github.com/Speyll/anemone
- https://sverre.me/blog/lightbox-no-js/#luna.jpg
