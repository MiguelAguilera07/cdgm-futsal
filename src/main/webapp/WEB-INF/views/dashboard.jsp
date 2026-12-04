<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es"><head><meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>CDGM - Panel</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css?v=20261107-neon-charts">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/theme.css">
<meta name="ctx" content="${pageContext.request.contextPath}"/>
<script src="${pageContext.request.contextPath}/js/theme.js"></script>
<script src="${pageContext.request.contextPath}/js/futsal-api.js"></script>
</head><body>
<svg class="fondo-svg" viewBox="0 0 1440 900" xmlns="http://www.w3.org/2000/svg">
  <defs><radialGradient id="gc" cx="50%" cy="50%" r="60%"><stop offset="0%" stop-color="#2979FF" stop-opacity="0.04"/><stop offset="100%" stop-color="#0A0F1C" stop-opacity="0"/></radialGradient></defs>
  <rect width="1440" height="900" fill="url(#gc)"/>
  <g opacity="0.06" stroke="#2979FF" fill="none" stroke-linecap="round">
    <rect x="60" y="80" width="1320" height="740" stroke-width="3"/>
    <line x1="720" y1="80" x2="720" y2="820" stroke-width="2"/>
    <circle cx="720" cy="450" r="110" stroke-width="2"/>
    <circle cx="720" cy="450" r="5" fill="#2979FF" stroke="none"/>
    <rect x="60" y="290" width="250" height="320" stroke-width="2"/>
    <rect x="60" y="360" width="100" height="180" stroke-width="1.5"/>
    <rect x="1130" y="290" width="250" height="320" stroke-width="2"/>
    <rect x="1280" y="360" width="100" height="180" stroke-width="1.5"/>
    <rect x="0" y="360" width="60" height="180" stroke-width="4"/>
    <line x1="15" y1="360" x2="15" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="30" y1="360" x2="30" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="45" y1="360" x2="45" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="0" y1="400" x2="60" y2="400" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="0" y1="440" x2="60" y2="440" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="0" y1="480" x2="60" y2="480" stroke-width="1" stroke-dasharray="5,4"/>
    <rect x="1380" y="360" width="60" height="180" stroke-width="4"/>
    <line x1="1395" y1="360" x2="1395" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1410" y1="360" x2="1410" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1425" y1="360" x2="1425" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1380" y1="400" x2="1440" y2="400" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1380" y1="440" x2="1440" y2="440" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1380" y1="480" x2="1440" y2="480" stroke-width="1" stroke-dasharray="5,4"/>
  </g>
</svg>
<div class="app-layout">
<aside class="sidebar">
        <div class="sidebar-brand">
            <img src="${pageContext.request.contextPath}/img/logo.png" class="brand-logo"/>
            <div><span class="brand-name">CDGM FUTSAL</span><span class="brand-sub">Gestión de Torneos</span></div>
        </div>
        <nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/dashboard" class="menu-item active" id="mi-panel"><span class="menu-icon">🏠</span><span class="menu-label">Panel</span></a><a href="${pageContext.request.contextPath}/equipos" class="menu-item" id="mi-equipos"><span class="menu-icon">⚽</span><span class="menu-label">Equipos y Jugadores</span></a><a href="${pageContext.request.contextPath}/inscripciones" class="menu-item" id="mi-inscripciones"><span class="menu-icon">📋</span><span class="menu-label">Inscripciones</span></a><a href="${pageContext.request.contextPath}/pagos" class="menu-item" id="mi-pagos"><span class="menu-icon">💳</span><span class="menu-label">Pagos</span></a></nav>
        <div class="sidebar-footer">
            <a href="${pageContext.request.contextPath}/logout" class="menu-item" style="text-decoration:none;"><span class="menu-icon">🚪</span><span class="menu-label">Cerrar Sesión</span></a>
        </div>
    </aside>
<header class="topbar">
        <div>
            <div class="topbar-title">Panel de Administración</div>
            <div class="topbar-sub">Métricas en tiempo real y próximos eventos.</div>
        </div>
        <div class="topbar-actions">
            <button class="topbar-btn"><span>🔔</span><span class="notif-badge">3</span></button>
            <button class="topbar-btn">⚙️</button>
            <div class="topbar-avatar">A</div>
        </div>
    </header>
<main class="main-content">

  <div class="page-header">
    <h2>Resumen del Panel</h2>
    <p>Métricas en tiempo real y próximos horarios.</p>
  </div>

  <!-- STATS -->
  <div class="stats-grid">
    <div class="stat-card">
      <span class="stat-label">Total Jugadores</span>
      <span class="stat-value c-blue" id="pan-jugadores">-</span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Equipos Activos</span>
      <span class="stat-value c-green" id="pan-equipos">-</span>
      <span class="stat-badge badge-green">ACTIVOS</span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Torneos en Curso</span>
      <span class="stat-value c-yellow" id="pan-torneos">-</span>
    </div>
    <div class="stat-card">
      <span class="stat-label">Pagos Pendientes</span>
      <span class="stat-value c-red" id="pan-pagos">-</span>
      <span class="stat-badge badge-red">ACCIÓN REQ.</span>
    </div>
  </div>

  <!-- ACCESO RÁPIDO -->
  <div class="acceso-grid">
    <a href="${pageContext.request.contextPath}/equipos" class="acceso-card"><div class="acceso-icon">⚽</div><div class="acceso-label">Equipos y Jugadores</div></a>
    <a href="${pageContext.request.contextPath}/inscripciones" class="acceso-card"><div class="acceso-icon">📋</div><div class="acceso-label">Inscripciones</div></a>
    <a href="${pageContext.request.contextPath}/pagos" class="acceso-card"><div class="acceso-icon">💳</div><div class="acceso-label">Pagos</div></a>
  </div>

  <!-- INSCRIPCIONES RECIENTES -->
  <div class="card">
    <div class="card-head"><h3>Inscripciones Recientes</h3><a href="${pageContext.request.contextPath}/inscripciones">Ver Todo</a></div>
    <table>
      <thead><tr><th>Equipo</th><th>Torneo</th><th>Estado</th></tr></thead>
      <tbody id="pan-inscripciones"><tr class="cargando-fila"><td colspan="3">Cargando...</td></tr></tbody>
    </table>
  </div>

</main>
</div>
<script>
// Taller 2: el panel se llena con GET /api/consultas/panel (datos reales de MySQL)
const BADGE_INSCRIPCION={Aprobada:'b-aprobada',Pendiente:'b-pendiente',Rechazada:'b-rechazada'};
function filaVacia(columnas,texto){return '<tr class="cargando-fila"><td colspan="'+columnas+'">'+texto+'</td></tr>';}
async function cargarPanel(){
  await cargarSesion();
  const r=await api('consultas/panel');
  if(!r.exito){document.getElementById('pan-inscripciones').innerHTML=filaVacia(3,esc(r.mensaje));return;}
  const p=r.datos;
  document.getElementById('pan-jugadores').textContent=p.resumen.totalJugadores;
  document.getElementById('pan-equipos').textContent=p.resumen.equiposActivos;
  document.getElementById('pan-torneos').textContent=p.resumen.torneosEnCurso;
  document.getElementById('pan-pagos').textContent='$'+Number(p.resumen.pagosPendientes||0).toLocaleString('es-CO');
  document.getElementById('pan-inscripciones').innerHTML=p.inscripcionesRecientes.length?p.inscripcionesRecientes.map(x=>'<tr>'
    +'<td><b>'+esc(x.nomEquipo)+'</b></td><td class="c-muted">'+esc(x.nomTorneo)+'</td>'
    +'<td><span class="badge '+(BADGE_INSCRIPCION[x.estadoInscripcion]||'b-pendiente')+'">'+esc(x.estadoInscripcion)+'</span></td></tr>').join(''):filaVacia(3,'Sin inscripciones.');
}
cargarPanel();
</script>
</body></html>