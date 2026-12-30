# Web de CASASRec by Competencia Digital v1.0

Sitio estático **HTML5 + CSS3** (sin JavaScript, sin dependencias externas) para ofrecer la descarga gratuita de CASASRec by Competencia Digital v1.0.

## Contenido

```
web/
├── index.html                          # Página principal
├── css/estilos.css                     # Estilos responsive (tema oscuro de marca)
├── assets/
│   ├── casasrec.png / casasrec.ico     # Logotipo y favicon
│   ├── wallpaper.jpg                   # Fondo de marca
│   └── evidencias/                     # Capturas reales del entorno
├── subir_iso_internet_archive.sh       # Sube el ISO a Internet Archive
└── README.md
```

## Dónde alojar el ISO (elección: Internet Archive)

El ISO pesa **4,39 GiB** (4.712.564.736 bytes), por lo que no cabe en servicios con límite de 2 GB por archivo (por ejemplo, assets de GitHub Releases). Se ha elegido **Internet Archive (archive.org)** como alojamiento público gratuito:

- Gratuito y sin coste de tráfico.
- Admite archivos de varios GB sin trocear.
- Enlace directo de descarga permanente y página de detalle con metadatos.
- La descarga no requiere cuenta ni registro.

Identificador previsto: `casasrec-by-competencia-digital-v1-0`.

URLs que ya usa `index.html`:

- Descarga directa:
  `https://archive.org/download/casasrec-by-competencia-digital-v1-0/CASASRec_by_CompetenciaDigital_v1.0_x64.iso`
- Ficha del elemento:
  `https://archive.org/details/casasrec-by-competencia-digital-v1-0`

### Pasos para publicar el ISO

1. Crear una cuenta gratuita en <https://archive.org/>.
2. Instalar el CLI y autenticarse:

   ```bash
   python3 -m pip install --user internetarchive
   ia configure
   ```

3. Subir el ISO (verifica antes el SHA-256 automáticamente):

   ```bash
   ./web/subir_iso_internet_archive.sh
   ```

   Si el identificador ya estuviera ocupado, usa otro y actualiza las dos URL de la sección `#descarga` de `web/index.html`:

   ```bash
   ITEM=casasrec-by-competencia-digital-v1-0-2026 ./web/subir_iso_internet_archive.sh
   ```

4. Comprobar que la URL de descarga responde y ofrece el archivo `CASASRec_by_CompetenciaDigital_v1.0_x64.iso`.

### Alternativas gratuitas (opcionales)

- **Cloudflare R2** (10 GB gratis y egreso sin coste con dominio propio): útil si quieres CDN y control total del enlace.
- **Zenodo** (hasta 50 GB por registro, DOI gratuito): buena opción si prefieres cita académica.
- **Hugging Face Hub**: permite archivos grandes y descarga pública.
- **SourceForge**: alojamiento de proyectos y descargas, requiere cuenta y revisión del proyecto.

Si cambias de alojamiento, actualiza únicamente los dos enlaces de descarga de `index.html`; el resto de la web no depende del proveedor.

## Publicar la web gratis

La web es completamente estática; puedes publicar la carpeta `web/` en cualquier hosting estático gratuito.

### GitHub Pages (recomendado si ya tienes cuenta de GitHub)

**Importante:** GitHub Pages aloja la web (HTML/CSS/imágenes), pero **no la ISO**. GitHub limita los assets de Releases a 2 GB por archivo y Git rechaza archivos de más de 100 MB; la ISO pesa 4,39 GiB. Por eso la ISO debe seguir alojada en Internet Archive y la web enlazarla desde allí.

1. Crea un repositorio **público** en GitHub, por ejemplo `casasrec-web` (no subas la ISO dentro).
2. Sube **el contenido de la carpeta `web/`** a la raíz del repositorio (`index.html`, `css/`, `assets/`, `.nojekyll`). El archivo `.nojekyll` evita que Pages procese la web con Jekyll.
3. En el repositorio: **Settings → Pages → Build and deployment**:
   - Source: `Deploy from a branch`
   - Branch: `main` y carpeta `/ (root)`
   - Guarda.
4. En 1–2 minutos la web estará en `https://TU-USUARIO.github.io/casasrec-web/` (o en `https://TU-USUARIO.github.io/` si el repositorio se llama `TU-USUARIO.github.io`).

Con Git desde la carpeta `web/`:

```bash
git init
git add .
git commit -m "Web CASASRec by Competencia Digital v1.0"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/casasrec-web.git
git push -u origin main
```

La web enlaza la ISO en Internet Archive; asegúrate de haber ejecutado antes `subir_iso_internet_archive.sh`.

### Otras opciones

- **Cloudflare Pages**: conecta el repositorio o sube la carpeta `web/`.
- **Netlify Drop**: arrastra la carpeta `web/` a <https://app.netlify.com/drop>.

Vista previa local:

```bash
python3 -m http.server 8080 --directory web
```

Abre <http://localhost:8080/>.

## Verificación del ISO anunciado

- Archivo: `CASASRec_by_CompetenciaDigital_v1.0_x64.iso`
- Tamaño: `4.712.564.736` bytes (4,39 GiB)
- SHA-256: `c9c18b5f4e251e8f6ccfdbf3b0067777ecdb4d872f27ead0db3b36040f99eb01`

## Notas

- El menú de arranque muestra `CASASRec by Competencia Digital 1.0` y `Diagnóstico de memoria de Windows`; en BIOS también aparece `Memtest86+ 9.10`.
- La web no incluye el ISO dentro de la carpeta `web/`; se enlaza al alojamiento externo para no duplicar 4,4 GB en el repositorio.
- No se usa JavaScript ni recursos de terceros (fuentes, CDN, analítica): solo HTML5, CSS3 e imágenes locales.
- Si en el futuro cambia la versión o el hash, actualiza el nombre del archivo, tamaño, SHA-256 y enlaces en `index.html` y en `subir_iso_internet_archive.sh`.
