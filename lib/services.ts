import { api } from './api-client';
import type {
  Alerta,
  Catalogos,
  ConfigAlerta,
  DashboardCompleto,
  Dependencia,
  Documento,
  DocumentoFiltros,
  ConteoPorTipoDocumento,
  HistorialCambio,
  ListaConfiguracion,
  Organizacion,
  OrganizacionTema,
  Programacion,
  ProgramacionItem,
  TipoVehiculoCatalogo,
  Usuario,
  Vehiculo,
  VehiculoFiltros,
} from '@/types';

function buildQuery(params: Record<string, unknown>): string {
  const search = new URLSearchParams();
  Object.entries(params).forEach(([key, value]) => {
    if (value !== undefined && value !== null && value !== '') {
      search.append(key, String(value));
    }
  });
  const qs = search.toString();
  return qs ? `?${qs}` : '';
}

export const vehiculosService = {
  listar: (filtros: VehiculoFiltros = {}) => api.getWithMeta<Vehiculo[]>(`/vehiculos${buildQuery(filtros as Record<string, unknown>)}`),
  obtener: (id: number) => api.get<Vehiculo>(`/vehiculos/${id}`),
  crear: (data: Partial<Vehiculo>) => api.post<{ id: number }>('/vehiculos', data),
  actualizar: (id: number, data: Partial<Vehiculo> & { motivo?: string }) => api.put(`/vehiculos/${id}`, data),
  eliminar: (id: number) => api.delete(`/vehiculos/${id}`),
  historial: (id: number) => api.get<HistorialCambio[]>(`/vehiculos/${id}/historial`),
};

export const documentosService = {
  listarPorVehiculo: (vehiculoId: number) => api.get<Documento[]>(`/vehiculos/${vehiculoId}/documentos`),
  historico: (vehiculoId: number, tipoDocumentoId: number) =>
    api.get<Documento[]>(`/vehiculos/${vehiculoId}/documentos/${tipoDocumentoId}/historico`),
  subir: (vehiculoId: number, form: FormData) =>
    api.postForm<{ id: number; archivo_url: string }>(`/vehiculos/${vehiculoId}/documentos/upload`, form),
  notificar: (vehiculoId: number, data: { tipo_documento?: string; fecha_vencimiento?: string; destinatario_extra?: string; asunto?: string; cuerpo?: string }) =>
    api.post<{ enviado: boolean }>(`/vehiculos/${vehiculoId}/documentos/notificar`, data),
  listarGlobal: (filtros: DocumentoFiltros = {}) => api.getWithMeta<Documento[]>(`/documentos${buildQuery(filtros as Record<string, unknown>)}`),
  conteoPorTipo: () => api.get<ConteoPorTipoDocumento[]>('/documentos/conteo-por-tipo'),
  eliminar: (vehiculoId: number, documentoId: number) => api.delete(`/vehiculos/${vehiculoId}/documentos/${documentoId}`),
};

export const dashboardService = {
  obtenerResumen: () => api.get<DashboardCompleto>('/dashboard'),
};

export interface CoberturaAlertas {
	proximos_total: number;
	coinciden_umbral_hoy: number;
	alertas_generadas_hoy: number;
	documentos_proximos_sin_alerta_hoy: number;
}

export const alertasService = {
	listar: (soloPendientes = false) => api.get<Alerta[]>(`/alertas${soloPendientes ? '?pendientes=true' : ''}`),
	obtenerCobertura: () => api.get<CoberturaAlertas>('/alertas/cobertura'),
	ejecutarRevisionManual: () => api.post('/alertas/ejecutar-revision'),
	marcarLeida: (id: number) => api.put(`/alertas/${id}/leida`),
	marcarTodasLeidas: () => api.put('/alertas/marcar-todas-leidas'),
	descartar: (id: number) => api.put(`/alertas/${id}/descartar`, {}),
	listarConfig: () => api.get<ConfigAlerta[]>('/alertas/config'),
	crearConfig: (data: { dias_antes: number; nivel: string }) => api.post<{ id: number }>('/alertas/config', data),
	actualizarConfig: (id: number, data: { dias_antes: number; nivel: string; activo: boolean }) =>
		api.put(`/alertas/config/${id}`, data),
	eliminarConfig: (id: number) => api.delete(`/alertas/config/${id}`),
};

export const historialService = {
  reciente: (limite = 10) => api.get<HistorialCambio[]>(`/historial/reciente?limite=${limite}`),
};

export const catalogosService = {
  obtenerTodos: () => api.get<Catalogos>('/catalogos'),
};

export const dependenciasService = {
  listar: () => api.get<Dependencia[]>('/dependencias'),
  crear: (data: Partial<Dependencia>) => api.post<{ id: number }>('/dependencias', data),
  actualizar: (id: number, data: Partial<Dependencia>) => api.put(`/dependencias/${id}`, data),
  eliminar: (id: number) => api.delete(`/dependencias/${id}`),
};

export const usuariosService = {
  listar: () => api.get<Usuario[]>('/usuarios'),
  invitar: (data: { email: string; nombre: string; rol_id: number; dependencia_id?: number | null }) =>
    api.post<{ id: number }>('/usuarios', data),
  actualizarDatos: (id: number, nombre: string, email: string) =>
    api.put(`/usuarios/${id}/datos`, { nombre, email }),
  actualizarRol: (id: number, rolId: number, dependenciaId: number | null) =>
    api.put(`/usuarios/${id}/rol`, { rol_id: rolId, dependencia_id: dependenciaId }),
  actualizarActivo: (id: number, activo: boolean) => api.put(`/usuarios/${id}/activo`, { activo }),
};

export const authService = {
  loginConGoogle: (idToken: string) => api.post<{ token: string; usuario: Usuario }>('/auth/google', { id_token: idToken }),
  loginConCredenciales: (email: string, password: string) =>
    api.post<{ token: string; usuario: Usuario }>('/auth/local', { email, password }),
  // Solo Administrador: asigna o cambia la contraseña local de un usuario,
  // permitiendo iniciar sesión con usuario+contraseña sin depender de una
  // cuenta real de Google (útil para roles de prueba como "Solicitante").
  asignarPasswordLocal: (userId: number, password: string) =>
    api.post<{ actualizado: boolean }>('/auth/local/set-password', { user_id: userId, password }),
};

// Timeout de cierre de sesión por inactividad, configurable desde el
// backend vía variable de entorno SESSION_TIMEOUT_MINUTES — el frontend
// no lo tiene hardcodeado.
export const sessionService = {
  obtenerTimeout: () => api.get<{ timeout_minutes: number }>('/public/session-timeout'),
};

export const temaService = {
  // Sin autenticación: se usa en la pantalla de login para tematizar antes de que el usuario inicie sesión.
  obtenerPorDominio: (dominio: string) => api.get<OrganizacionTema>(`/public/tema?dominio=${encodeURIComponent(dominio)}`),
  // Con sesión: refresca el branding ya autenticado.
  obtenerPropio: () => api.get<OrganizacionTema>('/tema'),
};

export const organizacionService = {
  obtenerPropia: () => api.get<Organizacion>('/organizacion'),
};

export const listasService = {
  listar: (tipo?: string) => api.get<ListaConfiguracion[]>(`/listas${tipo ? `?tipo=${encodeURIComponent(tipo)}` : ''}`),
  crear: (data: { tipo: string; nombre: string; orden?: number }) => api.post<{ id: number }>('/listas', data),
  actualizar: (id: number, data: { nombre: string; orden: number; activo: boolean }) => api.put(`/listas/${id}`, data),
  eliminar: (id: number) => api.delete(`/listas/${id}`),
};

export const tiposVehiculoService = {
  // Trae activos e inactivos, para el panel de Administración → Listas.
  listarTodos: () => api.get<TipoVehiculoCatalogo[]>('/catalogos/tipos-vehiculo/todos'),
  crear: (nombre: string) => api.post<{ id: number }>('/catalogos/tipos-vehiculo', { nombre }),
  actualizar: (id: number, nombre: string, activo: boolean) =>
    api.put(`/catalogos/tipos-vehiculo/${id}`, { nombre, activo }),
};

export const programacionesService = {
  // Si se pasan anio/mes, filtra solo las programaciones de ese mes -
  // usado por la vista de calendario para no cargar todo el histórico.
  listar: (anio?: number, mes?: number) =>
    api.get<Programacion[]>(`/programaciones${buildQuery({ anio, mes })}`),
  obtener: (id: number) => api.get<Programacion>(`/programaciones/${id}`),
  obtenerUltima: () => api.get<Programacion>('/programaciones/ultima'),
  crear: (data: Partial<Programacion>) => api.post<{ id: number }>('/programaciones', data),
  actualizar: (id: number, data: Partial<Programacion>) => api.put(`/programaciones/${id}`, data),
  eliminar: (id: number) => api.delete(`/programaciones/${id}`),
};

export interface SolicitudVehiculoPayload {
  fecha: string; // "YYYY-MM-DD"
  hora_solicitada: string; // "HH:MM"
  hora_finalizacion: string; // "HH:MM"
  punto_encuentro: string;
  destino: string;
  actividad: string;
  motivo: string;
  dependencia?: string;
  // Tipo de vehículo que el solicitante necesita (ej. "Camioneta") - el
  // backend lo guarda como referencia, no como el vehículo asignado.
  tipo_vehiculo_id?: number | null;
}

export interface FiltrosMisSolicitudes {
  estado?: string;
  anio?: number;
  mes?: number;
  page?: number;
  page_size?: number;
}

export const solicitudesVehiculoService = {
  crear: (data: SolicitudVehiculoPayload) =>
    api.post<{ programacion_id: number; item_id: number }>('/solicitudes-vehiculo', data),
  // Devuelve data + meta de paginación — usado por "Mis solicitudes" para
  // no cargar decenas de registros de golpe.
  misSolicitudes: (filtros: FiltrosMisSolicitudes = {}) =>
    api.getWithMeta<ProgramacionItem[]>(`/solicitudes-vehiculo/mias${buildQuery(filtros as Record<string, unknown>)}`),
  aprobar: (itemId: number) => api.put(`/programaciones/items/${itemId}/aprobar`, {}),
  rechazar: (itemId: number, motivo: string) => api.put(`/programaciones/items/${itemId}/rechazar`, { motivo }),
  desbloquear: (itemId: number) => api.put(`/programaciones/items/${itemId}/desbloquear`, {}),
  // Cancelar: acción exclusiva del propio Solicitante sobre su propia
  // fila, distinta de "rechazar" (que es decisión del Administrador).
  cancelar: (itemId: number) => api.put(`/solicitudes-vehiculo/${itemId}/cancelar`, {}),
};

export interface PlantillaSolicitud {
  asunto: string;
  cuerpo_html: string;
}

export interface VencimientoPorMesItem {
  tipo_documento: string;
  placa: string;
  dependencia: string;
  fecha_vencimiento: string;
  dias_restantes: number;
  estado_documento: string;
}

export const vencimientosService = {
  porMes: (anio?: number, mes?: number, tipo?: string) =>
    api.get<VencimientoPorMesItem[]>(
      `/documentos/vencimientos-por-mes${buildQuery({ anio, mes, tipo })}`
    ),
};

// ── Manual de usuario / Ayuda ──────────────────────────────────────────────
export interface HelpContent {
  id: number;
  section_id: string;
  title: string;
  content: string;
  updated_by?: number | null;
  updated_at: string;
  created_at: string;
}

export const helpService = {
  obtener: (sectionId: string) => api.get<HelpContent>(`/help-content/${sectionId}`),
  actualizar: (sectionId: string, content: string) =>
    api.put<{ actualizado: boolean }>(`/help-content/${sectionId}`, { content }),
};

export const plantillaCorreoService = {
  obtenerSolicitudVehiculo: () => api.get<PlantillaSolicitud>('/plantillas-correo/solicitud-vehiculo'),
  guardarSolicitudVehiculo: (data: PlantillaSolicitud) =>
    api.put('/plantillas-correo/solicitud-vehiculo', data),
  obtenerAlertaDocumental: () => api.get<PlantillaSolicitud>('/plantillas-correo/alerta-documental'),
  guardarAlertaDocumental: (data: PlantillaSolicitud) =>
    api.put('/plantillas-correo/alerta-documental', data),
};
