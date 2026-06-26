import { useEffect, useState } from 'react';
import { Save, RotateCcw, Timer } from 'lucide-react';
import { supabase } from '../lib/supabaseClient.js';
import { PRIORITY_LABEL } from '../utils/helpers';

const PRIORITY_ORDER = ['critical', 'high', 'medium', 'low'];

const PRIORITY_ACCENT = {
  critical: 'bg-red-50    border-red-200    text-red-700',
  high:     'bg-amber-50  border-amber-200  text-amber-700',
  medium:   'bg-blue-50   border-blue-200   text-blue-700',
  low:      'bg-emerald-50 border-emerald-200 text-emerald-700',
};

function minutesToHuman(min) {
  if (!min || min < 0) return '—';
  if (min < 60)        return `${min} min`;
  const h = Math.floor(min / 60);
  const m = min % 60;
  if (h < 24) return m ? `${h}h ${m}min` : `${h}h`;
  const d = Math.floor(h / 24);
  const restH = h % 24;
  return restH ? `${d}d ${restH}h` : `${d}d`;
}

export function SlaPolicies({ showToast }) {
  const [policies, setPolicies]   = useState([]);
  const [original, setOriginal]   = useState([]);
  const [loading, setLoading]     = useState(true);
  const [savingPriority, setSaving] = useState(null);

  const load = async () => {
    setLoading(true);
    const { data, error } = await supabase
      .from('sla_policies')
      .select('priority, response_minutes, resolution_minutes, updated_at');
    if (error) {
      console.error('Error cargando sla_policies:', error);
      showToast?.('Error al cargar las políticas de SLA.', 'error');
      setLoading(false);
      return;
    }
    const sorted = [...(data || [])].sort(
      (a, b) => PRIORITY_ORDER.indexOf(a.priority) - PRIORITY_ORDER.indexOf(b.priority)
    );
    setPolicies(sorted);
    setOriginal(sorted.map(p => ({ ...p })));
    setLoading(false);
  };

  useEffect(() => { load(); }, []);

  const setField = (priority, field, value) => {
    setPolicies(prev =>
      prev.map(p => p.priority === priority ? { ...p, [field]: value } : p)
    );
  };

  const isDirty = (priority) => {
    const cur = policies.find(p => p.priority === priority);
    const orig = original.find(p => p.priority === priority);
    if (!cur || !orig) return false;
    return cur.response_minutes !== orig.response_minutes
        || cur.resolution_minutes !== orig.resolution_minutes;
  };

  const reset = (priority) => {
    const orig = original.find(p => p.priority === priority);
    if (!orig) return;
    setPolicies(prev => prev.map(p => p.priority === priority ? { ...orig } : p));
  };

  const save = async (priority) => {
    const cur = policies.find(p => p.priority === priority);
    if (!cur) return;
    const respMin   = parseInt(cur.response_minutes, 10);
    const resolMin  = parseInt(cur.resolution_minutes, 10);
    if (!Number.isFinite(respMin) || respMin <= 0 ||
        !Number.isFinite(resolMin) || resolMin <= 0) {
      showToast?.('Los tiempos deben ser números enteros positivos.', 'error');
      return;
    }
    if (resolMin < respMin) {
      showToast?.('La resolución no puede ser menor que la respuesta.', 'error');
      return;
    }
    setSaving(priority);
    const { error } = await supabase
      .from('sla_policies')
      .update({
        response_minutes:   respMin,
        resolution_minutes: resolMin,
      })
      .eq('priority', priority);
    setSaving(null);
    if (error) {
      console.error('Error guardando sla_policies:', error);
      showToast?.(`Error al guardar: ${error.message}`, 'error');
      return;
    }
    showToast?.(`SLA "${PRIORITY_LABEL[priority]}" actualizado.`);
    await load();
  };

  return (
    <div>
      <h1 className="text-2xl font-bold mb-2 tracking-tight">Políticas de SLA</h1>
      <p className="text-sm text-slate-500 mb-6">
        Define los tiempos máximos de respuesta y resolución por prioridad (ITIL).
        Los cambios afectan únicamente a los <strong>tickets nuevos</strong> — los SLAs
        ya asignados a tickets existentes no se recalculan.
      </p>

      {loading ? (
        <div className="bg-white rounded-2xl p-12 text-center shadow-sm border border-slate-200">
          <p className="text-slate-500">Cargando políticas...</p>
        </div>
      ) : (
        <div className="grid grid-cols-2 gap-4 max-[768px]:grid-cols-1">
          {policies.map(p => {
            const dirty = isDirty(p.priority);
            const saving = savingPriority === p.priority;
            return (
              <div
                key={p.priority}
                className={`rounded-2xl p-5 shadow-sm border-2 transition-colors ${PRIORITY_ACCENT[p.priority]}`}
              >
                <div className="flex items-center gap-2 mb-4">
                  <Timer size={18} />
                  <h3 className="font-bold text-base">
                    Prioridad: {PRIORITY_LABEL[p.priority]}
                  </h3>
                </div>

                <div className="space-y-4">
                  <div>
                    <label className="block text-xs font-bold uppercase tracking-wider mb-1.5 text-slate-700">
                      Tiempo de respuesta (minutos)
                    </label>
                    <div className="flex items-center gap-2">
                      <input
                        type="number"
                        min={1}
                        value={p.response_minutes}
                        onChange={e => setField(p.priority, 'response_minutes', e.target.value)}
                        className="border border-slate-300 rounded-lg px-3 py-2 text-sm bg-white w-32 focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10"
                      />
                      <span className="text-xs text-slate-600">
                        ≈ {minutesToHuman(parseInt(p.response_minutes, 10))}
                      </span>
                    </div>
                  </div>

                  <div>
                    <label className="block text-xs font-bold uppercase tracking-wider mb-1.5 text-slate-700">
                      Tiempo de resolución (minutos)
                    </label>
                    <div className="flex items-center gap-2">
                      <input
                        type="number"
                        min={1}
                        value={p.resolution_minutes}
                        onChange={e => setField(p.priority, 'resolution_minutes', e.target.value)}
                        className="border border-slate-300 rounded-lg px-3 py-2 text-sm bg-white w-32 focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10"
                      />
                      <span className="text-xs text-slate-600">
                        ≈ {minutesToHuman(parseInt(p.resolution_minutes, 10))}
                      </span>
                    </div>
                  </div>
                </div>

                <div className="flex items-center justify-end gap-2 mt-5 pt-4 border-t border-slate-200/60">
                  <button
                    onClick={() => reset(p.priority)}
                    disabled={!dirty || saving}
                    className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-semibold bg-white hover:bg-slate-100 text-slate-700 border border-slate-300 disabled:opacity-40 disabled:cursor-not-allowed transition-colors"
                  >
                    <RotateCcw size={12} /> Revertir
                  </button>
                  <button
                    onClick={() => save(p.priority)}
                    disabled={!dirty || saving}
                    className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs font-semibold bg-blue-600 hover:bg-blue-700 text-white disabled:bg-blue-300 disabled:cursor-not-allowed transition-colors"
                  >
                    <Save size={12} /> {saving ? 'Guardando...' : 'Guardar'}
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
