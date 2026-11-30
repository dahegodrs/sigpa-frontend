-- ============================================================
-- Seed adicional: secciones para el rol Solicitante
-- Ejecutar en Supabase SQL Editor
-- ============================================================

-- ── Sección: Solicitar Vehículo (rol Solicitante) ──────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'solicitar-vehiculo',
'Cómo solicitar un vehículo',
$$<h3>Solicitar un vehículo institucional</h3>
<p>Como <strong>Solicitante</strong>, puedes pedir el uso de un vehículo institucional para una actividad oficial. El Administrador recibirá tu solicitud y te confirmará la asignación.</p>

<h4>¿Cómo funciona el flujo?</h4>
<div class="flow-tags">
  <span class="flow-tag">1. Llenas el formulario</span>
  <span class="flow-tag">2. Administrador revisa</span>
  <span class="flow-tag">3. Aprueba o rechaza</span>
  <span class="flow-tag">4. Recibes notificación</span>
</div>

<h4>Paso a paso</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Ve a "Solicitar vehículo"</div>
    <div class="step-text">Haz clic en <strong>Solicitar vehículo</strong> en el menú lateral izquierdo.</div>
  </div>
</div>

<div class="mock-browser">
  <div class="mock-bar">
    <span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span>
    <span class="mock-url">sigpa-frontend.vercel.app/solicitar-vehiculo</span>
  </div>
  <div style="padding:20px;background:#f9fafb;min-height:120px;font-size:13px">
    <div style="font-weight:700;font-size:16px;margin-bottom:12px;color:#111">🚗 Solicitud de vehículo</div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px">
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#666">📅 Fecha del servicio</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#666">🚐 Tipo de vehículo</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#666">🕐 Hora de inicio</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#666">📍 Punto de encuentro</div>
    </div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#666;margin-top:10px">📝 Motivo del viaje...</div>
    <div style="margin-top:12px;text-align:right">
      <span style="background:#DA151C;color:#fff;padding:7px 18px;border-radius:6px;font-size:12px;font-weight:700">Enviar solicitud</span>
    </div>
  </div>
</div>

<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Llena todos los campos obligatorios</div>
    <div class="step-text">Ingresa la <strong>fecha del servicio</strong>, hora de inicio, hora de finalización, punto de encuentro, destino, actividad y motivo del viaje.</div>
  </div>
</div>

<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Haz clic en "Enviar solicitud"</div>
    <div class="step-text">Tu solicitud quedará registrada en el sistema. El Administrador la revisará y asignará un vehículo y conductor disponibles.</div>
  </div>
</div>

<div class="note note-info">
  <span class="note-label">ℹ️ Información</span>
  No se te asigna un vehículo específico al momento de la solicitud. El Administrador define cuál vehículo y qué conductor atiende cada servicio.
</div>

<div class="note note-warn">
  <span class="note-label">⚠️ Importante</span>
  Solo puedes solicitar servicios para fechas futuras. No se permiten solicitudes retroactivas.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;


-- ── Sección: Mis Solicitudes (rol Solicitante) ─────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'mis-solicitudes',
'Mis Solicitudes',
$$<h3>Seguimiento de tus solicitudes</h3>
<p>En <strong>Mis solicitudes</strong> puedes ver el historial de todos los vehículos que has solicitado y el estado actual de cada uno.</p>

<h4>Estados posibles de tu solicitud</h4>
<ul>
  <li>🕐 <strong>En espera de aprobación:</strong> el Administrador aún no ha revisado tu solicitud.</li>
  <li>✅ <strong>Aprobada:</strong> el Administrador asignó vehículo y conductor.</li>
  <li>❌ <strong>Rechazada:</strong> no fue posible atender tu solicitud (verás el motivo).</li>
  <li>🚫 <strong>Cancelada:</strong> tú mismo cancelaste la solicitud antes del servicio.</li>
</ul>

<div class="mock-browser">
  <div class="mock-bar">
    <span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span>
    <span class="mock-url">sigpa-frontend.vercel.app/mis-solicitudes</span>
  </div>
  <div style="padding:16px;background:#f9fafb;font-size:13px">
    <div style="font-weight:700;font-size:15px;margin-bottom:12px;color:#111">📋 Mis solicitudes</div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:8px;overflow:hidden">
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr 1fr;gap:0;border-bottom:1px solid #e0e0e0;padding:8px 12px;font-size:11px;font-weight:700;color:#666;text-transform:uppercase">
        <span>Fecha</span><span>Destino</span><span>Estado</span><span>Vehículo</span>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr 1fr;gap:0;padding:10px 12px;font-size:12px;border-bottom:1px solid #f0f0f0">
        <span>02 dic 2026</span><span>Gobernación</span>
        <span style="color:#16a34a;font-weight:600">✅ Aprobada</span>
        <span>ODR786</span>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr 1fr;gap:0;padding:10px 12px;font-size:12px;border-bottom:1px solid #f0f0f0">
        <span>05 dic 2026</span><span>Bogotá</span>
        <span style="color:#f59e0b;font-weight:600">🕐 En espera</span>
        <span style="color:#aaa">Sin asignar</span>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr 1fr;gap:0;padding:10px 12px;font-size:12px">
        <span>28 nov 2026</span><span>CITI</span>
        <span style="color:#da151c;font-weight:600">❌ Rechazada</span>
        <span style="color:#aaa">—</span>
      </div>
    </div>
  </div>
</div>

<h4>Cancelar una solicitud</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Encuentra la solicitud a cancelar</div>
    <div class="step-text">En la tabla de "Mis solicitudes", ubica la fila de la solicitud que deseas cancelar. Solo puedes cancelar solicitudes con fecha futura que estén <em>en espera</em> o <em>aprobadas</em>.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Haz clic en "Cancelar"</div>
    <div class="step-text">Aparece un botón <strong>Cancelar</strong> al lado de cada solicitud cancelable. Se mostrará una confirmación antes de proceder.</div>
  </div>
</div>

<div class="note note-tip">
  <span class="note-label">💡 Consejo</span>
  Si ya no necesitas el vehículo, cancela tu solicitud lo antes posible para que ese horario quede disponible para otro funcionario.
</div>

<div class="note note-warn">
  <span class="note-label">⚠️ Importante</span>
  No puedes cancelar una solicitud cuya fecha de servicio ya pasó, ni solicitudes rechazadas.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;
