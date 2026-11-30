-- Sección: Alertas (completa con wireframe)
INSERT INTO help_content (section_id, title, content) VALUES ('alertas','Centro de Alertas',
$$<h3>Centro de Alertas</h3>
<p>El modulo <strong>Alertas</strong> notifica automaticamente cuando un documento esta proximo a vencer o ya vencio. Puedes revisar, marcar como leidas y descartar las alertas desde esta pantalla.</p>

<div class="mock-browser">
  <div class="mock-bar"><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-dot"></span><span class="mock-url">sigpa-frontend.vercel.app/alertas</span></div>
  <div style="padding:14px;background:#f9fafb;font-size:12px">
    <div style="display:flex;align-items:center;gap:5px;font-weight:700;color:#111;margin-bottom:10px">
      <svg viewBox="0 0 24 24" width="15" height="15" fill="#DA151C"><path d="M12 22c1.1 0 2-.9 2-2h-4c0 1.1.9 2 2 2zm6-6v-5c0-3.07-1.63-5.64-4.5-6.32V4c0-.83-.67-1.5-1.5-1.5s-1.5.67-1.5 1.5v.68C7.64 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z"/></svg>
      Centro de Alertas
      <span style="background:#DA151C;color:#fff;border-radius:999px;padding:1px 8px;font-size:10px;margin-left:3px">5 sin leer</span>
    </div>
    <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:6px;margin-bottom:10px">
      <div style="background:#fef2f2;border-radius:7px;padding:8px;text-align:center;border:1px solid #fecaca"><div style="font-size:15px;font-weight:800;color:#da151c">3</div><div style="font-size:9px;color:#991b1b">Criticas</div></div>
      <div style="background:#fff7ed;border-radius:7px;padding:8px;text-align:center;border:1px solid #fed7aa"><div style="font-size:15px;font-weight:800;color:#c2410c">2</div><div style="font-size:9px;color:#9a3412">Altas</div></div>
      <div style="background:#fffbeb;border-radius:7px;padding:8px;text-align:center;border:1px solid #fde68a"><div style="font-size:15px;font-weight:800;color:#b45309">5</div><div style="font-size:9px;color:#92400e">Medias</div></div>
      <div style="background:#f0fdf4;border-radius:7px;padding:8px;text-align:center;border:1px solid #bbf7d0"><div style="font-size:15px;font-weight:800;color:#16a34a">1</div><div style="font-size:9px;color:#166534">Informativas</div></div>
    </div>
    <div style="background:#fff;border:1px solid #fecaca;border-left:4px solid #DA151C;border-radius:7px;padding:10px;margin-bottom:6px;display:flex;justify-content:space-between;align-items:center">
      <div>
        <div style="font-size:11px;font-weight:700;color:#111">Tecnomecanica vencida OFK474</div>
        <div style="font-size:10px;color:#666">Critico 09 nov 2026</div>
      </div>
      <div style="font-size:10px;color:#DA151C;font-weight:600">Descartar</div>
    </div>
    <div style="background:#fff;border:1px solid #fde68a;border-left:4px solid #f59e0b;border-radius:7px;padding:10px;display:flex;justify-content:space-between;align-items:center">
      <div>
        <div style="font-size:11px;font-weight:700;color:#111">SOAT vence en 7 dias ODR558</div>
        <div style="font-size:10px;color:#666">Alto 10 nov 2026</div>
      </div>
      <div style="font-size:10px;color:#666;font-weight:600">Marcar leida</div>
    </div>
  </div>
</div>

<h4>Reglas de notificacion automatica</h4>
<div class="flow-tags">
  <span class="flow-tag">45 dias Preventiva</span>
  <span class="flow-tag">30 dias Importante</span>
  <span class="flow-tag">15 dias Prioritaria</span>
  <span class="flow-tag">7 dias Urgente</span>
  <span class="flow-tag">0 dias Critica</span>
</div>

<ul>
  <li><strong>Marcar leida:</strong> la alerta deja de aparecer en el contador del menu pero permanece en el listado.</li>
  <li><strong>Descartar:</strong> la alerta se elimina del Centro. Si el documento sigue vencido, el sistema puede volver a generarla.</li>
  <li><strong>Ejecutar revision ahora:</strong> fuerza la verificacion inmediata sin esperar el proceso automatico nocturno.</li>
</ul>

<div class="note note-tip"><span class="note-label">Consejo</span>Configura reglas de alerta desde el panel Reglas de Notificacion al final de esta pantalla. El Administrador puede agregar o quitar umbrales segun la politica de la entidad.</div>$$
) ON CONFLICT (section_id) DO UPDATE SET content = EXCLUDED.content, updated_at = NOW();
