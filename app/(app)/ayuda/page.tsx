'use client';

import { useCallback, useEffect, useRef, useState } from 'react';
import {
  Alert, Box, Button, CircularProgress, Paper, Snackbar, Stack, Tab, Tabs, Typography,
} from '@mui/material';
import EditIcon from '@mui/icons-material/EditOutlined';
import SaveIcon from '@mui/icons-material/SaveOutlined';
import CloseIcon from '@mui/icons-material/CloseOutlined';
import { useAuth } from '@/contexts/auth-context';
import { helpService, type HelpContent } from '@/lib/services';
import AppShell from '@/components/layout/app-shell';

// ── Secciones del manual ──────────────────────────────────────────────────

interface Seccion { id: string; label: string; roles: string[] }

const SECCIONES: Seccion[] = [
  { id: 'inicio-rapido',   label: 'Inicio Rápido',       roles: ['Administrador', 'Dependencia', 'Consulta', 'Gerencia', 'Solicitante'] },
  { id: 'dashboard',       label: 'Dashboard',           roles: ['Administrador', 'Dependencia', 'Consulta', 'Gerencia'] },
  { id: 'vehiculos-docs',  label: 'Vehículos y Docs',    roles: ['Administrador', 'Dependencia', 'Consulta'] },
  { id: 'alertas',         label: 'Alertas',             roles: ['Administrador', 'Dependencia', 'Consulta', 'Gerencia'] },
  { id: 'programacion',    label: 'Programación',        roles: ['Administrador', 'Dependencia', 'Consulta', 'Gerencia'] },
  { id: 'reportes',        label: 'Reportes',            roles: ['Administrador', 'Consulta', 'Gerencia'] },
  { id: 'admin',           label: 'Administración',      roles: ['Administrador'] },
  { id: 'solicitar-vehiculo', label: 'Solicitar Vehículo', roles: ['Administrador', 'Solicitante'] },
  { id: 'mis-solicitudes', label: 'Mis Solicitudes',     roles: ['Administrador', 'Solicitante'] },
];

// ── CSS embebido para el render del HTML ──────────────────────────────────

const CONTENT_CSS = `
.help-body{font-family:inherit;font-size:15px;line-height:1.7;color:#1a1a2e}
.help-body h3{font-size:1.25rem;font-weight:700;margin:1.5rem 0 .75rem;color:#111}
.help-body h4{font-size:1rem;font-weight:600;margin:1.25rem 0 .5rem;color:#333}
.help-body p{margin:0 0 .85rem}
.help-body ul,.help-body ol{padding-left:1.4rem;margin:0 0 .85rem}
.help-body li{margin-bottom:.3rem}
.help-body strong{font-weight:700}
.help-body em{font-style:italic}
.help-body u{text-decoration:underline}
.help-body img{max-width:100%;border-radius:8px;margin:.5rem 0}
.help-body .step{display:flex;align-items:flex-start;gap:14px;margin:.75rem 0;padding:14px 16px;background:#f8f9fb;border-radius:10px;border-left:3px solid #DA151C}
.help-body .step-num{min-width:30px;height:30px;border-radius:50%;background:#DA151C;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:14px;flex-shrink:0}
.help-body .step-title{font-weight:700;margin-bottom:2px}
.help-body .step-text{font-size:14px;color:#444}
.help-body .note{padding:12px 16px;border-radius:8px;margin:.75rem 0;font-size:14px}
.help-body .note-label{display:block;font-weight:700;margin-bottom:4px;font-size:13px}
.help-body .note.note-tip{background:#f0fdf4;border-left:4px solid #22c55e}
.help-body .note.note-warn{background:#fffbeb;border-left:4px solid #f59e0b}
.help-body .note.note-info{background:#eff6ff;border-left:4px solid #3b82f6}
.help-body .flow-tags{display:flex;flex-wrap:wrap;gap:8px;margin:.75rem 0;align-items:center}
.help-body .flow-tag{background:#DA151C;color:#fff;font-size:12px;font-weight:600;padding:4px 12px;border-radius:999px}
.help-body .mock-browser{border:1px solid #e0e0e0;border-radius:10px;overflow:hidden;margin:.75rem 0;box-shadow:0 2px 8px rgba(0,0,0,.08)}
.help-body .mock-bar{background:#f1f3f5;padding:8px 12px;display:flex;align-items:center;gap:6px}
.help-body .mock-dot{width:10px;height:10px;border-radius:50%;background:#ccc}
.help-body .mock-url{font-size:12px;color:#666;margin-left:8px}
`;

// ── Toolbar del editor ────────────────────────────────────────────────────

function ToolbarBtn({ title, onClick, children }: { title: string; onClick: () => void; children: React.ReactNode }) {
  return (
    <Button
      size="small"
      title={title}
      onMouseDown={(e) => { e.preventDefault(); onClick(); }}
      sx={{ minWidth: 32, px: 0.75, py: 0.25, fontSize: 13, fontWeight: 600, color: '#333', '&:hover': { bgcolor: '#f0f0f0' } }}
    >
      {children}
    </Button>
  );
}

function EditorToolbar({ onInsertImage }: { onInsertImage: () => void }) {
  const exec = (cmd: string, val?: string) => document.execCommand(cmd, false, val ?? '');
  return (
    <Box sx={{ display: 'flex', flexWrap: 'wrap', gap: 0.25, p: 0.75, borderBottom: '1px solid #e0e0e0', bgcolor: '#fafafa', borderRadius: '8px 8px 0 0' }}>
      <ToolbarBtn title="Negrita" onClick={() => exec('bold')}><strong>B</strong></ToolbarBtn>
      <ToolbarBtn title="Cursiva" onClick={() => exec('italic')}><em>I</em></ToolbarBtn>
      <ToolbarBtn title="Subrayado" onClick={() => exec('underline')}><u>U</u></ToolbarBtn>
      <Box sx={{ width: '1px', bgcolor: '#ddd', mx: 0.5, alignSelf: 'stretch' }} />
      <ToolbarBtn title="H3" onClick={() => exec('formatBlock', '<h3>')}>H3</ToolbarBtn>
      <ToolbarBtn title="H4" onClick={() => exec('formatBlock', '<h4>')}>H4</ToolbarBtn>
      <ToolbarBtn title="Párrafo" onClick={() => exec('formatBlock', '<p>')}>P</ToolbarBtn>
      <Box sx={{ width: '1px', bgcolor: '#ddd', mx: 0.5, alignSelf: 'stretch' }} />
      <ToolbarBtn title="Lista con viñetas" onClick={() => exec('insertUnorderedList')}>• Lista</ToolbarBtn>
      <ToolbarBtn title="Lista numerada" onClick={() => exec('insertOrderedList')}>1. Lista</ToolbarBtn>
      <Box sx={{ width: '1px', bgcolor: '#ddd', mx: 0.5, alignSelf: 'stretch' }} />
      <ToolbarBtn title="Insertar imagen" onClick={onInsertImage}>🖼 Imagen</ToolbarBtn>
    </Box>
  );
}

// ── Componente principal ──────────────────────────────────────────────────

export default function AyudaPage() {
  const { usuario } = useAuth();
  const rolNombre = usuario?.rol_nombre ?? '';
  const esAdmin = rolNombre === 'Administrador';

  const seccionesVisibles = SECCIONES.filter((s) => s.roles.includes(rolNombre));
  const [tabActivo, setTabActivo] = useState(0);
  const seccionActual = seccionesVisibles[tabActivo] ?? null;

  const [contenido, setContenido] = useState<HelpContent | null>(null);
  const [cargando, setCargando] = useState(false);
  const [editando, setEditando] = useState(false);
  const [guardando, setGuardando] = useState(false);
  const [snack, setSnack] = useState<{ msg: string; sev: 'success' | 'error' } | null>(null);
  const editorRef = useRef<HTMLDivElement>(null);

  const cargar = useCallback(async (sectionId: string) => {
    setCargando(true);
    setEditando(false);
    try {
      const data = await helpService.obtener(sectionId);
      setContenido(data);
    } catch {
      setContenido(null);
    } finally {
      setCargando(false);
    }
  }, []);

  useEffect(() => {
    if (seccionActual) cargar(seccionActual.id);
  }, [seccionActual, cargar]);

  const guardar = async () => {
    if (!seccionActual || !editorRef.current) return;
    setGuardando(true);
    try {
      const html = editorRef.current.innerHTML;
      await helpService.actualizar(seccionActual.id, html);
      setContenido((prev) => (prev ? { ...prev, content: html } : prev));
      setEditando(false);
      setSnack({ msg: 'Contenido guardado correctamente', sev: 'success' });
    } catch {
      setSnack({ msg: 'Error al guardar el contenido', sev: 'error' });
    } finally {
      setGuardando(false);
    }
  };

  const cancelarEdicion = () => {
    if (editorRef.current && contenido) editorRef.current.innerHTML = contenido.content;
    setEditando(false);
  };

  const insertarImagen = () => {
    const url = window.prompt('URL de la imagen:');
    if (url) document.execCommand('insertImage', false, url);
  };

  if (seccionesVisibles.length === 0) {
    return (
      <AppShell titulo="Ayuda">
        <Typography color="text.secondary">No tienes secciones de ayuda disponibles para tu rol.</Typography>
      </AppShell>
    );
  }

  return (
    <AppShell titulo="Ayuda">
      <style>{CONTENT_CSS}</style>

      {/* Cabecera */}
      <Stack direction={{ xs: 'column', sm: 'row' }} justifyContent="space-between" alignItems={{ sm: 'center' }} spacing={1} sx={{ mb: 2 }}>
        <Box>
          <Typography variant="h6" fontWeight={700}>Manual de Usuario</Typography>
          <Typography variant="body2" color="text.secondary">Consulta las guías del sistema según tu rol</Typography>
        </Box>
        {esAdmin && !editando && (
          <Button variant="outlined" size="small" startIcon={<EditIcon />} onClick={() => setEditando(true)}>
            Editar contenido
          </Button>
        )}
        {esAdmin && editando && (
          <Stack direction="row" spacing={1}>
            <Button size="small" startIcon={<CloseIcon />} onClick={cancelarEdicion} disabled={guardando}>
              Cancelar
            </Button>
            <Button
              variant="contained" size="small"
              startIcon={guardando ? <CircularProgress size={14} color="inherit" /> : <SaveIcon />}
              onClick={guardar} disabled={guardando}
            >
              {guardando ? 'Guardando…' : 'Guardar'}
            </Button>
          </Stack>
        )}
      </Stack>

      {/* Tabs */}
      <Paper sx={{ mb: 2, borderRadius: 2, overflow: 'hidden' }}>
        <Tabs
          value={tabActivo}
          onChange={(_, v) => setTabActivo(v)}
          variant="scrollable"
          scrollButtons="auto"
          sx={{ borderBottom: '1px solid', borderColor: 'divider', '& ::-webkit-scrollbar': { display: 'none' }, scrollbarWidth: 'none' }}
        >
          {seccionesVisibles.map((s) => (
            <Tab key={s.id} label={s.label} sx={{ textTransform: 'none', fontWeight: 500, fontSize: 14 }} />
          ))}
        </Tabs>
      </Paper>

      {/* Contenido */}
      <Paper sx={{ p: 3, borderRadius: 2, minHeight: 400 }}>
        {cargando ? (
          <Box sx={{ display: 'flex', justifyContent: 'center', py: 8 }}>
            <CircularProgress />
          </Box>
        ) : !contenido ? (
          <Box sx={{ py: 8, textAlign: 'center' }}>
            <Typography color="text.secondary">No se encontró contenido para esta sección.</Typography>
            {esAdmin && (
              <Typography variant="body2" color="text.secondary" sx={{ mt: 1 }}>
                Haz clic en "Editar contenido" para agregar texto.
              </Typography>
            )}
          </Box>
        ) : editando ? (
          /* Modo edición */
          <Box sx={{ border: '1px solid #e0e0e0', borderRadius: 2, overflow: 'hidden' }}>
            <EditorToolbar onInsertImage={insertarImagen} />
            <Box
              ref={editorRef}
              contentEditable
              suppressContentEditableWarning
              className="help-body"
              dangerouslySetInnerHTML={{ __html: contenido.content }}
              sx={{ p: 2, minHeight: 300, outline: '2px solid #DA151C', outlineOffset: '-2px', cursor: 'text' }}
            />
          </Box>
        ) : (
          /* Modo lectura */
          <Box
            className="help-body"
            dangerouslySetInnerHTML={{ __html: contenido.content }}
          />
        )}
      </Paper>

      {/* Snackbar */}
      <Snackbar
        open={!!snack}
        autoHideDuration={3500}
        onClose={() => setSnack(null)}
        anchorOrigin={{ vertical: 'bottom', horizontal: 'center' }}
      >
        <Alert severity={snack?.sev ?? 'success'} onClose={() => setSnack(null)} sx={{ width: '100%' }}>
          {snack?.msg}
        </Alert>
      </Snackbar>
    </AppShell>
  );
}
