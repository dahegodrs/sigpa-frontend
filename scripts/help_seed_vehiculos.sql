-- Sección: Vehículos y Documentos (completo con wireframe ficha)
INSERT INTO help_content (section_id, title, content) VALUES ('vehiculos-docs','Vehículos y Documentos',
$$<h3>Gestión de Vehículos y Documentos</h3>
<p>El módulo <strong>Vehículos</strong> es el núcleo del sistema. Registra la información técnica de cada unidad y controla sus documentos obligatorios: SOAT, Tecnomecánica y Póliza de seguros.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/vehiculos</span></div>
  <div style="padding:12px;background:#f9fafb;font-size:12px">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px">
      <div style="font-weight:700;color:#111;display:flex;align-items:center;gap:5px">
        <svg viewBox="0 0 24 24" width="14" height="14" fill="#DA151C"><path d="M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99z"/></svg>
        Vehículos <span style="background:#DA151C;color:#fff;border-radius:999px;padding:1px 7px;font-size:10px;margin-left:3px">159</span>
      </div>
      <div style="background:#DA151C;color:#fff;padding:4px 10px;border-radius:6px;font-size:11px;font-weight:700">+ Nuevo vehículo</div>
    </div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:7px;overflow:hidden">
      <div style="display:grid;grid-template-columns:75px 85px 1fr 95px 65px;padding:5px 10px;font-size:10px;font-weight:700;color:#666;border-bottom:1px solid #eee;text-transform:uppercase">
        <span>Placa</span><span>Tipo</span><span>Dependencia</span><span>Documentos</span><span>Estado</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 95px 65px;padding:7px 10px;font-size:11px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:700;color:#DA151C">OFK198</span><span>Camión</span><span>Secretaría General</span>
        <span style="color:#16a34a;font-weight:600">Vigente</span><span style="color:#16a34a">Activo</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 95px 65px;padding:7px 10px;font-size:11px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:700;color:#DA151C">ODR786</span><span>Camioneta</span><span>Ciudad Univ.</span>
        <span style="color:#f59e0b;font-weight:600">Por vencer</span><span style="color:#16a34a">Activo</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 95px 65px;padding:7px 10px;font-size:11px">
        <span style="font-weight:700;color:#DA151C">OCF223</span><span>Camioneta</span><span>Secretaría Amb.</span>
        <span style="color:#da151c;font-weight:600">Vencido</span><span style="color:#16a34a">Activo</span>
      </div>
    </div>
  </div>
</div>

<h4>Ficha de vehículo con documentos</h4>
<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/vehiculos/4</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:10px;margin-bottom:12px">
      <div style="width:40px;height:40px;border-radius:50%;background:#DA151C;display:flex;align-items:center;justify-content:center">
        <svg viewBox="0 0 24 24" width="20" height="20" fill="white"><path d="M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99z"/></svg>
      </div>
      <div>
        <div style="font-weight:800;font-size:16px;color:#111">OFK198 <span style="background:#dcfce7;color:#16a34a;font-size:11px;font-weight:600;padding:2px 8px;border-radius:999px;margin-left:4px">Activo</span></div>
        <div style="font-size:11px;color:#666">CAMIÓN · FORD RANGER · 2021</div>
      </div>
    </div>
    <div style="font-weight:700;font-size:12px;color:#333;margin-bottom:6px">Documentos del vehículo</div>
    <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:8px">
      <div style="background:#fff;border:2px solid #22c55e;border-radius:8px;padding:10px;text-align:center">
        <div style="font-size:10px;font-weight:700;color:#16a34a;text-transform:uppercase;margin-bottom:4px">SOAT</div>
        <div style="background:#dcfce7;color:#16a34a;font-size:10px;font-weight:700;padding:2px 8px;border-radius:999px;display:inline-block">Vigente</div>
        <div style="font-size:10px;color:#666;margin-top:4px">Vence: 18/03/2027</div>
      </div>
      <div style="background:#fff;border:2px solid #f59e0b;border-radius:8px;padding:10px;text-align:center">
        <div style="font-size:10px;font-weight:700;color:#b45309;text-transform:uppercase;margin-bottom:4px">Tecnomecánica</div>
        <div style="background:#fef3c7;color:#b45309;font-size:10px;font-weight:700;padding:2px 8px;border-radius:999px;display:inline-block">Por vencer</div>
        <div style="font-size:10px;color:#666;margin-top:4px">Vence: 15/01/2027</div>
      </div>
      <div style="background:#fff;border:2px solid #22c55e;border-radius:8px;padding:10px;text-align:center">
        <div style="font-size:10px;font-weight:700;color:#16a34a;text-transform:uppercase;margin-bottom:4px">Póliza</div>
        <div style="background:#dcfce7;color:#16a34a;font-size:10px;font-weight:700;padding:2px 8px;border-radius:999px;display:inline-block">Vigente</div>
        <div style="font-size:10px;color:#666;margin-top:4px">Vence: 30/06/2027</div>
      </div>
    </div>
    <div style="margin-top:10px;text-align:right">
      <span style="background:#DA151C;color:#fff;padding:5px 12px;border-radius:6px;font-size:11px;font-weight:700">
        <svg viewBox="0 0 24 24" width="12" height="12" fill="white" style="vertical-align:middle;margin-right:3px"><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 3c1.93 0 3.5 1.57 3.5 3.5S13.93 13 12 13s-3.5-1.57-3.5-3.5S10.07 6 12 6zm7 13H5v-.23c0-.62.28-1.2.76-1.58C7.47 15.82 9.64 15 12 15s4.53.82 6.24 2.19c.48.38.76.97.76 1.58V19z"/></svg>
        Subir documento
      </span>
    </div>
  </div>
</div>

<h4>Estados de los documentos</h4>
<ul>
  <li><strong style="color:#16a34a">Vigente:</strong> más de 45 días antes del vencimiento.</li>
  <li><strong style="color:#f59e0b">Próximo a vencer:</strong> dentro del rango de alerta configurado.</li>
  <li><strong style="color:#da151c">Vencido:</strong> la fecha de vencimiento ya pasó.</li>
  <li><strong style="color:#666">Pendiente:</strong> el documento aún no ha sido cargado.</li>
</ul>

<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Busca el vehículo</div><div class="step-text">Usa el buscador por placa o los filtros de dependencia, tipo y estado.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Abre la ficha</div><div class="step-text">Haz clic sobre la placa para ver la ficha completa con sus documentos.</div></div></div>
<div class="step"><div class="step-num">3</div><div class="step-body"><div class="step-title">Sube un documento</div><div class="step-text">Haz clic en "Subir documento", elige el tipo, ingresa las fechas y adjunta el PDF. El sistema lo guarda en Google Drive automáticamente.</div></div></div>

<div class="note note-warn"><span class="note-label">Importante</span>Los archivos se almacenan en Google Drive institucional. Sube siempre archivos en formato PDF legibles.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();
