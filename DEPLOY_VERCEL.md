# Cómo subir el proyecto a Vercel

Tu proyecto usa **PHP + MySQL**. Vercel **no ejecuta PHP ni da base de datos**, así que hay que separar:

- **Frontend (HTML/CSS/JS)** → Vercel (gratis).
- **API (PHP) + base de datos (MySQL)** → Otro servicio (gratis o de pago).

---

## Paso 1: Subir la API y la base de datos a otro servicio

Elige **uno** de estos y sube ahí la parte PHP:

### Opción A: 000webhost (gratis)
1. Entra en [000webhost.com](https://www.000webhost.com/) y crea una cuenta.
2. Crea un sitio y anota la URL (ej: `https://trisistem.000webhostapp.com`).
3. En el panel, abre **phpMyAdmin** y crea una base de datos.
4. Importa el archivo `database.sql` en esa base.
5. Sube **toda la carpeta `api/`** a la raíz del hosting (donde está el `index`).
6. En `api/db.php` cambia host, usuario, contraseña y nombre de la base para que apunten a 000webhost.

### Opción B: InfinityFree (gratis)
1. Entra en [infinityfree.net](https://infinityfree.net/) y crea una cuenta.
2. Crea un hosting y anota la URL del sitio.
3. Usa el panel para crear MySQL e importar `database.sql`.
4. Sube la carpeta `api/` por FTP o el administrador de archivos.
5. Ajusta `api/db.php` con los datos de la base de InfinityFree.

### Opción C: Railway / otro con PHP
Si usas Railway u otro servicio con PHP, sube la carpeta `api/` y configura MySQL (o MariaDB) con los datos de `database.sql`, y adapta `api/db.php`.

Cuando termines, anota la **URL base de tu API** (ej: `https://trisistem.000webhostapp.com`).

---

## Paso 2: Conectar el frontend a tu API

En **Trisistem.html** busca esta línea (cerca de los scripts):

```html
<!-- <script>window.API_BASE_URL = 'https://tu-api.ejemplo.com/';</script> -->
```

Descoméntala y cambia la URL por la de tu API (con `/` al final):

```html
<script>window.API_BASE_URL = 'https://trisistem.000webhostapp.com/';</script>
```

Guarda el archivo.

---

## Paso 3: Subir el frontend a Vercel

### Con la web de Vercel (recomendado)

1. Entra en [vercel.com](https://vercel.com) e inicia sesión (con GitHub, GitLab o email).
2. Si el proyecto está en GitHub:
   - Click en **Add New… → Project**.
   - Elige el repositorio de Trisistem.
   - **Root Directory**: deja el que tenga el proyecto (o el que contenga `Trisistem.html` y `vercel.json`).
   - **Build Command**: déjalo vacío.
   - **Output Directory**: déjalo vacío o `.` (el `vercel.json` ya indica que la raíz es el output).
   - **Install Command**: déjalo vacío.
   - Deploy.
3. Si **no** usas Git:
   - Instala Vercel CLI: `npm i -g vercel`.
   - En la carpeta del proyecto (donde está `Trisistem.html` y `vercel.json`):  
     `vercel`
   - Sigue las preguntas (login si hace falta, nombre del proyecto, etc.).
   - Cuando pregunte por el directorio, confirma la carpeta actual.

Al terminar, Vercel te dará una URL tipo `https://tu-proyecto.vercel.app`. Ahí se verá la tienda.

---

## Paso 4: CORS (si la API da error de “blocked by CORS”)

Si en el navegador ves errores de CORS al llamar a la API, en el host donde está la API (000webhost, InfinityFree, etc.) tienes que permitir tu dominio de Vercel.

En **000webhost** / **InfinityFree** suele bastar con añadir en la raíz un `.htaccess` (o dentro de `api/`) algo así:

```apache
Header set Access-Control-Allow-Origin "https://tu-proyecto.vercel.app"
Header set Access-Control-Allow-Methods "GET, POST, OPTIONS"
Header set Access-Control-Allow-Headers "Content-Type, X-CSRF-Token"
```

(Sustituye `https://tu-proyecto.vercel.app` por la URL real de tu proyecto en Vercel.)

Si tu host no permite `Header set`, tendrás que configurar CORS desde PHP (por ejemplo en `api/db.php` o en un `api/cors.php` que incluyas en todos los endpoints).

---

## Resumen

| Qué              | Dónde              |
|------------------|--------------------|
| Frontend (página)| Vercel             |
| API (PHP)        | 000webhost / InfinityFree / Railway / etc. |
| Base de datos    | MySQL del mismo host que la API |

Si algo no carga, abre la consola del navegador (F12 → pestaña Red/Network) y revisa si las peticiones a `api/...` van a la URL correcta y si hay errores 4xx/5xx o CORS.
