<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es"><head><meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>CDGM - Equipos y Jugadores</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/equipos.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/theme.css">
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
        <nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/dashboard" class="menu-item" id="mi-panel"><span class="menu-icon">🏠</span><span class="menu-label">Panel</span></a><a href="${pageContext.request.contextPath}/equipos" class="menu-item active" id="mi-equipos"><span class="menu-icon">⚽</span><span class="menu-label">Equipos y Jugadores</span></a><a href="${pageContext.request.contextPath}/inscripciones" class="menu-item" id="mi-inscripciones"><span class="menu-icon">📋</span><span class="menu-label">Inscripciones</span></a><a href="${pageContext.request.contextPath}/pagos" class="menu-item" id="mi-pagos"><span class="menu-icon">💳</span><span class="menu-label">Pagos</span></a></nav>
        <div class="sidebar-footer">
            <a href="${pageContext.request.contextPath}/logout" class="menu-item" style="text-decoration:none;"><span class="menu-icon">🚪</span><span class="menu-label">Cerrar Sesión</span></a>
        </div>
    </aside>
<header class="topbar">
        <div>
            <div class="topbar-title">Equipos y Jugadores</div>
            <div class="topbar-sub">Gestiona los equipos participantes y su plantilla de jugadores.</div>
        </div>
        <div class="topbar-actions">
            <button class="topbar-btn"><span>🔔</span><span class="notif-badge">3</span></button>
            <button class="topbar-btn">⚙️</button>
            <div class="topbar-avatar">A</div>
        </div>
    </header>
<main class="main-content">

  <!-- HEADER -->
  <div class="page-header-row">
    <div class="page-header">
      <h2>Equipos y Jugadores</h2>
      <p>Administra equipos, categorías y plantillas de jugadores.</p>
    </div>
    <div style="display:flex;gap:10px">
      <button class="btn btn-primary" id="btnNuevo" onclick="abrirModalActivo()" style="display:none">+ Nuevo Equipo</button>
    </div>
  </div>

  <!-- TABS -->
  <div class="tabs">
    <div class="tab active" data-tab="equipos" onclick="switchTab('equipos')">⚽ Equipos</div>
    <div class="tab" data-tab="jugadores" onclick="switchTab('jugadores')">🏃 Jugadores</div>
  </div>

  <!-- TAB EQUIPOS -->
  <div class="tab-content active" id="tab-equipos">
    <div class="stats-grid">
      <div class="stat-card"><span class="stat-label">Total Equipos</span><span class="stat-value c-blue" id="eq-st1">6</span></div>
      <div class="stat-card"><span class="stat-label">Categoría A</span><span class="stat-value c-green" id="eq-st2">2</span></div>
      <div class="stat-card"><span class="stat-label">Categoría B</span><span class="stat-value c-yellow" id="eq-st3">2</span></div>
      <div class="stat-card"><span class="stat-label">Categoría C</span><span class="stat-value c-red" id="eq-st4">2</span></div>
    </div>
    <div class="filtros">
      <input class="search-box" id="eq-bus" placeholder="🔍 Buscar equipo..." oninput="filtrarEq()"/>
      <select class="filter-select" id="eq-fCat" onchange="filtrarEq()">
        <option value="">Todas las categorías</option>
        <option value="A">Categoría A</option><option value="B">Categoría B</option><option value="C">Categoría C</option>
      </select>
      <select class="filter-select" id="eq-fEst" onchange="filtrarEq()">
        <option value="">Todos los estados</option>
        <option>Activo</option><option>Inactivo</option>
      </select>
    </div>
    <div class="card" id="zona-equipos">
      <div class="card-head"><h3>Lista de Equipos</h3><span id="eq-cnt">6 equipos</span></div>
      <table>
        <thead><tr><th>Equipo</th><th>Delegado</th><th>Sede</th><th>Categoría</th><th>Jugadores</th><th>Estado</th><th>Acciones</th></tr></thead>
        <tbody id="eq-tbl"></tbody>
      </table>
    </div>
  </div>

  <!-- TAB JUGADORES -->
  <div class="tab-content" id="tab-jugadores">
    <div class="stats-grid">
      <div class="stat-card"><span class="stat-label">Total Jugadores</span><span class="stat-value c-blue" id="jug-st1">5</span></div>
      <div class="stat-card"><span class="stat-label">Activos</span><span class="stat-value c-green" id="jug-st2">3</span></div>
      <div class="stat-card"><span class="stat-label">Lesionados</span><span class="stat-value c-yellow" id="jug-st3">1</span></div>
      <div class="stat-card"><span class="stat-label">Sancionados</span><span class="stat-value c-red" id="jug-st4">1</span></div>
    </div>
    <div class="filtros">
      <input class="search-box" id="jug-bus" placeholder="🔍 Buscar jugador..." oninput="filtrarJug()"/>
      <select class="filter-select" id="jug-fEq" onchange="filtrarJug()">
        <option value="">Todos los equipos</option>
        <option>Halcones FC</option><option>Tigres</option><option>Rayos</option><option>Leones</option>
      </select>
      <select class="filter-select" id="jug-fPos" onchange="filtrarJug()">
        <option value="">Todas las posiciones</option>
        <option>Portero</option><option>Defensa</option><option>Mediocampista</option><option>Delantero</option>
      </select>
      <select class="filter-select" id="jug-fEst" onchange="filtrarJug()">
        <option value="">Todos los estados</option>
        <option>Activo</option><option>Lesionado</option><option>Sancionado</option><option>Inactivo</option>
      </select>
    </div>
    <div class="card" id="zona-jugadores">
      <div class="card-head"><h3>Lista de Jugadores</h3><span id="jug-cnt">5 jugadores</span></div>
      <table>
        <thead><tr><th>Jugador</th><th>Documento</th><th>Equipo</th><th>Posición</th><th>Dorsal</th><th>Estado</th><th>Acciones</th></tr></thead>
        <tbody id="jug-tbl"></tbody>
      </table>
    </div>
  </div>

</main>
</div>

<!-- MODAL EQUIPO -->
<div class="modal-overlay" id="modalEq">
<div class="modal">
  <div class="modal-head">
    <div><h2 id="eq-mTit">➕ Nuevo Equipo</h2><p id="eq-mSub">Completa la información del equipo.</p></div>
    <button class="modal-close" onclick="cerrarModal('modalEq')">✕</button>
  </div>
  <div class="modal-body">
    <div class="form-grid">
      <div class="form-group"><label>Nombre del equipo</label><small>Requerido</small><input class="form-input" id="eq-fNom" placeholder="Ej: Halcones FC"/></div>
      <div class="form-group"><label>Delegado responsable</label><select class="form-select" id="eq-fDel"><option value="">Sin delegado</option></select></div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Sede</label><select class="form-select" id="eq-fSede"><option value="">Sin sede</option></select></div>
      <div class="form-group"><label>Categoría</label>
        <select class="form-select" id="eq-fCatF">
          <option value="">Seleccione...</option>
          <option value="A">Categoría A</option><option value="B">Categoría B</option><option value="C">Categoría C</option>
        </select>
      </div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Estado</label>
        <select class="form-select" id="eq-fEstF"><option value="Activo">✅ Activo</option><option value="Inactivo">❌ Inactivo</option></select>
      </div>
      <div class="form-group"><label>Color del uniforme</label><input class="form-input" id="eq-fColor" placeholder="Ej: Azul y blanco" maxlength="50"/></div>
    </div>
    <div class="form-grid" style="grid-template-columns:1fr">
      <div class="form-group"><label>Descripción</label><textarea class="form-textarea" id="eq-fDesc" placeholder="Descripción opcional..."></textarea></div>
    </div>
  </div>
  <div class="modal-foot">
    <button class="btn-cancel" onclick="cerrarModal('modalEq')">Cancelar</button>
    <button class="btn-save" onclick="guardarEq()">Guardar Equipo</button>
  </div>
</div></div>

<!-- MODAL JUGADOR -->
<div class="modal-overlay" id="modalJug">
<div class="modal">
  <div class="modal-head">
    <div><h2 id="jug-mTit">➕ Nuevo Jugador</h2><p id="jug-mSub">Completa los datos del jugador.</p></div>
    <button class="modal-close" onclick="cerrarModal('modalJug')">✕</button>
  </div>
  <div class="modal-body">
    <div class="form-grid">
      <div class="form-group"><label>Nombre completo</label><input class="form-input" id="jug-fNom" placeholder="Nombre y Apellidos"/></div>
      <div class="form-group"><label>Documento de identidad</label><input class="form-input" id="jug-fDoc" placeholder="Ej: 1023456789"/></div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Correo electrónico</label><input class="form-input" id="jug-fCorreo" type="email" placeholder="correo@ejemplo.com"/></div>
      <div class="form-group"><label>Fecha de nacimiento</label><input class="form-input" id="jug-fFecha" type="date"/></div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Equipo</label>
        <select class="form-select" id="jug-fEqF">
          <option value="">Seleccione equipo...</option>
          <option>Halcones FC</option><option>Tigres</option><option>Rayos</option>
          <option>Leones</option><option>Cóndores</option><option>Lobos</option>
        </select>
      </div>
      <div class="form-group"><label>Posición</label>
        <select class="form-select" id="jug-fPosF">
          <option value="">Seleccione...</option>
          <option>Portero</option><option>Defensa</option><option>Mediocampista</option><option>Delantero</option>
        </select>
      </div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Número dorsal</label><input class="form-input" id="jug-fDorsal" type="number" placeholder="Ej: 10" min="1" max="99"/></div>
      <div class="form-group"><label>Estado</label>
        <select class="form-select" id="jug-fEstF">
          <option value="Activo">✅ Activo</option>
          <option value="Lesionado">🤕 Lesionado</option>
          <option value="Sancionado">🟨 Sancionado</option>
          <option value="Inactivo">❌ Inactivo</option>
        </select>
      </div>
    </div>
  </div>
  <div class="modal-foot">
    <button class="btn-cancel" onclick="cerrarModal('modalJug')">Cancelar</button>
    <button class="btn-save" onclick="guardarJug()">Guardar Jugador</button>
  </div>
</div></div>

<!-- MODAL ELIMINAR -->
<div class="modal-overlay" id="modalDel">
<div class="modal m-danger" style="max-width:420px;">
  <div class="modal-head"><div><h2 style="color:var(--red)">🗑️ Eliminar</h2><p id="delMsg">¿Seguro? No se puede deshacer.</p></div>
  <button class="modal-close" onclick="cerrarModal('modalDel')">✕</button></div>
  <div class="modal-foot"><button class="btn-cancel" onclick="cerrarModal('modalDel')">Cancelar</button><button class="btn-danger" onclick="confirmarDel()">Sí, eliminar</button></div>
</div></div>

<div class="toast" id="toast"></div>
<script>

function cerrarModal(id){document.getElementById(id).classList.remove('show');}
function mostrarToast(msg,err=false){const t=document.getElementById('toast');t.textContent=msg;t.className='toast show'+(err?' error':'');setTimeout(()=>t.className='toast',3000);}
function switchTab(tab){
  document.querySelectorAll('.tab').forEach(t=>t.classList.remove('active'));
  document.querySelectorAll('.tab-content').forEach(c=>c.classList.remove('active'));
  document.querySelector('.tab[data-tab="'+tab+'"]').classList.add('active');
  document.getElementById('tab-'+tab).classList.add('active');
}


// ========== EQUIPOS ==========
// Taller 2: los datos vienen de MySQL (GET /api/equipos y /api/jugadores). _raw = fila original de la API.
const BC={A:'b-cata',B:'b-catb',C:'b-catc'};
const BE={Activo:'b-activo',Inactivo:'b-inactivo'};
let equipos=[];
let eqEdit=false,eqId=null;

function eqStats(){
  document.getElementById('eq-st1').textContent=equipos.length;
  document.getElementById('eq-st2').textContent=equipos.filter(d=>d.cat==='A').length;
  document.getElementById('eq-st3').textContent=equipos.filter(d=>d.cat==='B').length;
  document.getElementById('eq-st4').textContent=equipos.filter(d=>d.cat==='C').length;
}
function renderEq(lst){
  document.getElementById('eq-tbl').innerHTML=lst.map(d=>`<tr>
    <td><div style="display:flex;align-items:center;gap:10px">
      <div class="avatar-ini">\${esc(d._raw.nomEquipo.substring(0,2).toUpperCase())}</div>
      <div><div style="font-weight:600">\${d.nom}</div><div style="color:var(--muted);font-size:11px">\${d.id}</div></div>
    </div></td>
    <td class="c-muted">\${d.del}</td>
    <td class="c-muted">\${d.sede}</td>
    <td><span class="badge \${BC[d.cat]}">Cat. \${d.cat}</span></td>
    <td style="color:var(--accent);font-weight:700">\${d.jug}</td>
    <td><span class="badge \${BE[d.estado]}">\${d.estado}</span></td>
    <td><div class="action-btns">
      <button class="btn-edit" onclick="abrirEq('editar','\${d.id}')">✏️ Editar</button>
      <button class="btn-del" onclick="abrirDel('eq','\${d.id}')">🗑️</button>
    </div></td></tr>`).join('');
  document.getElementById('eq-cnt').textContent=lst.length+' equipos';
  eqStats();
}
function filtrarEq(){
  const t=document.getElementById('eq-bus').value.toLowerCase();
  const c=document.getElementById('eq-fCat').value;
  const e=document.getElementById('eq-fEst').value;
  renderEq(equipos.filter(d=>d._raw.nomEquipo.toLowerCase().includes(t)&&(c===''||d.cat===c)&&(e===''||d.estado===e)));
}
async function cargarEquipos(){
  const r=await api('equipos');
  if(!r.exito){mostrarErrorApi(r);return;}
  equipos=r.datos.map(x=>({id:codigo('E',x.idEquipo),nom:esc(x.nomEquipo),del:esc(x.nomDelegado||'—'),sede:esc(x.nomCanchaSede||'—'),
    cat:x.categoria,jug:x.totalJugadores,estado:x.estadoEquipo,_raw:x}));
  // los equipos también llenan los filtros y el formulario de jugadores
  llenarSelect('jug-fEq',r.datos,x=>x.nomEquipo,x=>x.nomEquipo,'Todos los equipos');
  llenarSelect('jug-fEqF',r.datos,x=>x.idEquipo,x=>x.nomEquipo,'Seleccione equipo...');
  filtrarEq();
}
function abrirEq(modo,id=null){
  eqEdit=modo==='editar';eqId=id;
  ['eq-fNom','eq-fDel','eq-fSede','eq-fDesc','eq-fColor','eq-fCatF'].forEach(x=>ponerValor(x,''));
  ponerValor('eq-fEstF','Activo');
  if(eqEdit&&id){
    const d=equipos.find(x=>x.id===id);
    if(d){const e=d._raw;document.getElementById('eq-mTit').textContent='✏️ Editar Equipo';
      ponerValor('eq-fNom',e.nomEquipo);ponerValor('eq-fDel',e.idDelegado);ponerValor('eq-fSede',e.idCanchaSede);
      ponerValor('eq-fCatF',e.categoria);ponerValor('eq-fEstF',e.estadoEquipo);ponerValor('eq-fColor',e.colorUniforme);ponerValor('eq-fDesc',e.descripcion);}
  }else{document.getElementById('eq-mTit').textContent='➕ Nuevo Equipo';}
  document.getElementById('modalEq').classList.add('show');
}
async function guardarEq(){
  const nom=valorCampo('eq-fNom'),cat=valorCampo('eq-fCatF');
  if(!nom||!cat){mostrarToast('⚠️ Nombre y categoría son obligatorios.',true);return;}
  const cuerpo={nomEquipo:nom,idDelegado:valorCampo('eq-fDel'),idCanchaSede:valorCampo('eq-fSede'),categoria:cat,
    colorUniforme:valorCampo('eq-fColor'),descripcion:valorCampo('eq-fDesc'),estadoEquipo:valorCampo('eq-fEstF')};
  const d=eqEdit?equipos.find(x=>x.id===eqId):null;
  const r=d?await api('equipos/'+d._raw.idEquipo,'PUT',cuerpo):await api('equipos','POST',cuerpo);
  if(!r.exito){mostrarErrorApi(r);return;}
  cerrarModal('modalEq');mostrarToast('✅ '+r.mensaje);await cargarEquipos();cargarJugadores();
}

// ========== JUGADORES ==========
const BP={Portero:'b-portero',Defensa:'b-defensa',Mediocampista:'b-medio',Delantero:'b-delantero'};
const BJ={Activo:'b-activo',Lesionado:'b-lesionado',Sancionado:'b-sancionado',Inactivo:'b-inactivo'};
let jugadores=[];
let jugEdit=false,jugId=null;

function jugStats(){
  document.getElementById('jug-st1').textContent=jugadores.length;
  document.getElementById('jug-st2').textContent=jugadores.filter(d=>d.estado==='Activo').length;
  document.getElementById('jug-st3').textContent=jugadores.filter(d=>d.estado==='Lesionado').length;
  document.getElementById('jug-st4').textContent=jugadores.filter(d=>d.estado==='Sancionado').length;
}
function renderJug(lst){
  document.getElementById('jug-tbl').innerHTML=lst.map(d=>`<tr>
    <td><div style="display:flex;align-items:center;gap:10px">
      <div class="avatar-ini">\${esc(iniciales(d._raw.nomJugador))}</div>
      <div><div style="font-weight:600">\${d.nom}</div><div style="color:var(--muted);font-size:11px">\${d.id}</div></div>
    </div></td>
    <td class="c-muted">\${d.doc}</td>
    <td>\${d.equipo}</td>
    <td><span class="badge \${BP[d.pos]||'b-activo'}">\${d.pos}</span></td>
    <td style="color:var(--accent);font-weight:700">#\${d.dorsal}</td>
    <td><span class="badge \${BJ[d.estado]}">\${d.estado}</span></td>
    <td><div class="action-btns">
      <button class="btn-edit" onclick="abrirJug('editar','\${d.id}')">✏️ Editar</button>
      <button class="btn-del" onclick="abrirDel('jug','\${d.id}')">🗑️</button>
    </div></td></tr>`).join('');
  document.getElementById('jug-cnt').textContent=lst.length+' jugadores';
  jugStats();
}
function filtrarJug(){
  const t=document.getElementById('jug-bus').value.toLowerCase();
  const eq=document.getElementById('jug-fEq').value;
  const pos=document.getElementById('jug-fPos').value;
  const est=document.getElementById('jug-fEst').value;
  renderJug(jugadores.filter(d=>(d._raw.nomJugador.toLowerCase().includes(t)||d._raw.documento.includes(t))&&(eq===''||d._raw.nomEquipo===eq)&&(pos===''||d.pos===pos)&&(est===''||d.estado===est)));
}
async function cargarJugadores(){
  const r=await api('jugadores');
  if(!r.exito){mostrarErrorApi(r);return;}
  jugadores=r.datos.map(x=>({id:codigo('J',x.idJugador),nom:esc(x.nomJugador),doc:esc(x.documento),equipo:esc(x.nomEquipo||'Sin equipo'),
    pos:x.posicion,dorsal:x.dorsal,estado:x.estadoJugador,_raw:x}));
  filtrarJug();
}
function abrirJug(modo,id=null){
  jugEdit=modo==='editar';jugId=id;
  ['jug-fNom','jug-fDoc','jug-fCorreo','jug-fFecha','jug-fDorsal','jug-fEqF','jug-fPosF'].forEach(x=>ponerValor(x,''));
  ponerValor('jug-fEstF','Activo');
  if(jugEdit&&id){
    const d=jugadores.find(x=>x.id===id);
    if(d){const j=d._raw;document.getElementById('jug-mTit').textContent='✏️ Editar Jugador';
      ponerValor('jug-fNom',j.nomJugador);ponerValor('jug-fDoc',j.documento);ponerValor('jug-fCorreo',j.correoJugador);
      ponerValor('jug-fFecha',j.fechaNacimiento);ponerValor('jug-fEqF',j.idEquipo);ponerValor('jug-fPosF',j.posicion);
      ponerValor('jug-fDorsal',j.dorsal);ponerValor('jug-fEstF',j.estadoJugador);}
  }else{document.getElementById('jug-mTit').textContent='➕ Nuevo Jugador';}
  document.getElementById('modalJug').classList.add('show');
}
async function guardarJug(){
  const nom=valorCampo('jug-fNom'),doc=valorCampo('jug-fDoc'),equipo=valorCampo('jug-fEqF'),pos=valorCampo('jug-fPosF'),dorsal=valorCampo('jug-fDorsal');
  if(!nom||!doc||!equipo||!pos||!dorsal){mostrarToast('⚠️ Nombre, documento, equipo, posición y dorsal son obligatorios.',true);return;}
  const cuerpo={nomJugador:nom,documento:doc,correoJugador:valorCampo('jug-fCorreo'),fechaNacimiento:valorCampo('jug-fFecha'),
    idEquipo:equipo,posicion:pos,dorsal:dorsal,estadoJugador:valorCampo('jug-fEstF')};
  const d=jugEdit?jugadores.find(x=>x.id===jugId):null;
  const r=d?await api('jugadores/'+d._raw.idJugador,'PUT',cuerpo):await api('jugadores','POST',cuerpo);
  if(!r.exito){mostrarErrorApi(r);return;}
  cerrarModal('modalJug');mostrarToast('✅ '+r.mensaje);cargarJugadores();cargarEquipos();
}

// ========== ELIMINAR COMPARTIDO ==========
let delTipo=null,delId=null;
function abrirDel(tipo,id){
  delTipo=tipo;delId=id;
  const d=tipo==='eq'?equipos.find(x=>x.id===id):jugadores.find(x=>x.id===id);
  const nombre=d?(tipo==='eq'?d._raw.nomEquipo:d._raw.nomJugador):'';
  document.getElementById('delMsg').textContent='¿Eliminar "'+nombre+'"? Esta acción no se puede deshacer.';
  document.getElementById('modalDel').classList.add('show');
}
async function confirmarDel(){
  const esEquipo=delTipo==='eq';
  const d=esEquipo?equipos.find(x=>x.id===delId):jugadores.find(x=>x.id===delId);
  if(!d)return;
  const r=esEquipo?await api('equipos/'+d._raw.idEquipo,'DELETE'):await api('jugadores/'+d._raw.idJugador,'DELETE');
  cerrarModal('modalDel');
  if(!r.exito){mostrarErrorApi(r);return;}
  mostrarToast('🗑️ '+r.mensaje);await cargarEquipos();cargarJugadores();
}

// Botón nuevo dinámico según pestaña activa
function abrirModalActivo(){
  const tabActiva=document.querySelector('.tab.active').dataset.tab;
  if(tabActiva==='equipos') abrirEq('crear');
  else abrirJug('crear');
}

// Cambiar label del botón al cambiar tab (solo si el rol puede modificar ese módulo)
document.querySelectorAll('.tab').forEach(t=>{
  t.addEventListener('click',()=>{
    if(t.dataset.tab==='equipos') mostrarBotonNuevo('equipos','+ Nuevo Equipo');
    else mostrarBotonNuevo('jugadores','+ Nuevo Jugador');
  });
});

// Init: sesión (permisos) -> canchas y delegados para los selects -> datos
async function iniciar(){
  await cargarSesion();
  aplicarPermiso('zona-equipos','equipos');aplicarPermiso('zona-jugadores','jugadores');
  mostrarBotonNuevo('equipos','+ Nuevo Equipo');
  const [canchas,usuarios]=await Promise.all([api('canchas'),api('usuarios')]);
  if(canchas.exito)llenarSelect('eq-fSede',canchas.datos,x=>x.idCancha,x=>x.nomCancha,'Sin sede');
  if(usuarios.exito)llenarSelect('eq-fDel',usuarios.datos.filter(u=>u.estadoUsuario==='Activo'),x=>x.idUsuario,x=>x.nomUsuario+' ('+x.nomRol+')','Sin delegado');
  await cargarEquipos();
  cargarJugadores();
}
iniciar();
</script>
</body></html>