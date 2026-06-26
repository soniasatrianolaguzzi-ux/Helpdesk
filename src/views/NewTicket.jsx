import { useState, useEffect, useRef } from 'react';
import { Send, Upload, X, FileText } from 'lucide-react';
import { priorityToImpactUrgency } from '../utils/helpers.js';

const PRIORITIES = [
  { value: 'low',      label: 'Baja' },
  { value: 'medium',   label: 'Media' },
  { value: 'high',     label: 'Alta' },
  { value: 'critical', label: 'Crítica' },
];

const STORAGE_KEY = 'helpdesk-supabase-auth';

const cls = (err) =>
  `border rounded-lg px-3 py-2 text-sm w-full focus:outline-none focus:ring-2 bg-white transition-colors ${
    err
      ? 'border-red-400 focus:border-red-500 focus:ring-red-500/10'
      : 'border-slate-200 focus:border-blue-500 focus:ring-blue-500/10'
  }`;

function Field({ label, required, error, children }) {
  return (
    <div className="flex flex-col gap-1 mb-3.5">
      <label className="text-sm font-medium text-slate-700">
        {label}{required && <span className="text-red-500 ml-0.5">*</span>}
      </label>
      {children}
      {error && <span className="text-xs text-red-500 font-medium">{error}</span>}
    </div>
  );
}

function SectionLabel({ children }) {
  return (
    <div className="text-[0.7rem] font-bold uppercase tracking-wider text-blue-600 border-b border-slate-200 pb-2 mb-4 mt-5 first:mt-0">
      {children}
    </div>
  );
}

function formatFileSize(bytes) {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}

const MAX_FILE_SIZE = 25 * 1024 * 1024;

const ALLOWED_IMAGE_TYPES = ['image/png', 'image/jpeg', 'image/jpg', 'image/pjpeg'];
const ALLOWED_IMAGE_EXT_RE = /\.(png|jpe?g|jfif|pjp(eg)?)$/i;
const ANY_IMAGE_EXT_RE = /\.(png|jpe?g|jfif|pjp(eg)?|gif|bmp|webp|svg|tiff?|ico|heic|heif|avif)$/i;

const isImageFile = (file) =>
  file.type.startsWith('image/') || ANY_IMAGE_EXT_RE.test(file.name);

const isAllowedImage = (file) =>
  ALLOWED_IMAGE_TYPES.includes(file.type.toLowerCase()) ||
  ALLOWED_IMAGE_EXT_RE.test(file.name);

export function NewTicket({ user, onSubmit, responsables = [] }) {
  // 🆕 user normal tiene campos read-only y NO ve dropdown de responsable
  const isUser = user?.role === 'user';
  // 🆕 admin, tecnico y senior pueden asignar responsable manualmente
  const canAssign = user?.role === 'admin' || user?.role === 'tecnico' || user?.role === 'senior';
  
  const [allCategories, setAllCategories] = useState([]);
  const [submitting, setSubmitting] = useState(false);

  useEffect(() => {
    async function loadCategories() {
      const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
      const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

      const stored = localStorage.getItem(STORAGE_KEY);
      let token = supabaseAnonKey;
      if (stored) {
        try {
          const parsed = JSON.parse(stored);
          token = parsed.access_token || supabaseAnonKey;
        } catch {}
      }

      try {
        const response = await fetch(
          `${supabaseUrl}/rest/v1/categories?is_active=eq.true&select=id,name,area&order=sort_order.asc`,
          {
            headers: {
              'apikey': supabaseAnonKey,
              'Authorization': `Bearer ${token}`,
              'Accept': 'application/json',
            },
          }
        );

        if (response.ok) {
          const data = await response.json();
          console.log('📋 Categorías cargadas:', data.length);
          setAllCategories(data || []);
        } else {
          console.error('Error cargando categorías:', response.status);
        }
      } catch (err) {
        console.error('Error de red al cargar categorías:', err);
      }
    }
    loadCategories();
  }, []);

  const emptyForm = () => ({
    name:        isUser ? (user?.name  || '') : '',
    email:       isUser ? (user?.email || '') : '',
    phone:       '',
    priority:    '',
    reportType:  '',
    category_id: '',
    subject:     '',
    description: '',
    assigned_to: '',
  });

  const [form, setForm] = useState(emptyForm);
  const [errors, setErrors] = useState({});
  const [files, setFiles] = useState([]);
  const [dragging, setDragging] = useState(false);
  const fileInputRef = useRef(null);
  const dragCounter = useRef(0);
  const previewsRef = useRef(new Map());

  const getPreview = (file) => {
    if (!file.type.startsWith('image/')) return null;
    if (!previewsRef.current.has(file)) {
      previewsRef.current.set(file, URL.createObjectURL(file));
    }
    return previewsRef.current.get(file);
  };

  useEffect(() => {
    return () => {
      previewsRef.current.forEach(url => URL.revokeObjectURL(url));
      previewsRef.current.clear();
    };
  }, []);

  const set = (k, v) => setForm(f => ({ ...f, [k]: v }));

  const filteredCategories = allCategories.filter(c => c.area === form.reportType);

  const filteredResponsables = responsables
    .filter(r => {
      if (r.role === 'admin') return true;
      if (form.reportType === 'infraestructura') return r.role === 'tecnico';
      if (form.reportType === 'desarrollo') return r.role === 'senior';
      return false;
    })
    .sort((a, b) => {
      if (a.role === 'admin' && b.role !== 'admin') return -1;
      if (a.role !== 'admin' && b.role === 'admin') return 1;
      return a.name.localeCompare(b.name);
    });

  const processFiles = (selected) => {
    const valid = [];
    const tooBig = [];
    const invalidImg = [];

    for (const file of selected) {
      if (file.size > MAX_FILE_SIZE) {
        tooBig.push(file.name);
        continue;
      }
      if (isImageFile(file) && !isAllowedImage(file)) {
        invalidImg.push(file.name);
        continue;
      }
      valid.push(file);
    }

    const messages = [];
    if (tooBig.length > 0) {
      messages.push(`Estos archivos superan los 25 MB y no se subirán:\n${tooBig.join('\n')}`);
    }
    if (invalidImg.length > 0) {
      messages.push(`Solo se aceptan imágenes en formato PNG o JPEG:\n${invalidImg.join('\n')}`);
    }
    if (messages.length > 0) alert(messages.join('\n\n'));

    if (valid.length > 0) {
      setFiles(prev => [...prev, ...valid]);
    }
  };

  const handleFilesChange = (e) => {
    processFiles(Array.from(e.target.files));
    e.target.value = '';
  };

  const removeFile = (indexToRemove) => {
    const f = files[indexToRemove];
    if (previewsRef.current.has(f)) {
      URL.revokeObjectURL(previewsRef.current.get(f));
      previewsRef.current.delete(f);
    }
    setFiles(files.filter((_, i) => i !== indexToRemove));
  };

  const onDragEnter = (e) => {
    e.preventDefault();
    e.stopPropagation();
    dragCounter.current++;
    if (e.dataTransfer?.items?.length) setDragging(true);
  };

  const onDragLeave = (e) => {
    e.preventDefault();
    e.stopPropagation();
    dragCounter.current--;
    if (dragCounter.current <= 0) {
      dragCounter.current = 0;
      setDragging(false);
    }
  };

  const onDragOver = (e) => {
    e.preventDefault();
    e.stopPropagation();
  };

  const onDrop = (e) => {
    e.preventDefault();
    e.stopPropagation();
    dragCounter.current = 0;
    setDragging(false);
    processFiles(Array.from(e.dataTransfer.files));
  };

  const validate = () => {
    const e = {};
    if (!form.name.trim())  e.name  = 'El nombre es requerido.';
    if (!form.email.trim()) e.email = 'El correo es requerido.';
    else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email)) e.email = 'Ingresa un correo válido.';
    if (!form.priority)     e.priority    = 'Selecciona una prioridad.';
    if (!form.reportType)   e.reportType  = 'Selecciona un área.';
    if (!form.category_id)  e.category_id = 'Selecciona una sub área.';

    const subjectTrim = form.subject.trim();
    if (!subjectTrim) {
      e.subject = 'El asunto es requerido.';
    } else if (subjectTrim.length < 5) {
      e.subject = 'El asunto debe tener al menos 5 caracteres.';
    }

    const descTrim = form.description.trim();
    if (!descTrim) {
      e.description = 'La descripción es requerida.';
    } else if (descTrim.length < 10) {
      e.description = 'La descripción debe tener al menos 10 caracteres.';
    }

    setErrors(e);
    return Object.keys(e).length === 0;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!validate()) return;
    
    setSubmitting(true);
    try {
      // El usuario elige la prioridad directamente; mapeamos a impact/urgency
      // (campos NOT NULL en BD) de forma transparente para el usuario.
      const { impact, urgency } = priorityToImpactUrgency(form.priority);
      await onSubmit({
        ...form,
        impact,
        urgency,
        category_id: parseInt(form.category_id, 10),
        assigned_to: form.assigned_to || null,
        files:       files,
      });
      setForm(emptyForm());
      previewsRef.current.forEach(url => URL.revokeObjectURL(url));
      previewsRef.current.clear();
      setFiles([]);
      setErrors({});
    } finally {
      setSubmitting(false);
    }
  };

  const clear = () => {
    setForm(emptyForm());
    previewsRef.current.forEach(url => URL.revokeObjectURL(url));
    previewsRef.current.clear();
    setFiles([]);
    setErrors({});
  };

  return (
    <div>
      <h1 className="text-2xl font-bold mb-6 tracking-tight">Nueva Solicitud</h1>
      <div className="bg-white rounded-2xl p-8 shadow-sm border border-slate-200 max-w-3xl">
        <form onSubmit={handleSubmit} noValidate>

          <SectionLabel>Información del Solicitante</SectionLabel>
          <div className="grid grid-cols-2 gap-4 max-[580px]:grid-cols-1">
            <Field label="Nombre del Solicitante" required error={errors.name}>
              <input
                className={cls(errors.name) + (isUser ? ' bg-slate-50 cursor-default' : '')}
                placeholder="Ej. Juan García"
                value={form.name}
                onChange={e => set('name', e.target.value)}
                readOnly={isUser}
              />
            </Field>
            <Field label="Correo Electrónico" required error={errors.email}>
              <input
                type="email"
                className={cls(errors.email) + (isUser ? ' bg-slate-50 cursor-default' : '')}
                placeholder="correo@empresa.com"
                value={form.email}
                onChange={e => set('email', e.target.value)}
                readOnly={isUser}
              />
            </Field>
          </div>
          <div className="grid grid-cols-2 gap-4 max-[580px]:grid-cols-1">
            <Field label="Teléfono / Ext.">
              <input className={cls()} placeholder="Ej. 55 1234-5678 Ext. 101" value={form.phone} onChange={e => set('phone', e.target.value)} />
            </Field>
            <Field label="Prioridad" required error={errors.priority}>
              <select className={cls(errors.priority)} value={form.priority} onChange={e => set('priority', e.target.value)}>
                <option value="">-- Seleccionar --</option>
                {PRIORITIES.map(p => <option key={p.value} value={p.value}>{p.label}</option>)}
              </select>
            </Field>
          </div>

          <SectionLabel>Clasificación</SectionLabel>
          <div className="grid grid-cols-2 gap-4 max-[580px]:grid-cols-1">
            <Field label="Área" required error={errors.reportType}>
              <select
                className={cls(errors.reportType)}
                value={form.reportType}
                onChange={e => {
                  set('reportType', e.target.value);
                  set('category_id', '');
                  set('assigned_to', '');
                }}
              >
                <option value="">-- Seleccionar --</option>
                <option value="desarrollo">Desarrollo</option>
                <option value="infraestructura">Infraestructura</option>
              </select>
            </Field>
            <Field label="Sub Área" required error={errors.category_id}>
              <select
                className={cls(errors.category_id)}
                value={form.category_id}
                onChange={e => set('category_id', e.target.value)}
                disabled={!form.reportType}
              >
                <option value="">
                  {form.reportType ? '-- Seleccionar --' : 'Selecciona un área primero'}
                </option>
                {filteredCategories.map(c => (
                  <option key={c.id} value={c.id}>{c.name}</option>
                ))}
              </select>
            </Field>
          </div>

          <SectionLabel>Detalle del Problema</SectionLabel>
          <Field label="Asunto" required error={errors.subject}>
            <input
              className={cls(errors.subject)}
              placeholder="Resumen breve del problema (mín. 5 caracteres)"
              value={form.subject}
              onChange={e => set('subject', e.target.value)}
            />
          </Field>
          <Field label="Descripción del Problema" required error={errors.description}>
            <textarea
              className={cls(errors.description) + ' resize-y min-h-[120px]'}
              placeholder="Describe el problema con el mayor detalle posible (mín. 10 caracteres)"
              value={form.description}
              onChange={e => set('description', e.target.value)}
            />
          </Field>
          <Field label="Datos Adjuntos">
            <input
              ref={fileInputRef}
              type="file"
              multiple
              accept=".png,.jpg,.jpeg,.jfif,.pjp,.pjpeg,.pdf,.doc,.docx,.xls,.xlsx,.txt"
              className="hidden"
              onChange={handleFilesChange}
            />
            <div
              role="button"
              tabIndex={0}
              onClick={() => fileInputRef.current?.click()}
              onKeyDown={(e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                  e.preventDefault();
                  fileInputRef.current?.click();
                }
              }}
              onDragEnter={onDragEnter}
              onDragLeave={onDragLeave}
              onDragOver={onDragOver}
              onDrop={onDrop}
              className={`border-2 border-dashed rounded-lg px-4 py-6 text-center cursor-pointer transition-colors ${
                dragging
                  ? 'border-blue-500 bg-blue-50'
                  : 'border-slate-300 hover:border-blue-400 bg-slate-50'
              }`}
            >
              <Upload size={28} className="mx-auto text-slate-400 mb-2 pointer-events-none" />
              <p className="text-sm text-slate-600 pointer-events-none">
                <span className="font-semibold text-blue-600">Haz clic</span> o arrastra archivos aquí
              </p>
              <p className="text-xs text-slate-400 mt-1 pointer-events-none">
                Imágenes (PNG, JPEG), PDF, Word, Excel o texto. Máximo 25 MB por archivo.
              </p>
            </div>
          </Field>
          {files.length > 0 && (
            <div className="grid grid-cols-2 gap-2 mb-3.5 max-[580px]:grid-cols-1">
              {files.map((f, i) => {
                const preview = getPreview(f);
                return (
                  <div key={i} className="flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-lg p-2">
                    {preview ? (
                      <img
                        src={preview}
                        alt={f.name}
                        className="w-12 h-12 object-cover rounded flex-shrink-0 border border-slate-200"
                      />
                    ) : (
                      <div className="w-12 h-12 flex items-center justify-center bg-slate-200 rounded flex-shrink-0">
                        <FileText size={20} className="text-slate-500" />
                      </div>
                    )}
                    <div className="flex-1 min-w-0">
                      <p className="text-xs font-medium truncate">{f.name}</p>
                      <p className="text-xs text-slate-400">{formatFileSize(f.size)}</p>
                    </div>
                    <button
                      type="button"
                      onClick={() => removeFile(i)}
                      className="text-slate-400 hover:text-red-600 flex-shrink-0"
                      aria-label="Quitar archivo"
                    >
                      <X size={16} />
                    </button>
                  </div>
                );
              })}
            </div>
          )}

          {/* 🆕 Responsable — visible para admin, tecnico y senior */}
          {canAssign && (
            <Field label="Responsable Asignado">
              <select
                className={cls()}
                value={form.assigned_to}
                onChange={e => set('assigned_to', e.target.value)}
                disabled={!form.reportType}
              >
                <option value="">
                  {form.reportType
                    ? `🤖 Auto-asignar al menos cargado (${filteredResponsables.length} disponibles)`
                    : 'Selecciona un área primero'
                  }
                </option>
                {filteredResponsables.map(r => (
                  <option key={r.id} value={r.id}>
                    {r.name} ({r.role})
                  </option>
                ))}
              </select>
              {form.reportType && (
                <span className="text-xs text-slate-500">
                  💡 Si dejas en blanco, el sistema asignará automáticamente al responsable con menos carga de trabajo.
                </span>
              )}
            </Field>
          )}

          <div className="flex justify-end gap-3 mt-5 pt-5 border-t border-slate-200">
            <button
              type="button"
              onClick={clear}
              disabled={submitting}
              className="px-5 py-2 rounded-lg text-sm font-semibold bg-slate-200 hover:bg-slate-300 text-slate-700 transition-colors disabled:opacity-50"
            >
              Limpiar
            </button>
            <button
              type="submit"
              disabled={submitting}
              className="flex items-center gap-2 px-5 py-2 rounded-lg text-sm font-semibold bg-[#fb2c36] hover:bg-[#e0252f] text-white shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <Send size={15} /> {submitting ? 'Enviando...' : 'Enviar Solicitud'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}