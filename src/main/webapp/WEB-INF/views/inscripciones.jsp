<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es"><head><meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>CDGM - Inscripciones</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/inscripciones.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/theme.css">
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
        <div class="sidebar-brand"><img src="${pageContext.request.contextPath}/img/logo.png" class="brand-logo"/>
        <div><span class="brand-name">CDGM FUTSAL</span><span class="brand-sub">Gestión de Torneos</span></div></div>
        <nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/dashboard" class="menu-item" id="mi-panel"><span class="menu-icon">🏠</span><span class="menu-label">Panel</span></a><a href="${pageContext.request.contextPath}/equipos" class="menu-item" id="mi-equipos"><span class="menu-icon">⚽</span><span class="menu-label">Equipos y Jugadores</span></a><a href="${pageContext.request.contextPath}/inscripciones" class="menu-item active" id="mi-inscripciones"><span class="menu-icon">📋</span><span class="menu-label">Inscripciones</span></a><a href="${pageContext.request.contextPath}/pagos" class="menu-item" id="mi-pagos"><span class="menu-icon">💳</span><span class="menu-label">Pagos</span></a></nav>
        <div class="sidebar-footer"><a href="${pageContext.request.contextPath}/logout" class="menu-item" style="text-decoration:none;"><span class="menu-icon">🚪</span><span class="menu-label">Cerrar Sesión</span></a></div>
    </aside>
<header class="topbar">
        <div><div class="topbar-title">Inscripciones</div><div class="topbar-sub">Inscripciones de equipos a los torneos.</div></div>
        <div class="topbar-actions">
            <button class="topbar-btn"><span>🔔</span><span class="notif-badge">3</span></button>
            <button class="topbar-btn">⚙️</button>
            <div class="topbar-avatar">A</div>
        </div>
    </header>
<main class="main-content">

  <div class="page-header-row">
    <div class="page-header">
      <h2>Inscripciones</h2>
      <p>Gestiona las inscripciones de los equipos a los torneos.</p>
    </div>
    <button class="btn btn-primary" id="btnNuevo" onclick="abrirModalActivo()" style="display:none">+ Nueva Inscripción</button>
  </div>

  <!-- INSCRIPCIONES -->
  <div class="tab-content active" id="tab-inscripciones">
    <div class="stats-grid">
      <div class="stat-card"><span class="stat-label">Total</span><span class="stat-value c-blue" id="ins-st1">5</span></div>
      <div class="stat-card"><span class="stat-label">Aprobadas</span><span class="stat-value c-green" id="ins-st2">2</span></div>
      <div class="stat-card"><span class="stat-label">Pendientes</span><span class="stat-value c-yellow" id="ins-st3">2</span></div>
      <div class="stat-card"><span class="stat-label">Rechazadas</span><span class="stat-value c-red" id="ins-st4">1</span></div>
    </div>
    <div class="filtros">
      <input class="search-box" id="ins-bus" placeholder="🔍 Buscar por equipo o torneo..." oninput="filtrarIns()"/>
      <select class="filter-select" id="ins-fTor" onchange="filtrarIns()">
        <option value="">Todos los torneos</option>
        <option>Apertura 2026</option><option>Clausura 2026</option>
      </select>
      <select class="filter-select" id="ins-fEst" onchange="filtrarIns()">
        <option value="">Todos los estados</option>
        <option>Aprobada</option><option>Pendiente</option><option>Rechazada</option>
      </select>
    </div>
    <div class="card" id="zona-inscripciones">
      <div class="card-head"><h3>Lista de Inscripciones</h3><span id="ins-cnt">5 inscripciones</span></div>
      <table>
        <thead><tr><th>Equipo</th><th>Torneo</th><th>Delegado</th><th>Fecha</th><th>Monto</th><th>Estado</th><th>Acciones</th></tr></thead>
        <tbody id="ins-tbl"></tbody>
      </table>
    </div>
  </div>

</main>
</div>

<!-- MODAL INSCRIPCION -->
<div class="modal-overlay" id="modalIns">
<div class="modal">
  <div class="modal-head">
    <div><h2 id="ins-mTit">➕ Nueva Inscripción</h2><p id="ins-mSub">Registra la inscripción de un equipo al torneo.</p></div>
    <button class="modal-close" onclick="cerrarModal('modalIns')">✕</button>
  </div>
  <div class="modal-body">
    <div class="form-grid">
      <div class="form-group"><label>Equipo (id_equipo)</label>
        <select class="form-select" id="ins-fEq">
          <option value="">Seleccione equipo...</option>
          <option>Halcones FC</option><option>Tigres</option><option>Rayos</option>
          <option>Leones</option><option>Cóndores</option><option>Lobos</option>
        </select>
      </div>
      <div class="form-group"><label>Torneo (id_torneo)</label>
        <select class="form-select" id="ins-fTorF">
          <option value="">Seleccione torneo...</option>
          <option>Apertura 2026</option><option>Clausura 2026</option><option>Copa CDGM 2026</option>
        </select>
      </div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Delegado responsable</label><select class="form-select" id="ins-fDel"><option value="">Sin delegado</option></select></div>
      <div class="form-group"><label>Fecha de solicitud</label><input class="form-input" id="ins-fFecha" type="date"/></div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Monto de inscripción</label><input class="form-input" id="ins-fMonto" type="number" min="0" step="1000" placeholder="Ej: 150000"/></div>
      <div class="form-group"><label>Estado (estado_inscripcion)</label>
        <select class="form-select" id="ins-fEstF">
          <option value="Pendiente">⏳ Pendiente</option>
          <option value="Aprobada">✅ Aprobada</option>
          <option value="Rechazada">❌ Rechazada</option>
        </select>
      </div>
    </div>
  </div>
  <div class="modal-foot">
    <button class="btn-cancel" onclick="cerrarModal('modalIns')">Cancelar</button>
    <button class="btn-save" onclick="guardarIns()">Guardar Inscripción</button>
  </div>
</div></div>

<!-- MODAL ELIMINAR -->
<div class="modal-overlay" id="modalDel">
<div class="modal m-danger" style="max-width:420px;">
  <div class="modal-head"><div><h2 style="color:var(--red)">🗑️ Eliminar</h2><p id="delMsg">¿Seguro?</p></div>
  <button class="modal-close" onclick="cerrarModal('modalDel')">✕</button></div>
  <div class="modal-foot"><button class="btn-cancel" onclick="cerrarModal('modalDel')">Cancelar</button><button class="btn-danger" onclick="confirmarDel()">Sí, eliminar</button></div>
</div></div>

<div class="toast" id="toast"></div>
<script>

function cerrarModal(id){document.getElementById(id).classList.remove('show');}
function mostrarToast(msg,err=false){const t=document.getElementById('toast');t.textContent=msg;t.className='toast show'+(err?' error':'');setTimeout(()=>t.className='toast',3000);}
// Los torneos son un catálogo de solo consulta: solo llenan los filtros y el formulario.
async function cargarTorneos(){
  const r=await api('torneos');
  if(!r.exito){mostrarErrorApi(r);return;}
  llenarSelect('ins-fTor',r.datos,x=>x.nomTorneo,x=>x.nomTorneo,'Todos los torneos');
  llenarSelect('ins-fTorF',r.datos,x=>x.idTorneo,x=>x.nomTorneo,'Seleccione torneo...');
}
// ====== INSCRIPCIONES ======
const BIE={Aprobada:'b-aprobada',Pendiente:'b-pendiente',Rechazada:'b-rechazada'};
let inscripciones=[];
let insEdit=false,insId=null;
function insStats(){
  document.getElementById('ins-st1').textContent=inscripciones.length;
  document.getElementById('ins-st2').textContent=inscripciones.filter(d=>d.estado==='Aprobada').length;
  document.getElementById('ins-st3').textContent=inscripciones.filter(d=>d.estado==='Pendiente').length;
  document.getElementById('ins-st4').textContent=inscripciones.filter(d=>d.estado==='Rechazada').length;
}
function renderIns(lst){
  document.getElementById('ins-tbl').innerHTML=lst.map(d=>`<tr>
    <td><b>\${d.equipo}</b></td><td class="c-muted">\${d.torneo}</td>
    <td class="c-muted">\${d.del}</td><td class="c-muted">\${d.fecha}</td>
    <td style="color:var(--green);font-weight:700">\${d.monto}</td>
    <td><span class="badge \${BIE[d.estado]}">\${d.estado}</span></td>
    <td><div class="action-btns">
      \${d.estado==='Pendiente'?`<button class="btn-aprobar" onclick="aprobarIns('\${d.id}')">✅ Aprobar</button>`:''}
      <button class="btn-edit" onclick="abrirIns('editar','\${d.id}')">✏️</button>
      <button class="btn-del" onclick="abrirDel('ins','\${d.id}')">🗑️</button>
    </div></td></tr>`).join('');
  document.getElementById('ins-cnt').textContent=lst.length+' inscripciones';insStats();
}
function filtrarIns(){
  const t=document.getElementById('ins-bus').value.toLowerCase();
  const tor=document.getElementById('ins-fTor').value;
  const est=document.getElementById('ins-fEst').value;
  renderIns(inscripciones.filter(d=>(d._raw.nomEquipo.toLowerCase().includes(t)||d._raw.nomTorneo.toLowerCase().includes(t))&&(tor===''||d._raw.nomTorneo===tor)&&(est===''||d.estado===est)));
}
async function cargarInscripciones(){
  const r=await api('inscripciones');
  if(!r.exito){mostrarErrorApi(r);return;}
  inscripciones=r.datos.map(x=>({id:codigo('I',x.idInscripcion),equipo:esc(x.nomEquipo),torneo:esc(x.nomTorneo),del:esc(x.nomDelegado||'—'),
    fecha:fechaCorta(x.fechaSolicitud),monto:'$'+Number(x.montoInscripcion||0).toLocaleString('es-CO'),estado:x.estadoInscripcion,_raw:x}));
  filtrarIns();
}
async function aprobarIns(id){
  const d=inscripciones.find(x=>x.id===id);if(!d)return;
  const r=await api('inscripciones/'+d._raw.idInscripcion,'PUT',Object.assign({},d._raw,{estadoInscripcion:'Aprobada'}));
  if(!r.exito){mostrarErrorApi(r);return;}
  mostrarToast('✅ Inscripción aprobada.');cargarInscripciones();
}
function abrirIns(modo,id=null){
  insEdit=modo==='editar';insId=id;
  ['ins-fDel','ins-fMonto','ins-fEq','ins-fTorF'].forEach(x=>ponerValor(x,''));
  ponerValor('ins-fEstF','Pendiente');ponerValor('ins-fFecha',hoyIso());
  if(insEdit&&id){const d=inscripciones.find(x=>x.id===id);if(d){const i=d._raw;document.getElementById('ins-mTit').textContent='✏️ Editar Inscripción';
    ponerValor('ins-fEq',i.idEquipo);ponerValor('ins-fTorF',i.idTorneo);ponerValor('ins-fDel',i.idDelegado);ponerValor('ins-fFecha',i.fechaSolicitud);
    ponerValor('ins-fMonto',i.montoInscripcion);ponerValor('ins-fEstF',i.estadoInscripcion);}}
  else{document.getElementById('ins-mTit').textContent='➕ Nueva Inscripción';}
  document.getElementById('modalIns').classList.add('show');
}
async function guardarIns(){
  const eq=valorCampo('ins-fEq'),tor=valorCampo('ins-fTorF');
  if(!eq||!tor){mostrarToast('⚠️ Equipo y torneo son obligatorios.',true);return;}
  const cuerpo={idEquipo:eq,idTorneo:tor,idDelegado:valorCampo('ins-fDel'),fechaSolicitud:valorCampo('ins-fFecha'),
    montoInscripcion:valorCampo('ins-fMonto'),estadoInscripcion:valorCampo('ins-fEstF')};
  const d=insEdit?inscripciones.find(x=>x.id===insId):null;
  const r=d?await api('inscripciones/'+d._raw.idInscripcion,'PUT',cuerpo):await api('inscripciones','POST',cuerpo);
  if(!r.exito){mostrarErrorApi(r);return;}
  cerrarModal('modalIns');mostrarToast('✅ '+r.mensaje);cargarInscripciones();
}
// ====== ELIMINAR ======
let delId=null;
function abrirDel(tipo,id){
  delId=id;
  const d=inscripciones.find(x=>x.id===id);
  const nombre=d?d._raw.nomEquipo+' en '+d._raw.nomTorneo:'';
  document.getElementById('delMsg').textContent='¿Eliminar "'+nombre+'"? Esta acción no se puede deshacer.';
  document.getElementById('modalDel').classList.add('show');
}
async function confirmarDel(){
  const d=inscripciones.find(x=>x.id===delId);
  if(!d)return;
  const r=await api('inscripciones/'+d._raw.idInscripcion,'DELETE');
  cerrarModal('modalDel');
  if(!r.exito){mostrarErrorApi(r);return;}
  mostrarToast('🗑️ '+r.mensaje);cargarInscripciones();
}
function abrirModalActivo(){ abrirIns('crear'); }
// Init: sesión (permisos) -> equipos, usuarios y torneos para los selects -> datos
async function iniciar(){
  await cargarSesion();
  aplicarPermiso('zona-inscripciones','inscripciones');
  mostrarBotonNuevo('inscripciones','+ Nueva Inscripción');
  const [equipos,usuarios]=await Promise.all([api('equipos'),api('usuarios')]);
  if(equipos.exito)llenarSelect('ins-fEq',equipos.datos,x=>x.idEquipo,x=>x.nomEquipo,'Seleccione equipo...');
  if(usuarios.exito){
    const activos=usuarios.datos.filter(u=>u.estadoUsuario==='Activo');
    llenarSelect('ins-fDel',activos,x=>x.idUsuario,x=>x.nomUsuario+' ('+x.nomRol+')','Sin delegado');
  }
  await cargarTorneos();
  cargarInscripciones();
}
iniciar();
</script>
</body></html>