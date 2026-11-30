-- ============================================================
-- Seed módulos completos para /ayuda (versión 2)
-- Reemplaza secciones con wireframes SVG/HTML inline, sin emojis genéricos
-- Nuevas secciones: dashboard, alertas, programacion, reportes, admin-modulo
-- Elimina "Mi Dependencia" - agrega módulos por funcionalidad
-- ============================================================

-- ── 1. INICIO RÁPIDO ─────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('inicio-rapido','Inicio Rápido',
$$<h3>Bienvenido a SIGPA</h3>
<p>SIGPA es el <strong>Sistema Integral de Gestión del Parque Automotor</strong> de la Alcaldía. Desde aquí puedes controlar documentos, recibir alertas de vencimientos y gestionar la programación diaria de vehículos.</p>
<h4>Cómo iniciar sesión</h4>
<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/login</span></div>
  <div style="display:flex;min-height:150px;background:#f9fafb">
    <div style="flex:1;background:#1a1a2e;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:16px">
      <div style="width:50px;height:50px;background:#DA151C;border-radius:50%;margin-bottom:10px;display:flex;align-items:center;justify-content:center">
        <svg viewBox="0 0 24 24" width="26" height="26" fill="white"><path d="M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99zM6.85 7h10.29l1.08 3.11H5.77L6.85 7zM19 17H5v-5h14v5z"/></svg>
      </div>
      <div style="color:rgba(255,255,255,0.6);font-size:11px;text-align:center">Sistema de Gestión<br/>Parque Automotor</div>
    </div>
    <div style="flex:1.4;padding:20px;display:flex;flex-direction:column;justify-content:center;gap:10px">
      <div style="font-weight:700;font-size:14px;color:#111">Bienvenido a SIGPA</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#aaa">correo@funza-cundinamarca.gov.co</div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:6px;padding:8px 10px;font-size:12px;color:#aaa">••••••••</div>
      <div style="background:#DA151C;color:#fff;border-radius:6px;padding:8px 10px;font-size:12px;font-weight:700;text-align:center">Ingresar</div>
    </div>
  </div>
</div>
<div class="step"><div class="step-num">1</div><div class="step-body"><div class="step-title">Ingresa tu correo institucional</div><div class="step-text">Escribe tu cuenta <strong>@funza-cundinamarca.gov.co</strong> o la cuenta local asignada.</div></div></div>
<div class="step"><div class="step-num">2</div><div class="step-body"><div class="step-title">Escribe tu contraseña y haz clic en "Ingresar"</div><div class="step-text">Serás redirigido al módulo principal según tu rol.</div></div></div>
<h4>Módulos de la plataforma</h4>
<div class="flow-tags"><span class="flow-tag">Dashboard</span><span class="flow-tag">Vehículos</span><span class="flow-tag">Documentos</span><span class="flow-tag">Alertas</span><span class="flow-tag">Programación</span><span class="flow-tag">Reportes</span><span class="flow-tag">Administración</span></div>
<div class="note note-info"><span class="note-label">Información</span>El menú lateral muestra solo las opciones de tu rol. Si necesitas más acceso, contáctale al Administrador.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();


-- ── 2. DASHBOARD ─────────────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('dashboard','Dashboard Ejecutivo',
$$<h3>Dashboard Ejecutivo</h3>
<p>El <strong>Dashboard</strong> es la pantalla principal. Muestra en tiempo real el estado del parque automotor: flota activa, salud documental, alertas críticas y gráficos ejecutivos.</p>
<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/dashboard</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:6px;font-weight:700;color:#111;margin-bottom:10px">
      <svg viewBox="0 0 24 24" width="15" height="15" fill="#DA151C"><path d="M3 13h8V3H3v10zm0 8h8v-6H3v6zm10 0h8V11h-8v10zm0-18v6h8V3h-8z"/></svg>Dashboard Ejecutivo
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-bottom:10px">
      <div style="background:#fff;border-radius:8px;padding:10px;border:1px solid #e0e0e0;text-align:center"><div style="font-size:17px;font-weight:800;color:#DA151C">159</div><div style="font-size:10px;color:#666">Total vehículos</div></div>
      <div style="background:#fff;border-radius:8px;padding:10px;border:1px solid #e0e0e0;text-align:center"><div style="font-size:17px;font-weight:800;color:#16a34a">51</div><div style="font-size:10px;color:#666">Activos</div></div>
      <div style="background:#fff;border-radius:8px;padding:10px;border:1px solid #e0e0e0;text-align:center"><div style="font-size:17px;font-weight:800;color:#f59e0b">9</div><div style="font-size:10px;color:#666">SOAT por vencer</div></div>
      <div style="background:#fff;border-radius:8px;padding:10px;border:1px solid #e0e0e0;text-align:center"><div style="font-size:17px;font-weight:800;color:#3b82f6">94%</div><div style="font-size:10px;color:#666">Salud documental</div></div>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px">
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:8px;padding:10px;min-height:55px;display:flex;align-items:center;justify-content:center;color:#bbb;font-size:11px">
        <svg viewBox="0 0 24 24" width="14" height="14" fill="#ccc" style="margin-right:5px"><path d="M11 2v20c-5.07-.5-9-4.79-9-10s3.93-9.5 9-10zm2.03 0v8.99H22c-.47-4.74-4.24-8.52-8.97-8.99zm0 11.01V22c4.74-.47 8.5-4.25 8.97-8.99h-8.97z"/></svg>
        Vehículos por estado
      </div>
      <div style="background:#fff;border:1px solid #e0e0e0;border-radius:8px;padding:10px;min-height:55px;display:flex;align-items:center;justify-content:center;color:#bbb;font-size:11px">
        <svg viewBox="0 0 24 24" width="14" height="14" fill="#ccc" style="margin-right:5px"><path d="M5 9.2h3V19H5V9.2zM10.6 5h2.8v14h-2.8V5zm5.6 8H19v6h-2.8v-6z"/></svg>
        Vencimientos por mes
      </div>
    </div>
  </div>
</div>
<h4>¿Qué muestra cada indicador?</h4>
<ul>
  <li><strong>Total / Activos / En reposo:</strong> estado actual de la flota.</li>
  <li><strong>SOAT / Tecno / Póliza vencidos y por vencer:</strong> documentos urgentes.</li>
  <li><strong>Índice de salud:</strong> porcentaje de documentos vigentes. Meta: sobre 80%.</li>
</ul>
<div class="note note-tip"><span class="note-label">Consejo</span>Si el índice baja del 80%, revisa el módulo Documentos para identificar qué vehículos necesitan renovación urgente.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();


-- ── 3. VEHÍCULOS Y DOCUMENTOS ────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES ('vehiculos-docs','Vehículos y Documentos',
$$<h3>Gestión de Vehículos y Documentos</h3>
<p>El módulo <strong>Vehículos</strong> es el núcleo del sistema. Registra la información técnica de cada unidad y controla el estado de sus documentos obligatorios (SOAT, Tecnomecánica, Póliza).</p>
<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/vehiculos</span></div>
  <div style="padding:12px;background:#f9fafb;font-size:12px">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px">
      <div style="font-weight:700;color:#111;display:flex;align-items:center;gap:5px">
        <svg viewBox="0 0 24 24" width="14" height="14" fill="#DA151C"><path d="M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99z"/></svg>
        Vehículos <span style="background:#DA151C;color:#fff;border-radius:999px;padding:1px 7px;font-size:10px;margin-left:3px">159</span>
      </div>
      <div style="background:#DA151C;color:#fff;padding:4px 10px;border-radius:6px;font-size:11px;font-weight:700">+ Nuevo</div>
    </div>
    <div style="background:#fff;border:1px solid #e0e0e0;border-radius:7px;overflow:hidden">
      <div style="display:grid;grid-template-columns:75px 85px 1fr 90px 65px;padding:5px 10px;font-size:10px;font-weight:700;color:#666;border-bottom:1px solid #eee;text-transform:uppercase">
        <span>Placa</span><span>Tipo</span><span>Dependencia</span><span>Documentos</span><span>Estado</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 90px 65px;padding:7px 10px;font-size:11px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:700;color:#DA151C">OFK198</span><span>Camión</span><span>Secretaría Gral.</span>
        <span style="color:#16a34a;font-weight:600">Vigente</span><span style="color:#16a34a">Activo</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 90px 65px;padding:7px 10px;font-size:11px;border-bottom:1px solid #f5f5f5">
        <span style="font-weight:700;color:#DA151C">ODR786</span><span>Camioneta</span><span>Ciudad Univ.</span>
        <span style="color:#f59e0b;font-weight:600">Por vencer</span><span style="color:#16a34a">Activo</span>
      </div>
      <div style="display:grid;grid-template-columns:75px 85px 1fr 90px 65px;padding:7px 10px;font-size:11px">
        <span style="font-weight:700;color:#DA151C">OCF223</span><span>Camioneta</span><span>Secretaría Amb.</span>
        <span style="color:#da151c;font-weight:600">Vencido</span><span style="color:#16a34a">Activo</span>
      </div>
    </div>
  </div>
</div>
<h4>Ficha del vehículo y documentos</h4>
<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot">
