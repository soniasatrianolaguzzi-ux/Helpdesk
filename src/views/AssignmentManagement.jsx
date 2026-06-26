import { useState, useMemo } from 'react';
import { Users, Plus, X, Filter, Wrench, Code, ShieldCheck, Loader2 } from 'lucide-react';
import { initials, avatarColor } from '../utils/helpers';

// Etiqueta y estilo del rol
function getRoleStyle(role) {
  switch (role) {
    case 'admin':
      return { label: 'Admin', Icon: ShieldCheck, className: 'bg-blue-100 text-blue-700' };
    case 'tecnico':
      return { label: 'Técnico', Icon: Wrench, className: 'bg-orange-100 text-orange-700' };
    case 'senior':
      return { label: 'Senior', Icon: Code, className: 'bg-purple-100 text-purple-700' };
    default:
      return { label: role, Icon: Users, className: 'bg-slate-100 text-slate-700' };
  }
}

// Color de la barra de carga según el peso
function getLoadColor(weight) {
  if (weight === 0) return 'bg-emerald-500';
  if (weight <= 4) return 'bg-blue-500';
  if (weight <= 10) return 'bg-amber-500';
  return 'bg-red-500';
}

// Componente para mostrar a un responsable de la sub-área
function ResponsableChip({ assignment, workload, onRemove, removing }) {
  const profile = assignment.profiles;
  if (!profile) return null;
  
  const roleStyle = getRoleStyle(profile.role);
  const RoleIcon = roleStyle.Icon;
  const w = workload || { tickets: 0, weight: 0 };
  const loadColor = getLoadColor(w.weight);

  return (
    <div className="flex items-center gap-2 bg-white border border-slate-200 rounded-lg px-2.5 py-1.5 hover:shadow-sm transition-shadow">
      {/* Avatar */}
      <span
        className="inline-flex items-center justify-center w-7 h-7 rounded-full text-[0.6rem] font-bold text-white flex-shrink-0"
        style={{ background: avatarColor(profile.name) }}
      >
        {initials(profile.name)}
      </span>
      
      {/* Info */}
      <div className="min-w-0">
        <div className="text-xs font-semibold truncate max-w-[150px]">{profile.name.split(' ').slice(0, 2).join(' ')}</div>
        <div className="flex items-center gap-1 mt-0.5">
          <span className={`inline-flex items-center gap-0.5 text-[0.55rem] font-bold px-1.5 py-0.5 rounded uppercase ${roleStyle.className}`}>
            <RoleIcon size={8} />
            {roleStyle.label}
          </span>
          <span className={`text-[0.6rem] font-bold px-1.5 py-0.5 rounded text-white ${loadColor}`} title={`${w.tickets} tickets activos · peso ${w.weight}`}>
            {w.tickets} · {w.weight}p
          </span>
        </div>
      </div>

      {/* Botón eliminar */}
      <button
        onClick={() => {
          if (confirm(`¿Quitar a ${profile.name} de esta sub-área?`)) {
            onRemove(assignment.id);
          }
        }}
        disabled={removing}
        className="flex-shrink-0 hover:bg-red-100 hover:text-red-600 text-slate-400 rounded p-1 transition-colors disabled:opacity-50"
        title="Quitar responsable"
      >
        <X size={13} />
      </button>
    </div>
  );
}

// Componente para agregar responsable
function AddResponsableButton({ categoryId, allUsers, currentUserIds, onAdd, adding }) {
  const [open, setOpen] = useState(false);
  const availableUsers = allUsers.filter(u => !currentUserIds.includes(u.id));

  const handleAdd = async (userId) => {
    setOpen(false);
    const result = await onAdd(categoryId, userId);
    if (!result.ok) {
      alert('Error: ' + result.error);
    }
  };

  return (
    <div className="relative">
      <button
        onClick={() => setOpen(!open)}
        disabled={adding || availableUsers.length === 0}
        className="flex items-center gap-1 bg-blue-50 hover:bg-blue-100 text-blue-700 border border-blue-200 rounded-lg px-2.5 py-1.5 text-xs font-semibold transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
        title={availableUsers.length === 0 ? 'No hay usuarios disponibles para agregar' : 'Agregar responsable'}
      >
        <Plus size={13} />
        Agregar
      </button>
      
      {open && availableUsers.length > 0 && (
        <>
          <div className="fixed inset-0 z-10" onClick={() => setOpen(false)} />
          <div className="absolute left-0 mt-1 w-64 bg-white rounded-xl shadow-xl border border-slate-200 z-20 overflow-hidden max-h-[320px] overflow-y-auto">
            {availableUsers.map(u => {
              const roleStyle = getRoleStyle(u.role);
              const RoleIcon = roleStyle.Icon;
              return (
                <button
                  key={u.id}
                  onClick={() => handleAdd(u.id)}
                  className="w-full flex items-center gap-2 px-3 py-2 hover:bg-slate-50 transition-colors text-left border-b border-slate-100 last:border-b-0"
                >
                  <span
                    className="inline-flex items-center justify-center w-7 h-7 rounded-full text-[0.6rem] font-bold text-white flex-shrink-0"
                    style={{ background: avatarColor(u.name) }}
                  >
                    {initials(u.name)}
                  </span>
                  <div className="flex-1 min-w-0">
                    <div className="text-xs font-semibold truncate">{u.name}</div>
                    <span className={`inline-flex items-center gap-0.5 text-[0.55rem] font-bold px-1.5 py-0.5 rounded uppercase mt-0.5 ${roleStyle.className}`}>
                      <RoleIcon size={8} />
                      {roleStyle.label}
                    </span>
                  </div>
                </button>
              );
            })}
          </div>
        </>
      )}
    </div>
  );
}

// ─── Vista principal ─────────────────────────────────────────────────────────

const AREA_FILTERS = [
  { value: 'all',             label: 'Todas las áreas' },
  { value: 'infraestructura', label: 'Infraestructura' },
  { value: 'desarrollo',      label: 'Desarrollo' },
];

export function AssignmentManagement({
  categories,
  assignments,
  allUsers,
  workloads,
  loading,
  addAssignment,
  removeAssignment,
}) {
  const [areaFilter, setAreaFilter] = useState('all');
  const [busyId, setBusyId] = useState(null);

  // Agrupar las asignaciones por categoría
  const assignmentsByCategory = useMemo(() => {
    const map = {};
    assignments.forEach(a => {
      if (!map[a.category_id]) map[a.category_id] = [];
      map[a.category_id].push(a);
    });
    return map;
  }, [assignments]);

  // Filtrar categorías por área
  const filteredCategories = useMemo(() => {
    if (areaFilter === 'all') return categories;
    return categories.filter(c => c.area === areaFilter);
  }, [categories, areaFilter]);

  const handleAdd = async (categoryId, userId) => {
    setBusyId(categoryId);
    try {
      return await addAssignment(categoryId, userId);
    } finally {
      setBusyId(null);
    }
  };

  const handleRemove = async (assignmentId) => {
    setBusyId(assignmentId);
    try {
      await removeAssignment(assignmentId);
    } finally {
      setBusyId(null);
    }
  };

  // Stats globales
  const totalCategories = categories.length;
  const categoriesWithoutResp = categories.filter(c => !assignmentsByCategory[c.id] || assignmentsByCategory[c.id].length === 0).length;
  const totalAssignments = assignments.length;

  if (loading) {
    return (
      <div className="flex items-center justify-center py-16">
        <Loader2 size={32} className="animate-spin text-blue-600" />
      </div>
    );
  }

  return (
    <div>
      <h1 className="text-2xl font-bold mb-2 tracking-tight">Asignaciones Automáticas</h1>
      <p className="text-sm text-slate-500 mb-6">
        Configura quién atiende cada sub-área. Cuando un ticket no tiene responsable, el sistema lo asigna automáticamente al menos cargado.
      </p>

      {/* Stats cards */}
      <div className="grid grid-cols-3 gap-3 mb-6 max-[600px]:grid-cols-1">
        <div className="bg-white rounded-xl p-4 shadow-sm border border-slate-200">
          <div className="text-xs text-slate-400 font-medium uppercase tracking-wider">Sub-áreas</div>
          <div className="text-2xl font-bold mt-1">{totalCategories}</div>
        </div>
        <div className="bg-white rounded-xl p-4 shadow-sm border border-slate-200">
          <div className="text-xs text-slate-400 font-medium uppercase tracking-wider">Asignaciones</div>
          <div className="text-2xl font-bold mt-1">{totalAssignments}</div>
        </div>
        <div className={`rounded-xl p-4 shadow-sm border ${categoriesWithoutResp > 0 ? 'bg-red-50 border-red-200' : 'bg-emerald-50 border-emerald-200'}`}>
          <div className={`text-xs font-medium uppercase tracking-wider ${categoriesWithoutResp > 0 ? 'text-red-600' : 'text-emerald-600'}`}>
            Sin responsables
          </div>
          <div className={`text-2xl font-bold mt-1 ${categoriesWithoutResp > 0 ? 'text-red-700' : 'text-emerald-700'}`}>
            {categoriesWithoutResp}
          </div>
        </div>
      </div>

      {/* Filtro */}
      <div className="bg-white rounded-xl p-3 mb-6 shadow-sm border border-slate-200 flex items-center gap-2 flex-wrap">
        <Filter size={16} className="text-slate-500 ml-1" />
        <span className="text-xs font-semibold text-slate-600 uppercase tracking-wider mr-1">
          Filtrar:
        </span>
        {AREA_FILTERS.map(f => (
          <button
            key={f.value}
            onClick={() => setAreaFilter(f.value)}
            className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors ${
              areaFilter === f.value
                ? 'bg-blue-600 text-white shadow-sm'
                : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
            }`}
          >
            {f.label}
          </button>
        ))}
      </div>

      {/* Lista de sub-áreas */}
      <div className="flex flex-col gap-3">
        {filteredCategories.length === 0 ? (
          <div className="bg-white rounded-xl p-12 text-center shadow-sm border border-slate-200">
            <Users size={32} className="mx-auto mb-2 text-slate-300" />
            <p className="text-slate-500 text-sm">No hay sub-áreas que coincidan.</p>
          </div>
        ) : (
          filteredCategories.map(cat => {
            const catAssignments = assignmentsByCategory[cat.id] || [];
            const currentUserIds = catAssignments.map(a => a.user_id);
            const isEmpty = catAssignments.length === 0;
            
            return (
              <div
                key={cat.id}
                className={`bg-white rounded-xl p-4 shadow-sm border ${isEmpty ? 'border-amber-300 bg-amber-50/30' : 'border-slate-200'}`}
              >
                <div className="flex items-start justify-between gap-3 mb-3 max-[600px]:flex-col">
                  <div className="min-w-0">
                    <div className="flex items-center gap-2 mb-1">
                      <span className={`text-[0.6rem] font-bold uppercase tracking-wider px-2 py-0.5 rounded-full ${
                        cat.area === 'infraestructura' 
                          ? 'bg-orange-100 text-orange-700' 
                          : 'bg-purple-100 text-purple-700'
                      }`}>
                        {cat.area}
                      </span>
                      {isEmpty && (
                        <span className="text-[0.6rem] font-bold uppercase tracking-wider px-2 py-0.5 rounded-full bg-amber-100 text-amber-700">
                          ⚠️ Sin responsables
                        </span>
                      )}
                    </div>
                    <h3 className="font-semibold text-base">{cat.name}</h3>
                    <p className="text-xs text-slate-500 mt-0.5">
                      {catAssignments.length} responsable{catAssignments.length !== 1 ? 's' : ''} asignado{catAssignments.length !== 1 ? 's' : ''}
                    </p>
                  </div>
                  
                  <AddResponsableButton
                    categoryId={cat.id}
                    allUsers={allUsers}
                    currentUserIds={currentUserIds}
                    onAdd={handleAdd}
                    adding={busyId === cat.id}
                  />
                </div>

                {/* Chips de responsables */}
                {catAssignments.length > 0 && (
                  <div className="flex flex-wrap gap-2">
                    {catAssignments.map(a => (
                      <ResponsableChip
                        key={a.id}
                        assignment={a}
                        workload={workloads[a.user_id]}
                        onRemove={handleRemove}
                        removing={busyId === a.id}
                      />
                    ))}
                  </div>
                )}
              </div>
            );
          })
        )}
      </div>

      {/* Leyenda de colores */}
      <div className="mt-6 bg-white rounded-xl p-4 shadow-sm border border-slate-200">
        <div className="text-xs font-semibold text-slate-600 uppercase tracking-wider mb-2">Leyenda de carga</div>
        <div className="flex flex-wrap gap-3 text-xs text-slate-600">
          <div className="flex items-center gap-1.5">
            <span className="inline-block w-3 h-3 rounded bg-emerald-500"></span>
            Sin carga (0)
          </div>
          <div className="flex items-center gap-1.5">
            <span className="inline-block w-3 h-3 rounded bg-blue-500"></span>
            Carga baja (1-4)
          </div>
          <div className="flex items-center gap-1.5">
            <span className="inline-block w-3 h-3 rounded bg-amber-500"></span>
            Carga media (5-10)
          </div>
          <div className="flex items-center gap-1.5">
            <span className="inline-block w-3 h-3 rounded bg-red-500"></span>
            Carga alta (10+)
          </div>
        </div>
        <p className="text-[0.65rem] text-slate-400 mt-2">
          💡 Pesos: Baja=1 · Media=2 · Alta=4 · Crítica=8. Los tickets resueltos no cuentan.
        </p>
      </div>
    </div>
  );
}