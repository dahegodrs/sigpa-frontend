-- Secciones: Reportes y Administración para /ayuda

-- ── REPORTES ──────────────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('reportes','Reportes y Exportaciones',
$$<h3>Reportes y Exportaciones</h3>
<p>El módulo <strong>Reportes</strong> permite generar y descargar informes del parque automotor en formato CSV y Excel. Incluye un reporte especial de vencimientos por mes para planificar renovaciones con anticipación.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/reportes</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:5px;font-weight:700;color:#111;margin-bottom:12px">
      <svg viewBox="0 0 24 24" width="14" height="14" fill="#DA151C"><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-7 3c1.93 0 3.5 1.57 3.5 3.5S13.93 13 12 13s-3.5-1.57-3.5-3.5S10.07 6 12 6zm7 13H5v-.23c0-.62.28-1.2.76-1.58C7.47 15.82 9.64 15 12 15s4.53.82 6.24 2.19c.48.38.76.97.76 1.58V19z"/></svg>
      Reportes y Exportaciones
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px">
      <div style="background:linear-gradient(135deg,#3b82f6,#1d4ed8);border-radius:10px;padding:14px;color:#fff">
        <div style="font-weight:700;font-size:13px;margin-bottom:3px">Inventario de Vehículos</div>
        <div style="font-size:10px;opacity:0.8;margin-bottom:10px">Ficha completa con datos técnicos</div>
        <div style="display:flex;gap:6px">
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">CSV</span>
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">Excel</span>
        </div>
      </div>
      <div style="background:linear-gradient(135deg,#ef4444,#b91c1c);border-radius:10px;padding:14px;color:#fff">
        <div style="font-weight:700;font-size:13px;margin-bottom:3px">Documentos Vencidos</div>
        <div style="font-size:10px;opacity:0.8;margin-bottom:10px">SOAT, Tecno y Pólizas expiradas</div>
        <div style="display:flex;gap:6px">
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">CSV</span>
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">Excel</span>
        </div>
      </div>
      <div style="background:linear-gradient(135deg,#10b981,#047857);border-radius:10px;padding:14px;color:#fff">
        <div style="font-weight:700;font-size:13px;margin-bottom:3px">Vehículos Activos</div>
        <div style="font-size:10px;opacity:0.8;margin-bottom:10px">Flota en operación</div>
        <div style="display:flex;gap:6px">
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">CSV</span>
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">Excel</span>
        </div>
      </div>
      <div style="background:linear-gradient(135deg,#8b5cf6,#5b21b6);border-radius:10px;padding:14px;color:#fff">
        <div style="font-weight:700;font-size:13px;margin-bottom:3px">Resumen por Dependencia</div>
        <div style="font-size:10px;opacity:0.8;margin-bottom:10px">Vehículos e indicadores</div>
        <div style="display:flex;gap:6px">
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">CSV</span>
          <span style="background:rgba(255,255,255,0.2);padding:3px 10px;border-radius:4px;font-size:10px;font-weight:700">Excel</span>
        </div>
      </div>
    </div>
  </div>
</div>

<h4>Reporte: Próximos a vencer por mes</h4>
<p>Este reporte especial te permite ver qué documentos vencen en un mes específico para planificar las renovaciones con tiempo.</p>
<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Selecciona el año, mes y tipo de documento</div><div class="step-text">Elige el año, el mes (ej. Noviembre) y opcionalmente filtra por SOAT, Tecnomecánica o Póliza.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Haz clic en "Consultar"</div><div class="step-text">Verás la tabla con placa, dependencia, fecha de vencimiento y días restantes para cada documento.</div></div></div>
<div class="step"><div class="step-num">3</div><div class="step-body"><div class="step-title">Exporta el resultado</div><div class="step-text">Usa los botones <strong>CSV</strong> o <strong>Excel</strong> para descargar la lista y compartirla con el área de patio.</div></div></div>

<div class="note note-tip"><span class="note-label">Consejo</span>Consulta los vencimientos del mes siguiente al inicio de cada mes. Así tendrás tiempo suficiente para gestionar las renovaciones antes de que venzan.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();


-- ── ADMINISTRACIÓN ────────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('admin','Administración',
$$<h3>Módulo de Administración</h3>
<p>Solo el rol <strong>Administrador</strong> tiene acceso a esta sección. Desde aquí gestionas usuarios, dependencias, roles y listas configurables del sistema.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/admin</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:5px;font-weight:700;color:#111;margin-bottom:12px">
      <svg viewBox="0 0 24 24" width="14" height="14" fill="#DA151C"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4z"/></svg>
      Administración
    </div>
    <div style="display:flex;gap:0;border-bottom:2px solid #e0e0e0;margin-bottom:10px">
      <div style="padding:7px 14px;border-bottom:2px solid #DA151C;color:#DA151C;font-weight:700;font-size:11px">Usuarios</div>
      <div style="padding:7px 14px;color:#666;font-size:11px">Dependencias</div>
      <div style="padding:7px 14px;color:#666;font-size:11px">Listas</div>
    </div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:7px;overflow:hidden">
      <div style="display:grid;grid-template-columns:1fr 1fr 80px 70px;padding:5px 10px;font-size:9px;font-weight:700;color:#666;border-bottom:1px solid #eee;text-transform:uppercase">
        <span>Usuario</span><span>Correo</span><span>Rol</span><span>Último acceso</span>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr 80px 70px;padding:7px 10px;font-size:10px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:600">Admin SIGPA</span><span style="color:#666">admin@alcaldia...</span>
        <span style="background:#fef2f2;color:#da151c;font-size:9px;padding:2px 6px;border-radius:999px;font-weight:700">Administrador</span>
        <span style="color:#666">Hoy</span>
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr 80px 70px;padding:7px 10px;font-size:10px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:600">Alexandra B.</span><span style="color:#666">secretariaambiente...</span>
        <span style="background:#eff6ff;color:#1d4ed8;font-size:9px;padding:2px 6px;border-radius:999px;font-weight:700">Solicitante</span>
        <span style="color:#666">Hoy</span>
      </div>
    </div>
    <div style="text-align:right;margin-top:8px">
      <span style="background:#DA151C;color:#fff;padding:5px 12px;border-radius:6px;font-size:11px;font-weight:700">+ Nuevo usuario</span>
    </div>
  </div>
</div>

<h4>Gestión de usuarios</h4>
<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Ir a Administración → Usuarios</div><div class="step-text">Verás la lista de todos los usuarios activos e inactivos de la organización.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Invitar un nuevo usuario</div><div class="step-text">Haz clic en <strong>"+ Nuevo usuario"</strong>. Ingresa correo, nombre completo, rol y dependencia asignada.</div></div></div>
<div class="step"><div class="step-num">3</div><div class="step-body"><div class="step-title">Cambiar rol o desactivar</div><div class="step-text">Desde la tabla de usuarios, puedes cambiar el rol o desactivar una cuenta sin eliminar su historial.</div></div></div>

<h4>Roles del sistema</h4>
<ul>
  <li><strong>Administrador:</strong> acceso total a todas las secciones.</li>
  <li><strong>Dependencia:</strong> gestiona los vehículos de su secretaría.</li>
  <li><strong>Consulta:</strong> solo lectura, no puede modificar nada.</li>
  <li><strong>Gerencia:</strong> vista ejecutiva con dashboard y reportes.</li>
  <li><strong>Solicitante:</strong> solo puede pedir vehículos y ver sus solicitudes.</li>
</ul>

<h4>Listas configurables</h4>
<p>Desde la pestaña <strong>Listas</strong> puedes gestionar los valores de los desplegables del sistema: conductores disponibles, tipos de actividad, vehículos habilitados para el patio y tipos de vehículo.</p>

<div class="note note-warn"><span class="note-label">Advertencia</span>Desactivar un usuario no elimina su historial. Puede reactivarse en cualquier momento desde esta misma pantalla.</div>
<div class="note note-tip"><span class="note-label">Consejo</span>Mantén actualizada la lista de <strong>conductores</strong> en la pestaña Listas. Esta lista es la que aparece en los desplegables de Editar Programación.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();
