<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es"><head><meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>CDGM - Pagos</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/pagos.css"><link rel="stylesheet" href="${pageContext.request.contextPath}/css/theme.css">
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
    <rect x="1380" y="360" width="60" height="180" stroke-width="4"/>
    <line x1="1395" y1="360" x2="1395" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1410" y1="360" x2="1410" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
    <line x1="1425" y1="360" x2="1425" y2="540" stroke-width="1" stroke-dasharray="5,4"/>
  </g>
</svg>
<div class="app-layout">
<aside class="sidebar">
        <div class="sidebar-brand"><img src="${pageContext.request.contextPath}/img/logo.png" class="brand-logo"/>
        <div><span class="brand-name">CDGM FUTSAL</span><span class="brand-sub">Gestión de Torneos</span></div></div>
        <nav class="sidebar-nav"><a href="${pageContext.request.contextPath}/dashboard" class="menu-item" id="mi-panel"><span class="menu-icon">🏠</span><span class="menu-label">Panel</span></a><a href="${pageContext.request.contextPath}/equipos" class="menu-item" id="mi-equipos"><span class="menu-icon">⚽</span><span class="menu-label">Equipos y Jugadores</span></a><a href="${pageContext.request.contextPath}/inscripciones" class="menu-item" id="mi-inscripciones"><span class="menu-icon">📋</span><span class="menu-label">Inscripciones</span></a><a href="${pageContext.request.contextPath}/pagos" class="menu-item active" id="mi-pagos"><span class="menu-icon">💳</span><span class="menu-label">Pagos</span></a></nav>
        <div class="sidebar-footer"><a href="${pageContext.request.contextPath}/logout" class="menu-item" style="text-decoration:none;"><span class="menu-icon">🚪</span><span class="menu-label">Cerrar Sesión</span></a></div>
    </aside>
<header class="topbar">
        <div><div class="topbar-title">Pagos</div><div class="topbar-sub">Pagos de inscripción de los equipos.</div></div>
        <div class="topbar-actions">
            <button class="topbar-btn"><span>🔔</span><span class="notif-badge">3</span></button>
            <button class="topbar-btn">⚙️</button>
            <div class="topbar-avatar">A</div>
        </div>
    </header>
<main class="main-content">

  <div class="page-header-row">
    <div class="page-header">
      <h2>Pagos</h2>
      <p>Registra y controla los pagos de inscripción de los equipos.</p>
    </div>
    <button class="btn btn-primary" id="btnNuevo" onclick="abrirModal('crear')" style="display:none">+ Registrar Pago</button>
  </div>

  <!-- TAB PAGOS -->
  <div class="tab-content active" id="tab-pagos">
    <div class="resumen-grid">
      <div class="resumen-card"><div class="resumen-val c-green" id="pag-rec">$450.000</div><div class="resumen-label">Total Recaudado</div></div>
      <div class="resumen-card"><div class="resumen-val c-yellow" id="pag-pend">$300.000</div><div class="resumen-label">Pendiente por Cobrar</div></div>
      <div class="resumen-card"><div class="resumen-val c-blue" id="pag-tot">6</div><div class="resumen-label">Total Registros</div></div>
    </div>
    <div class="stats-grid">
      <div class="stat-card"><span class="stat-label">Confirmados</span><span class="stat-value c-green" id="pag-st1">3</span></div>
      <div class="stat-card"><span class="stat-label">Pendientes</span><span class="stat-value c-yellow" id="pag-st2">2</span></div>
      <div class="stat-card"><span class="stat-label">Anulados</span><span class="stat-value c-red" id="pag-st3">1</span></div>
      <div class="stat-card"><span class="stat-label">Total Registros</span><span class="stat-value c-blue" id="pag-st4">6</span></div>
    </div>
    <div class="filtros">
      <input class="search-box" id="pag-bus" placeholder="🔍 Buscar por equipo o comprobante..." oninput="filtrarPag()"/>
      <select class="filter-select" id="pag-fEst" onchange="filtrarPag()">
        <option value="">Todos los estados</option>
        <option>Pagado</option><option>Pendiente</option><option>Anulado</option>
      </select>
    </div>
    <div class="card">
      <div class="card-head"><h3>Registro de Pagos</h3><span id="pag-cnt">6 pagos</span></div>
      <table>
        <thead><tr><th>ID</th><th>Equipo</th><th>Torneo</th><th>Monto</th><th>Método</th><th>Comprobante</th><th>Fecha</th><th>Estado</th><th>Acciones</th></tr></thead>
        <tbody id="pag-tbl"></tbody>
      </table>
    </div>
  </div>


</main>
</div>

<!-- MODAL PAGO -->
<div class="modal-overlay" id="modalPag">
<div class="modal">
  <div class="modal-head">
    <div><h2 id="pag-mTit">➕ Registrar Pago</h2><p>Registra el pago de inscripción del equipo.</p></div>
    <button class="modal-close" onclick="cerrarModal('modalPag')">✕</button>
  </div>
  <div class="modal-body">
    <div class="form-grid">
      <div class="form-group" style="grid-column:1/-1"><label>Inscripción (id_inscripcion)</label><small>Equipo — torneo</small>
        <select class="form-select" id="pag-fIns"><option value="">Seleccione inscripción...</option></select>
      </div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Monto (monto_pago)</label><input class="form-input" id="pag-fMonto" placeholder="Ej: 150000" type="number" min="0"/></div>
      <div class="form-group"><label>Método de pago</label>
        <select class="form-select" id="pag-fMetodo"><option value="PSE">PSE</option><option value="Transferencia">Transferencia</option><option value="Efectivo">Efectivo</option><option value="Nequi">Nequi</option><option value="Daviplata">Daviplata</option></select>
      </div>
    </div>
    <div class="form-grid">
      <div class="form-group"><label>Comprobante (comp_pago)</label><input class="form-input" id="pag-fComp" placeholder="Ej: PSE-2026-001"/></div>
      <div class="form-group"><label>Fecha de pago</label><input class="form-input" id="pag-fFecha" type="date"/></div>
    </div>
    <div class="form-grid" style="grid-template-columns:1fr">
      <div class="form-group"><label>Estado (estado_pago)</label>
        <select class="form-select" id="pag-fEst2"><option value="Pendiente">⏳ Pendiente</option><option value="Pagado">✅ Pagado</option><option value="Anulado">❌ Anulado</option></select>
      </div>
    </div>
  </div>
  <div class="modal-foot">
    <button class="btn-cancel" onclick="cerrarModal('modalPag')">Cancelar</button>
    <button class="btn-save" onclick="guardarPag()">Guardar Pago</button>
  </div>
</div></div>

<!-- MODAL ELIMINAR -->
<div class="modal-overlay" id="modalDel">
<div class="modal m-danger" style="max-width:420px;">
  <div class="modal-head"><div><h2 style="color:var(--red)">🗑️ Eliminar Pago</h2><p id="delMsg">¿Seguro?</p></div>
  <button class="modal-close" onclick="cerrarModal('modalDel')">✕</button></div>
  <div class="modal-foot"><button class="btn-cancel" onclick="cerrarModal('modalDel')">Cancelar</button><button class="btn-danger" onclick="confirmarDel()">Sí, eliminar</button></div>
</div></div>

<div class="toast" id="toast"></div>
<script>

function cerrarModal(id){document.getElementById(id).classList.remove('show');}
function mostrarToast(msg,err=false){const t=document.getElementById('toast');t.textContent=msg;t.className='toast show'+(err?' error':'');setTimeout(()=>t.className='toast',3000);}


// ====== PAGOS ======
// Taller 2: datos de MySQL (GET /api/pagos, /api/inscripciones).
const BPE={Pagado:'b-pagado',Pendiente:'b-pendiente',Anulado:'b-anulado'};
let pagos=[];
let pagEdit=false,pagId=null,delId=null;
function fmt(n){return '$'+Number(n||0).toLocaleString('es-CO');}
function pagStats(){
  const rec=pagos.filter(d=>d.estado==='Pagado').reduce((a,d)=>a+d.monto,0);
  const pend=pagos.filter(d=>d.estado==='Pendiente').reduce((a,d)=>a+d.monto,0);
  document.getElementById('pag-rec').textContent=fmt(rec);
  document.getElementById('pag-pend').textContent=fmt(pend);
  document.getElementById('pag-tot').textContent=pagos.length;
  document.getElementById('pag-st1').textContent=pagos.filter(d=>d.estado==='Pagado').length;
  document.getElementById('pag-st2').textContent=pagos.filter(d=>d.estado==='Pendiente').length;
  document.getElementById('pag-st3').textContent=pagos.filter(d=>d.estado==='Anulado').length;
  document.getElementById('pag-st4').textContent=pagos.length;
}
function renderPag(lst){
  document.getElementById('pag-tbl').innerHTML=lst.map(d=>`<tr>
    <td class="c-muted">\${d.id}</td>
    <td><b>\${d.equipo}</b></td>
    <td class="c-muted" style="font-size:12px">\${d.torneo}</td>
    <td style="color:var(--green);font-weight:700">\${fmt(d.monto)}</td>
    <td class="c-muted">\${d.metodo}</td>
    <td class="c-muted" style="font-size:12px">\${d.comp}</td>
    <td class="c-muted">\${d.fecha}</td>
    <td><span class="badge \${BPE[d.estado]}">\${d.estado}</span></td>
    <td><div class="action-btns">
      \${d.estado==='Pendiente'?`<button class="btn-confirmar" onclick="confirmarPago('\${d.id}')">✅</button>`:''}
      <button class="btn-edit" onclick="abrirModal('editar','\${d.id}')">✏️</button>
      <button class="btn-del" onclick="abrirDel('\${d.id}')">🗑️</button>
    </div></td></tr>`).join('');
  document.getElementById('pag-cnt').textContent=lst.length+' pagos';pagStats();
}
function filtrarPag(){
  const t=document.getElementById('pag-bus').value.toLowerCase();
  const e=document.getElementById('pag-fEst').value;
  renderPag(pagos.filter(d=>(d._raw.nomEquipo.toLowerCase().includes(t)||String(d._raw.compPago||'').toLowerCase().includes(t))&&(e===''||d.estado===e)));
}
async function cargarPagos(){
  const r=await api('pagos');
  if(!r.exito){mostrarErrorApi(r);return;}
  pagos=r.datos.map(x=>({id:codigo('P',x.idPago,3),equipo:esc(x.nomEquipo),torneo:esc(x.nomTorneo),monto:Number(x.montoPago),metodo:esc(x.metodoPago),
    comp:esc(x.compPago||'—'),fecha:fechaCorta(x.fechaPago),estado:x.estadoPago,_raw:x}));
  filtrarPag();
}
async function confirmarPago(id){
  const d=pagos.find(x=>x.id===id);if(!d)return;
  const r=await api('pagos/'+d._raw.idPago,'PUT',Object.assign({},d._raw,{estadoPago:'Pagado'}));
  if(!r.exito){mostrarErrorApi(r);return;}
  mostrarToast('✅ Pago confirmado.');cargarPagos();
}
function abrirModal(modo,id=null){
  pagEdit=modo==='editar';pagId=id;
  ['pag-fIns','pag-fMonto','pag-fComp'].forEach(x=>ponerValor(x,''));
  ponerValor('pag-fMetodo','PSE');ponerValor('pag-fEst2','Pendiente');ponerValor('pag-fFecha',hoyIso());
  if(pagEdit&&id){const d=pagos.find(x=>x.id===id);if(d){const p=d._raw;document.getElementById('pag-mTit').textContent='✏️ Editar Pago';
    ponerValor('pag-fIns',p.idInscripcion);ponerValor('pag-fMonto',p.montoPago);ponerValor('pag-fMetodo',p.metodoPago);
    ponerValor('pag-fComp',p.compPago);ponerValor('pag-fFecha',p.fechaPago);ponerValor('pag-fEst2',p.estadoPago);}}
  else{document.getElementById('pag-mTit').textContent='➕ Registrar Pago';}
  document.getElementById('modalPag').classList.add('show');
}
async function guardarPag(){
  const ins=valorCampo('pag-fIns'),monto=valorCampo('pag-fMonto');
  if(!ins||!monto){mostrarToast('⚠️ Inscripción y monto son obligatorios.',true);return;}
  const cuerpo={idInscripcion:ins,montoPago:monto,metodoPago:valorCampo('pag-fMetodo'),compPago:valorCampo('pag-fComp'),
    fechaPago:valorCampo('pag-fFecha'),estadoPago:valorCampo('pag-fEst2')};
  const d=pagEdit?pagos.find(x=>x.id===pagId):null;
  const r=d?await api('pagos/'+d._raw.idPago,'PUT',cuerpo):await api('pagos','POST',cuerpo);
  if(!r.exito){mostrarErrorApi(r);return;}
  cerrarModal('modalPag');mostrarToast('✅ '+r.mensaje);cargarPagos();
}
function abrirDel(id){delId=id;const d=pagos.find(x=>x.id===id);document.getElementById('delMsg').textContent='¿Eliminar el pago de "'+(d?d._raw.nomEquipo:'')+'"?';document.getElementById('modalDel').classList.add('show');}
async function confirmarDel(){
  const d=pagos.find(x=>x.id===delId);if(!d)return;
  const r=await api('pagos/'+d._raw.idPago,'DELETE');
  cerrarModal('modalDel');
  if(!r.exito){mostrarErrorApi(r);return;}
  mostrarToast('🗑️ '+r.mensaje);cargarPagos();
}
async function iniciar(){
  await cargarSesion();
  aplicarPermiso('tab-pagos','pagos');mostrarBotonNuevo('pagos','+ Registrar Pago');
  const ins=await api('inscripciones');
  if(ins.exito)llenarSelect('pag-fIns',ins.datos,x=>x.idInscripcion,x=>x.nomEquipo+' — '+x.nomTorneo+' ('+x.estadoInscripcion+')','Seleccione inscripción...');
  cargarPagos();
}
iniciar();
</script>
</body></html>