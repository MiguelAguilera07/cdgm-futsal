# CDGM Futsal — Base Java (JSP + Servlet + Maven)

Proyecto Maven listo para abrir en VS Code, generado a partir de tus vistas HTML.
Sigue el mismo patrón MVC del OVA de Inversión Bancaria: **Modelo → Java POJO**,
**Vista → JSP**, **Control → Servlet**.

## Requisitos
- JDK 21
- Apache Maven
- Apache Tomcat 11 (usa `jakarta.*`, no `javax.*`)
- Extensiones de VS Code: *Extension Pack for Java*, *Community Server Connectors*, *Maven for Java*

## Qué se hizo con tus archivos
- Cada `.html` se convirtió en un `.jsp` dentro de `src/main/webapp/WEB-INF/views/`.
- El `<style>` interno de cada página se extrajo a su propio archivo en `src/main/webapp/css/`.
- Los logos que venían incrustados en base64 ahora apuntan a `src/main/webapp/img/logo.png` (tu archivo original).
- Todos los enlaces `href="algo.html"` y los `action="algo.html"` de los formularios
  se cambiaron por rutas de Servlet, por ejemplo `${pageContext.request.contextPath}/equipos`.
- `index.html` (la landing con Tailwind) se dejó como `index.jsp` en la raíz de `webapp/`
  y **conserva el Tailwind por CDN**, tal como pediste.

## Módulos de esta entrega
Esta versión contiene solo los módulos 5 a 8, más el login y la página de inicio:

| Módulo | Pantalla | CRUD |
|---|---|---|
| 5. Gestión de equipos | Equipos y Jugadores → pestaña Equipos | Crear, consultar, editar, eliminar |
| 6. Gestión de jugadores | Equipos y Jugadores → pestaña Jugadores | Crear, consultar, editar, eliminar |
| 7. Pagos e inscripciones | Pagos | Crear, consultar, editar, eliminar |
| 8. Inscripciones | Inscripciones | Crear, consultar, editar, eliminar, aprobar |

También quedan el **login**, el **registro**, la **recuperación de contraseña**, el **cierre de sesión**, la **landing page** (`index.jsp`) y el **Panel**.
Usuarios, canchas y torneos quedan solo como catálogos de consulta (`GET`), porque los formularios
de equipos e inscripciones los necesitan para sus listas desplegables.
La base de datos `cdgm_futsal.sql` se deja completa (todas las tablas) porque las llaves foráneas la necesitan.

### Cómo correrlo
1. Importa `database/cdgm_futsal.sql` en MySQL (Workbench: *File → Open SQL Script* → rayo ⚡). Crea la base desde cero.
2. Revisa `src/main/resources/configuracion.properties`: `BD_USUARIO` y `BD_CLAVE` de tu MySQL.
3. `mvn clean package` → `target/cdgm-futsal.war`.
4. VS Code → **Servers** → Tomcat 11 → *Add Deployment* → el `.war` → *Start Server* / *Publish Server (Full)*.
5. Abre `http://localhost:8080/cdgm-futsal/` → Iniciar sesión.

### Usuarios de prueba (contraseña de todos: `Futsal2026*`)
| Rol | Correo | En el dashboard |
|---|---|---|
| Administrador | carlos@correo.com | crea, edita y elimina en los 4 módulos |
| Organizador | ana@correo.com | modifica inscripciones; el resto solo consulta |
| Delegado | maria@correo.com | solo consulta |
| Jugador | luis@correo.com | solo consulta |
| Árbitro | sandra@correo.com | solo consulta |

En el login hay que elegir el botón del rol de la cuenta (si no coincide, el sistema lo indica).

### Arquitectura MVC (igual que el ejemplo del profesor)
```
Vista (JSP + JavaScript)  --fetch JSON-->  Controlador (Servlets /api/*)  -->  Modelo (*Modelo + ConexionBd)  -->  MySQL
```
- **config/**: `Configuracion` (lee configuracion.properties), `ConexionBd` (JDBC con PreparedStatement), `UsuarioActual` (para la auditoría).
- **exceptions/**: 10 excepciones propias (400, 401, 403, 404, 409, 503) y `TraductorErroresBd`, que convierte los errores de MySQL
  (UNIQUE, FOREIGN KEY, CHECK, sin conexión) en mensajes claros.
- **models/**: `EntidadBase` + 7 entidades, `CrudModelo` + 7 modelos con su SQL, `ConsultasModelo` (consultas de solo lectura).
- **services/**: `ValidadorDatos` (reglas de cada formulario), `PermisosService` (qué rol modifica qué), `AutenticacionService` (PBKDF2).
- **controllers/api/**: `ControladorBase` (try/catch central y rutas CRUD), `ControladorCrud` (las 5 acciones), un servlet por módulo
  y `ConsultasApiServlet`.
- **filters/**: `FiltroSesion` protege las páginas del dashboard y la API (sin sesión → login / 401).

### API (todas responden `{ "exito": ..., "mensaje": "...", "datos": ... }`)
`GET /api/{modulo}` · `GET /api/{modulo}/{id}` · `POST /api/{modulo}` · `PUT /api/{modulo}/{id}` · `DELETE /api/{modulo}/{id}`
con modulo = equipos, jugadores, inscripciones, pagos (CRUD completo).
Catálogos de solo lectura (`GET`): `/api/usuarios`, `/api/canchas`, `/api/torneos`.
Consultas: `/api/consultas/sesion`, `/roles`, `/panel`.

### Reglas que valida el servidor
- Datos obligatorios, formatos (correo, documento, fechas, horas) y valores de las listas (los ENUM de la base de datos).
- Nombres, documentos, correos y comprobantes únicos; un dorsal no se repite en el mismo equipo.
- No se elimina lo que otros registros usan (por ejemplo, un equipo con partidos): se sugiere marcarlo Inactivo.
- Al aprobar una inscripción no se pasa el cupo del torneo.
- Las contraseñas se guardan con PBKDF2-SHA256 (120 000 iteraciones + salt).

## Evidencia de funcionamiento (CRUD)

Prueba ejecutada el 3 de diciembre de 2026 contra la aplicación publicada en internet
(Tomcat 11 + MySQL, expuesta con Cloudflare Tunnel), con el script
[`pruebas/prueba-crud.ps1`](pruebas/prueba-crud.ps1). Todas las operaciones respondieron lo esperado:

| Módulo | Crear (POST) | Consultar (GET) | Editar (PUT) | Eliminar (DELETE) |
|---|---|---|---|---|
| 5. Equipos | 201 Equipo creado | 200 | 200 (color Verde → Azul) | 200 Equipo eliminado |
| 6. Jugadores | 201 Jugador creado | 200 | 200 (dorsal 1 → 10) | 200 Jugador eliminado |
| 7. Pagos | 201 Pago creado | 200 | 200 (Pendiente → Pagado) | 200 Pago eliminado |
| 8. Inscripciones | 201 Inscripción creada | 200 | 200 (Pendiente → **Aprobada**) | 200 Inscripción eliminada |

Validaciones, reglas y permisos comprobados en la misma prueba:

| Caso | Respuesta del servidor |
|---|---|
| Equipo sin nombre | 400 · "El nombre del equipo es obligatorio." |
| Dorsal repetido en el mismo equipo | 409 · "Ese número de dorsal ya está usado en el equipo." |
| Eliminar un equipo con pagos registrados | 409 · "No se puede eliminar porque tiene pagos registrados. Puede cambiar su estado a Inactivo." |
| Delegado intenta crear un equipo | 403 · "Su rol (Delegado) solo puede consultar este módulo." |
| Delegado consulta equipos | 200 · solo lectura |
| API sin iniciar sesión | 401 |
| Consultar un equipo ya eliminado | 404 · "No existe el equipo con id 9." |

El script elimina al final los registros de prueba que crea. Para repetirlo (con la app corriendo):

```powershell
.\pruebas\prueba-crud.ps1                                    # local
.\pruebas\prueba-crud.ps1 -Base https://<tu-tunel>.trycloudflare.com/cdgm-futsal-modulos-5-8
```

## Estructura del proyecto
```
cdgm-futsal/
├── pom.xml
├── database/cdgm_futsal.sql
├── pruebas/prueba-crud.ps1  (prueba del CRUD por la API)
├── src/main/
│   ├── java/com/cdgm/futsal/
│   │   ├── config/        (Configuracion, ConexionBd, UsuarioActual)
│   │   ├── exceptions/    (10 excepciones + TraductorErroresBd)
│   │   ├── filters/       (FiltroSesion)
│   │   ├── models/        (EntidadBase, 7 entidades, CrudModelo, 7 modelos, ConsultasModelo)
│   │   ├── services/      (AutenticacionService, ValidadorDatos, LectorFormulario, PermisosService)
│   │   └── controllers/   (+ api/: ControladorBase, ControladorCrud, 7 servlets, ConsultasApiServlet)
│   │       ├── LoginServlet.java        (/login)      GET muestra form, POST valida credenciales
│   │       ├── LogoutServlet.java       (/logout)     invalida sesión y vuelve al index
│   │       ├── RegistroServlet.java     (/registro)   GET muestra form, POST registra e inicia sesión
│   │       ├── RecuperarServlet.java    (/recuperar)  GET muestra form, POST muestra mensaje
│   │       ├── DashboardServlet.java    (/dashboard)  
│   │       ├── EquiposServlet.java      (/equipos)        equipos y jugadores
│   │       ├── InscripcionesServlet.java (/inscripciones)
│   │       └── PagosServlet.java        (/pagos)
│   └── webapp/
│       ├── index.jsp                    (landing, Tailwind CDN)
│       ├── WEB-INF/
│       │   ├── web.xml
│       │   └── views/                   (todas las JSP, protegidas de acceso directo)
│       ├── css/                         (un .css por vista)
│       └── img/
│           └── logo.png
```

## Cómo correrlo
Ver la sección **Cómo correrlo** más arriba (primero hay que importar la base de datos).
