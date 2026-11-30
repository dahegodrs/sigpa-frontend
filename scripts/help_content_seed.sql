-- ============================================================
-- Tabla y seed inicial para el módulo de Ayuda / Manual de Usuario
-- Ejecutar en Supabase SQL Editor
-- ============================================================

CREATE TABLE IF NOT EXISTS help_content (
  id           SERIAL PRIMARY KEY,
  section_id   VARCHAR(80)  NOT NULL UNIQUE,
  title        VARCHAR(200) NOT NULL,
  content      TEXT         NOT NULL,
  updated_by   INTEGER      REFERENCES usuarios(id) ON DELETE SET NULL,
  updated_at   TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
  created_at   TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

-- ── Sección: Inicio Rápido (visible para TODOS los roles) ──────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'inicio-rapido',
'Inicio Rápido',
$$<h3>Bienvenido a SIGPA</h3>
<p>SIGPA es el <strong>Sistema Integral de Gestión del Parque Automotor</strong> de la Alcaldía. Desde aquí puedes controlar el estado documental de cada vehículo, recibir alertas antes de que venzan los documentos y generar reportes ejecutivos.</p>

<h4>¿Cómo iniciar sesión?</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Ingresa a la plataforma</div>
    <div class="step-text">Abre tu navegador y ve a la URL institucional. Verás la pantalla de bienvenida con el escudo de la Alcaldía.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Escribe tu correo institucional</div>
    <div class="step-text">Usa tu cuenta <strong>@funza-cundinamarca.gov.co</strong> o la cuenta local asignada por el Administrador.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Haz clic en "Ingresar"</div>
    <div class="step-text">Si tus credenciales son correctas, serás redirigido al Dashboard ejecutivo.</div>
  </div>
</div>

<div class="note note-tip">
  <span class="note-label">💡 Consejo</span>
  Si olvidaste tu contraseña, contacta al Administrador del sistema para que restablezca tu acceso.
</div>

<h4>Flujo general de trabajo</h4>
<div class="flow-tags">
  <span class="flow-tag">Dashboard</span>
  <span class="flow-tag">Vehículos</span>
  <span class="flow-tag">Documentos</span>
  <span class="flow-tag">Alertas</span>
  <span class="flow-tag">Reportes</span>
</div>

<h4>Módulos disponibles</h4>
<ul>
  <li><strong>Dashboard:</strong> resumen ejecutivo con KPIs, estado de la flota y gráficos.</li>
  <li><strong>Vehículos:</strong> ficha técnica, estado y historial de cada vehículo.</li>
  <li><strong>Documentos:</strong> SOAT, Tecnomecánica, Pólizas y más.</li>
  <li><strong>Alertas:</strong> notificaciones automáticas de vencimientos.</li>
  <li><strong>Reportes:</strong> exportación a Excel y PDF.</li>
  <li><strong>Administración:</strong> gestión de usuarios, roles y dependencias (solo Administrador).</li>
</ul>

<div class="note note-info">
  <span class="note-label">ℹ️ Información</span>
  El menú lateral muestra solo las opciones disponibles para tu rol. Si necesitas acceso adicional, solicítalo al Administrador.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;


-- ── Sección: Administrador (solo rol Administrador) ────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'admin',
'Administrador',
$$<h3>Funciones del Administrador</h3>
<p>El rol <strong>Administrador</strong> tiene acceso completo a todas las funcionalidades del sistema. Desde la sección <em>Administración</em> puedes gestionar usuarios, dependencias y configurar las alertas automáticas.</p>

<h4>Gestión de usuarios</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Ir a Administración → Usuarios</div>
    <div class="step-text">En el menú lateral selecciona <strong>Administración</strong>. Verás la lista de todos los usuarios activos e inactivos.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Invitar un nuevo usuario</div>
    <div class="step-text">Haz clic en <strong>"+ Nuevo usuario"</strong>, ingresa el correo institucional, nombre, rol y dependencia asignada.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Cambiar rol o desactivar</div>
    <div class="step-text">En la tabla de usuarios, usa los iconos de acción para cambiar el rol o desactivar una cuenta sin eliminarla.</div>
  </div>
</div>

<h4>Roles disponibles</h4>
<ul>
  <li><strong>Administrador:</strong> acceso total, gestión de usuarios y configuración.</li>
  <li><strong>Dependencia:</strong> puede ver y editar los vehículos de su dependencia.</li>
  <li><strong>Consulta:</strong> solo lectura, no puede modificar nada.</li>
  <li><strong>Gerencia:</strong> vista ejecutiva con acceso al dashboard y reportes.</li>
  <li><strong>Solicitante:</strong> puede solicitar vehículos y ver sus propias solicitudes.</li>
</ul>

<div class="note note-warn">
  <span class="note-label">⚠️ Advertencia</span>
  Desactivar un usuario no elimina su historial ni sus registros. Puede reactivarse en cualquier momento.
</div>

<h4>Configuración de alertas automáticas</h4>
<p>En el módulo <strong>Alertas → Reglas de Notificación</strong> puedes definir con cuántos días de anticipación se generan alertas para los documentos próximos a vencer.</p>

<div class="flow-tags">
  <span class="flow-tag">45 días → Preventiva</span>
  <span class="flow-tag">30 días → Importante</span>
  <span class="flow-tag">15 días → Prioritaria</span>
  <span class="flow-tag">7 días → Urgente</span>
  <span class="flow-tag">0 días → Crítica</span>
</div>

<div class="note note-tip">
  <span class="note-label">💡 Consejo</span>
  Puedes ejecutar una revisión manual desde el Centro de Alertas para generar alertas inmediatamente sin esperar al proceso automático nocturno.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;


-- ── Sección: Vehículos y Documentos ───────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'vehiculos-docs',
'Vehículos y Documentos',
$$<h3>Gestión de Vehículos</h3>
<p>El módulo de <strong>Vehículos</strong> es el núcleo del sistema. Aquí se registra la información técnica de cada unidad del parque automotor y se controlan los documentos asociados.</p>

<h4>Consultar un vehículo</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Ir al módulo Vehículos</div>
    <div class="step-text">Selecciona <strong>Vehículos</strong> en el menú lateral. Verás la tabla con todos los vehículos activos.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Buscar por placa</div>
    <div class="step-text">Usa el buscador en la parte superior para filtrar por placa, dependencia, tipo o estado.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Ver la ficha completa</div>
    <div class="step-text">Haz clic sobre la placa del vehículo para abrir su ficha técnica completa con documentos e historial.</div>
  </div>
</div>

<h4>Estados de los documentos</h4>
<ul>
  <li>🟢 <strong>Vigente:</strong> el documento tiene más de 45 días antes de vencer.</li>
  <li>🟡 <strong>Próximo a vencer:</strong> está dentro del rango de alerta configurado.</li>
  <li>🔴 <strong>Vencido:</strong> la fecha de vencimiento ya pasó.</li>
  <li>⚫ <strong>Pendiente:</strong> el documento aún no ha sido cargado al sistema.</li>
</ul>

<h4>Subir un documento</h4>
<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Abre la ficha del vehículo</div>
    <div class="step-text">Navega al vehículo correspondiente y haz clic en <strong>"Subir documento"</strong>.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Selecciona el tipo y las fechas</div>
    <div class="step-text">Elige el tipo de documento (SOAT, Tecnomecánica, Póliza, etc.), la fecha de expedición y la fecha de vencimiento.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Adjunta el archivo PDF</div>
    <div class="step-text">Selecciona el archivo desde tu computador. El sistema lo sube automáticamente a Google Drive y guarda el enlace.</div>
  </div>
</div>

<div class="note note-info">
  <span class="note-label">ℹ️ Información</span>
  Cuando subes una nueva versión de un documento, la versión anterior queda en el histórico y puede consultarse en cualquier momento.
</div>

<div class="note note-warn">
  <span class="note-label">⚠️ Importante</span>
  Los archivos se almacenan en Google Drive institucional. Asegúrate de que el archivo que subes sea legible y esté en formato PDF.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;


-- ── Sección: Dependencias ──────────────────────────────────────────────────
INSERT INTO help_content (section_id, title, content) VALUES (
'dependencia',
'Mi Dependencia',
$$<h3>Gestión desde tu Dependencia</h3>
<p>Si tienes el rol <strong>Dependencia</strong>, puedes ver y actualizar la información de los vehículos asignados a tu secretaría o área.</p>

<h4>Consultar mis vehículos</h4>
<p>Al ingresar al módulo <strong>Vehículos</strong>, el sistema filtra automáticamente los vehículos de tu dependencia. Podrás ver el estado de los documentos y recibir alertas cuando alguno esté próximo a vencer.</p>

<div class="step">
  <div class="step-num">1</div>
  <div class="step-body">
    <div class="step-title">Revisa el estado documental</div>
    <div class="step-text">En la ficha de cada vehículo encontrarás las tarjetas de <strong>SOAT</strong>, <strong>Tecnomecánica</strong>, <strong>Póliza</strong> y otros documentos con su estado actual.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">2</div>
  <div class="step-body">
    <div class="step-title">Actualiza documentos vencidos</div>
    <div class="step-text">Si un documento aparece como <em>Vencido</em> o <em>Próximo a vencer</em>, sube la nueva versión desde el botón <strong>"Subir documento"</strong>.</div>
  </div>
</div>
<div class="step">
  <div class="step-num">3</div>
  <div class="step-body">
    <div class="step-title">Gestiona las alertas</div>
    <div class="step-text">En el <strong>Centro de Alertas</strong> encontrarás las notificaciones pendientes. Márcalas como leídas una vez que hayas gestionado el documento correspondiente.</div>
  </div>
</div>

<div class="note note-tip">
  <span class="note-label">💡 Consejo</span>
  Revisa el <strong>Dashboard</strong> al iniciar el día. El índice de salud documental te indica en un solo vistazo si hay algo urgente por atender.
</div>

<h4>Limitaciones del rol Dependencia</h4>
<ul>
  <li>Solo puedes modificar los vehículos de tu dependencia.</li>
  <li>No puedes crear ni eliminar vehículos (eso lo hace el Administrador).</li>
  <li>No tienes acceso a la sección de Administración.</li>
  <li>Puedes subir documentos pero no eliminarlos.</li>
</ul>

<div class="note note-info">
  <span class="note-label">ℹ️ Información</span>
  Si necesitas añadir un vehículo nuevo o cambiar la dependencia de uno existente, comunícate con el Administrador del sistema.
</div>$$
) ON CONFLICT (section_id) DO NOTHING;
