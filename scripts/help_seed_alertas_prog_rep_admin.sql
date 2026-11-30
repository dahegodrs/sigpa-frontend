-- Alertas, Programación, Reportes y Administración para /ayuda

-- ── ALERTAS ───────────────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('alertas','Centro de Alertas',
$$<h3>Centro de Alertas</h3>
<p>El módulo <strong>Alertas</strong> notifica automáticamente cuando un documento está próximo a vencer o ya venció. Puedes revisar, marcar como leídas y descartar las alertas desde esta pantalla.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/alertas</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:5px;font-weight:700;color:#111;margin-bottom:10px">
      <svg viewBox="0 0 24 24" width="15" height="15" fill="#DA151C"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.9 2 2 2zm6-6v-5c0-3.07-1.63-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.64 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z"/></svg>
      Centro de Alertas
      <span style="background:#DA151C;color:#fff;border-radius:999px;padding:1px 8px;font-size:10px;margin-left:3px">5 sin leer</span>
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:6px;margin-bottom:10px">
      <div style="background:#fef2f2;border-radius:7px;padding:8px;text-align:center;border:1px solid #fecaca"><div style="font-size:15px;font-weight:800;color:#da151c">3</div><div style="font-size:9px;color:#991b1b">Críticas</div></div>
      <div style="background:#fff7ed;border-radius:7px;padding:8px;text-align:center;border:1px solid #fed7aa"><div style="font-size:15px;font-weight:800;color:#c2410c">2</div><div style="font-size:9px;color:#9a3412">Altas</div></div>
      <div style="background:#fffbeb;border-radius:7px;padding:8px;text-align:center;border:1px solid #fde68a"><div style="font-size:15px;font-weight:800;color:#b45309">5</div><div style="font-size:9px;color:#92400e">Medias</div></div>
      <div style="background:#f0fdf4;border-radius:7px;padding:8px;text-align:center;border:1px solid #bbf7d0"><div style="font-size:15px;font-weight:800;color:#16a34a">1</div><div style="font-size:9px;color:#166534">Informativas</div></div>
    </div>
    <div style="background:#fff;border:1px solid #fecaca;border-left:4px solid #DA151C;border-radius:7px;padding:10px;margin-bottom:6px;display:flex;justify-content:space-between;align-items:center">
      <div>
        <div style="font-size:11px;font-weight:700;color:#111">Tecnomecánica vencida — OFK474</div>
        <div style="font-size:10px;color:#666">Crítico · 09 nov 2026</div>
      </div>
      <div style="font-size:10px;color:#DA151C;font-weight:600;cursor:pointer">Descartar</div>
    </div>
    <div style="background:#fff;border:1px solid #fde68a;border-left:4px solid #f59e0b;border-radius:7px;padding:10px;display:flex;justify-content:space-between;align-items:center">
      <div>
        <div style="font-size:11px;font-weight:700;color:#111">SOAT vence en 7 días — ODR558</div>
        <div style="font-size:10px;color:#666">Alto · 10 nov 2026</div>
      </div>
      <div style="font-size:10px;color:#666;font-weight:600;cursor:pointer">Marcar leída</div>
    </div>
  </div>
</div>

<h4>Reglas de notificación automática</h4>
<div class="flow-tags">
  <span class="flow-tag">45 días → Preventiva</span>
  <span class="flow-tag">30 días → Importante</span>
  <span class="flow-tag">15 días → Prioritaria</span>
  <span class="flow-tag">7 días → Urgente</span>
  <span class="flow-tag">0 días → Crítica</span>
</div>

<ul>
  <li><strong>Marcar leída:</strong> la alerta deja de aparecer en el contador del menú pero permanece en el listado.</li>
  <li><strong>Descartar:</strong> la alerta se elimina del Centro. Si el documento sigue vencido, el sistema puede volver a generarla.</li>
  <li><strong>Ejecutar revisión ahora:</strong> fuerza la verificación inmediata sin esperar el proceso automático nocturno.</li>
</ul>

<div class="note note-tip"><span class="note-label">Consejo</span>Configura reglas de alerta desde el panel "Reglas de Notificación" al final de esta misma pantalla. El Administrador puede agregar o quitar umbrales según la política de la entidad.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();


-- ── PROGRAMACIÓN ──────────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('programacion','Programación Diaria',
$$<h3>Programación Diaria de Vehículos</h3>
<p>El módulo <strong>Programación</strong> gestiona la asignación de vehículos y conductores para cada día (Formato 15-FR-36). Las dependencias pueden solicitar vehículos y el Administrador los aprueba y programa desde aquí.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/programaciones</span></div>
  <div style="padding:12px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:5px;font-weight:700;color:#111;margin-bottom:10px">
      <svg viewBox="0 0 24 24" width="14" height="14" fill="#DA151C"><path d="M20 3h-1V1h-2v2H7V1H5v2H4c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 18H4V8h16v13z"/></svg>
      Programación Diaria
      <span style="background:#f59e0b;color:#fff;border-radius:999px;padding:1px 8px;font-size:10px;margin-left:3px">12 días con solicitudes pendientes</span>
    </div>
    <div style="display:grid;grid-template-columns:repeat(7,1fr);gap:4px">
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">LUN</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">MAR</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">MIÉ</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">JUE</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">VIE</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">SÁB</div>
      <div style="text-align:center;font-size:9px;font-weight:700;color:#666;padding:3px">DOM</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px">1<br/><span style="color:#16a34a;font-size:9px">●7</span></div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px">2<br/><span style="color:#16a34a;font-size:9px">●8</span></div>
      <div style="background:#fef2f2;border:1px solid #fecaca;border-radius:5px;padding:5px;text-align:center;font-size:10px;font-weight:700">3<br/><span style="color:#da151c;font-size:9px">●9</span></div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px">4<br/><span style="color:#16a34a;font-size:9px">●13</span></div>
      <div style="background:#fff;border:2px solid #DA151C;border-radius:5px;padding:5px;text-align:center;font-size:10px;font-weight:700;color:#DA151C">5<br/><span style="color:#16a34a;font-size:9px">●5</span></div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px">6<br/><span style="color:#16a34a;font-size:9px">●2</span></div>
      <div style="background:#f9fafb;border:1px dashed #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px;color:#ccc">7</div>
    </div>
  </div>
</div>

<h4>Cómo gestionar una programación</h4>
<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Selecciona el día en el calendario</div><div class="step-text">Los días en <strong style="color:#da151c">rojo</strong> tienen solicitudes pendientes de resolver. Haz clic para abrir esa programación.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Revisa las solicitudes de vehículo</div><div class="step-text">Las filas que vienen del formulario de solicitud muestran el icono de persona azul. Puedes <strong>Aprobar</strong> o <strong>Rechazar</strong> cada una.</div></div></div>
<div class="step"><div class="step-num">3</div><div class="step-body"><div class="step-title">Asigna vehículo y conductor</div><div class="step-text">Para aprobar, primero selecciona la placa del vehículo y el conductor disponible en los desplegables de esa fila.</div></div></div>
<div class="step"><div class="step-num">4</div><div class="step-body"><div class="step-title">Guarda los cambios</div><div class="step-text">Haz clic en <strong>"Guardar cambios"</strong>. El sistema envía automáticamente un correo a los solicitantes con el resultado de su solicitud.</div></div></div>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/programaciones/22</span></div>
  <div style="padding:12px;background:#f9fafb;font-size:12px">
    <div style="font-weight:700;color:#111;margin-bottom:8px">VIERNES, 2 DE OCTUBRE DE 2026 · 15-FR-36</div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:7px;overflow:hidden">
      <div style="display:grid;grid-template-columns:60px 80px 80px 1fr 70px;padding:5px 10px;font-size:9px;font-weight:700;color:#666;border-bottom:1px solid #eee;text-transform:uppercase">
        <span>Vehículo</span><span>Conductor</span><span>Hora</span><span>Dependencia</span><span>Estado</span>
      </div>
      <div style="display:grid;grid-template-columns:60px 80px 80px 1fr 70px;padding:7px 10px;font-size:10px;border-bottom:1px solid #f5f5f5;background:#f0fdf4">
        <span style="color:#DA151C;font-weight:700">OFK198</span><span>M. PARRA</span><span>15:00 CITI</span><span>Sec. Educación</span>
        <span style="color:#16a34a;font-weight:700;font-size:9px">Aprobada</span>
      </div>
      <div style="display:grid;grid-template-columns:60px 80px 80px 1fr 70px;padding:7px 10px;font-size:10px;background:#fef2f2">
        <span style="color:#DA151C;font-weight:700">— —</span><span>DISPONIBLE</span><span>08:00</span><span>Sec. Ambiente</span>
        <span style="color:#f59e0b;font-weight:700;font-size:9px">En espera</span>
      </div>
