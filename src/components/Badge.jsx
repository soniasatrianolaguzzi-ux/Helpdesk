const STATUS_CLS = {
  open:          'bg-blue-100 text-blue-700',
  'in-progress': 'bg-violet-100 text-violet-700',
  resolved:      'bg-green-100 text-green-700',
  closed:        'bg-slate-100 text-slate-500',
  reopened:      'bg-amber-100 text-amber-700',
};

const PRIORITY_CLS = {
  critical: 'bg-red-100 text-red-700',
  high:     'bg-orange-100 text-orange-600',
  medium:   'bg-yellow-100 text-yellow-700',
  low:      'bg-green-100 text-green-700',
};

const STATUS_LABEL = {
  open: 'Abierto', 'in-progress': 'En Progreso',
  resolved: 'Resuelto', closed: 'Cerrado', reopened: 'Reabierto',
};

const PRIORITY_LABEL = {
  low: 'Baja', medium: 'Media', high: 'Alta', critical: 'Crítica',
};

export function StatusBadge({ status }) {
  return (
    <span className={`inline-block px-2.5 py-0.5 rounded-full text-xs font-bold whitespace-nowrap ${STATUS_CLS[status] || 'bg-gray-100 text-gray-500'}`}>
      {STATUS_LABEL[status] || status}
    </span>
  );
}

export function PriorityBadge({ priority }) {
  return (
    <span className={`inline-block px-2.5 py-0.5 rounded-full text-xs font-bold whitespace-nowrap ${PRIORITY_CLS[priority] || 'bg-gray-100 text-gray-500'}`}>
      {PRIORITY_LABEL[priority] || priority}
    </span>
  );
}

const SLA_CLS = {
  ok:       'bg-green-100  text-green-700',
  warning:  'bg-amber-100  text-amber-700',
  breached: 'bg-red-100    text-red-700',
  met:      'bg-emerald-50 text-emerald-700',
};

const SLA_ICON = {
  ok: '🟢', warning: '🟡', breached: '🔴', met: '✅',
};

export function SlaBadge({ sla }) {
  if (!sla) return null;
  return (
    <span
      className={`inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-bold whitespace-nowrap ${SLA_CLS[sla.state] || 'bg-gray-100 text-gray-500'}`}
      title={sla.label}
    >
      <span>{SLA_ICON[sla.state]}</span>
      <span>{sla.label}</span>
    </span>
  );
}
