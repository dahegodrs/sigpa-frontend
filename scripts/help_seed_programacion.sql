-- Sección: Programación Diaria (completa)
INSERT INTO help_content (section_id, title, content) VALUES ('programacion','Programación Diaria',
$$<h3>Programación Diaria de Vehículos</h3>
<p>El módulo <strong>Programación</strong> gestiona la asignación de vehículos y conductores para cada día — Formato 15-FR-36. Las dependencias solicitan vehículos y el Administrador los aprueba y programa aquí.</p>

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
      <div style="background:#fff;border:2px solid #DA151C;border-radius:5px;padding:5px;text-align:center;font-size:10px;font-weight:700;color:#DA151C">Hoy<br/><span style="color:#16a34a;font-size:9px">●5</span></div>
      <div style="background:#f9fafb;border:1px dashed #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px;color:#ccc">6</div>
      <div style="background:#f9fafb;border:1px dashed #e0e0e0;border-radius:5px;padding:5px;text-align:center;font-size:10px;color:#ccc">7</div>
    </div>
  </div>
</div>

<h4>Días con solicitudes pendientes</h4>
<p>Los días marcados en <strong style="color:#da151c">rojo</strong> en el calendario tienen solicitudes de vehículo que el Administrador aún no ha resuelto. Haz clic en ese día para abrirlo.</p>

<h4>Cómo gestionar una programación</h4>
<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Abre el día con solicitudes pendientes</div><div class="step-text">Haz clic en el día rojo del calendario. Verás la lista de filas: las filas de solicitud tienen el ícono de persona azul.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Asigna vehículo y conductor</div><div class="step-text">Haz clic en <strong>Editar</strong> y selecciona la placa y el conductor disponible en los desplegables de la fila pendiente.</div></div></div>
<div class="step"><div class="step-num">3</div><div class="step-body"><div class="step-title">Aprueba o rechaza la solicitud</div><div class="step-text">Usa los botones ✅ / ❌ para aprobar (asignando vehículo y conductor) o rechazar la solicitud con un motivo.</div></div></div>
<div class="step"><div class="step-num">4</div><div class="step-body"><div class="step-title">Guarda los cambios</div><div class="step-text">Haz clic en <strong>"Guardar cambios"</strong>. El sistema envía automáticamente un correo a cada solicitante con el resultado.</div></div></div>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/programaciones/22/editar</span></div>
  <div style="padding:12px;background:#f9fafb;font-size:11px">
    <div style="font-weight:700;color:#111;margin-bottom:8px">Editar Programación · 2 oct 2026 · 15-FR-36</div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:7px;overflow:hidden">
      <div style="display:grid;grid-template-columns:60px 70px 1fr 1fr 85px;padding:5px 10px;font-size:9px;font-weight:700;color:#666;border-bottom:1px solid #eee;text-transform:uppercase">
        <span>Vehículo</span><span>Conductor</span><span>Dependencia</span><span>Horario</span><span>Estado sol.</span>
      </div>
      <div style="display:grid;grid-template-columns:60px 70px 1fr 1fr 85px;padding:7px 10px;font-size:10px;border-bottom:1px solid #f5f5f5;background:#eff6ff">
        <span style="color:#DA151C;font-weight:700">OFK198</span><span>M.PARRA</span><span>Sec. Educación</span><span>15:00 - CITI</span>
        <span style="background:#dcfce7;color:#16a34a;font-size:9px;padding:2px 6px;border-radius:999px;font-weight:700">Aprobada</span>
      </div>
      <div style="display:grid;grid-template-columns:60px 70px 1fr 1fr 85px;padding:7px 10px;font-size:10px;background:#fef2f2">
        <span style="color:#aaa">— —</span><span style="color:#aaa">DISPONIBLE</span><span>Sec. Ambiente</span><span>08:00 - Sec.Amb.</span>
        <span style="background:#fef3c7;color:#b45309;font-size:9px;padding:2px 6px;border-radius:999px;font-weight:700">En espera ✅ ❌</span>
      </div>
    </div>
    <div style="text-align:right;margin-top:10px">
      <span style="background:#DA151C;color:#fff;padding:6px 14px;border-radius:6px;font-size:11px;font-weight:700">Guardar cambios</span>
    </div>
  </div>
</div>

<div class="note note-info"><span class="note-label">Información</span>Las filas marcadas con el ícono azul vienen del formulario de solicitud de vehículo. Las filas sin ícono fueron creadas directamente por el Administrador.</div>
<div class="note note-tip"><span class="note-label">Consejo</span>Puedes generar el PDF oficial (Formato 15-FR-36) desde el botón <strong>"Generar PDF"</strong> en la vista de detalle del día.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();
