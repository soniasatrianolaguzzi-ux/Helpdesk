import { useState, useEffect, useMemo } from 'react';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  PieChart, Pie, Cell, Legend,
} from 'recharts';
import {
  ClipboardList, Clock, RefreshCw, CheckCircle, RotateCcw,
  AlertTriangle, AlertCircle, Calendar, Target, Timer,
} from 'lucide-react';
import { TicketCard } from '../components/TicketCard';
import { StatusBadge, PriorityBadge, SlaBadge } from '../components/Badge';
import { initials, avatarColor, padId, formatDate, getSlaStatus } from '../utils/helpers';
import { supabase } from '../lib/supabaseClient.js';

// ─── Componentes auxiliares ───────────────────────────────────────────────────

function StatCard({ value, label, accent, Icon }) {
  return (
    <div
      className="bg-white rounded-xl p-4 flex items-center gap-3 shadow-sm border-t-[3px] hover:-translate-y-0.5 hover:shadow-md transition-all"
      style={{ borderTopColor: accent }}
    >
      <div className="rounded-lg p-2.5 flex-shrink-0" style={{ background: accent + '1a', color: accent }}>
        <Icon size={19} />
      </div>
      <div>
        <div className="text-[1.55rem] font-bold leading-none tracking-tight">{value}</div>
        <div className="text-[0.67rem] text-slate-400 mt-1 font-medium uppercase tracking-wider">{label}</div>
      </div>
    </div>
  );
}

function SectionTitle({ children }) {
  return (
    <div className="flex items-center gap-3 mb-4">
      <h2 className="text-[1.05rem] font-semibold whitespace-nowrap">{children}</h2>
      <div className="flex-1 h-px bg-slate-200" />
    </div>
  );
}

const DATE_RANGES = [
  { value: 7,    label: 'Últimos 7 días' },
  { value: 30,   label: 'Últimos 30 días' },
  { value: 90,   label: 'Últimos 90 días' },
  { value: null, label: 'Todo el tiempo' },
];

function DateRangeFilter({ value, onChange }) {
  return (
    <div className="bg-white rounded-xl p-3 mb-6 shadow-sm border border-slate-200 flex items-center gap-2 flex-wrap">
      <Calendar size={16} className="text-slate-500 ml-1" />
      <span className="text-xs font-semibold text-slate-600 uppercase tracking-wider mr-1">
        Periodo:
      </span>
      {DATE_RANGES.map(r => (
        <button
          key={r.label}
          onClick={() => onChange(r.value)}
          className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors ${
            value === r.value
              ? 'bg-blue-600 text-white shadow-sm'
              : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
          }`}
        >
          {r.label}
        </button>
      ))}
    </div>
  );
}

// ─── 🆕 Item compacto para listas de Atención ─────────────────────────────────
function AlertTicketItem({ ticket, onClick, daysOverdue }) {
  return (
    <div
      onClick={onClick}
      className="flex items-center justify-between gap-3 px-3 py-2.5 rounded-lg hover:bg-white cursor-pointer transition-colors border border-transparent hover:border-slate-200"
    >
      <div className="flex items-center gap-3 min-w-0 flex-1">
        <span className="text-[0.67rem] font-mono font-bold text-slate-500 flex-shrink-0">
          {padId(ticket.id)}
        </span>
        <div className="min-w-0 flex-1">
          <div className="text-sm font-semibold truncate">{ticket.subject}</div>
          <div className="text-xs text-slate-500 truncate">
            {ticket.asset || 'Sin asignar'} · {formatDate(ticket.updatedAt || ticket.createdAt)}
          </div>
        </div>
      </div>
      <div className="flex items-center gap-2 flex-shrink-0">
        <PriorityBadge priority={ticket.priority} />
        {daysOverdue !== undefined && (
          <span className="text-[0.65rem] font-bold text-red-600 bg-red-50 px-2 py-1 rounded-md whitespace-nowrap">
            {daysOverdue}d
          </span>
        )}
      </div>
    </div>
  );
}

// ─── Configuración de prioridades ─────────────────────────────────────────────
const PRIORITY_CONFIG = {
  critical: { label: 'Crítica', color: '#dc2626' },
  high:     { label: 'Alta',    color: '#f59e0b' },
  medium:   { label: 'Media',   color: '#3b82f6' },
  low:      { label: 'Baja',    color: '#10b981' },
};

const AREA_CONFIG = {
  infraestructura: { label: 'Infraestructura', color: '#f97316' },
  desarrollo:      { label: 'Desarrollo',      color: '#8b5cf6' },
};

const MONTH_NAMES = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];

// 🆕 Días máximos sin actualizar según prioridad antes de marcar como vencido
const OVERDUE_THRESHOLDS = {
  critical: 1,
  high:     3,
  medium:   7,
  low:      14,
};

// ─── Dashboard principal ──────────────────────────────────────────────────────

export function Dashboard({ tickets, onTicketClick }) {
  const [clock, setClock] = useState(() =>
    new Date().toLocaleTimeString('es-MX', { hour: '2-digit', minute: '2-digit', second: '2-digit' })
  );
  const [dateRange, setDateRange] = useState(30);

  useEffect(() => {
    const id = setInterval(
      () => setClock(new Date().toLocaleTimeString('es-MX', { hour: '2-digit', minute: '2-digit', second: '2-digit' })),
      1000
    );
    return () => clearInterval(id);
  }, []);

  useEffect(() => {
    supabase.rpc('fn_refresh_sla_breaches').then(({ error }) => {
      if (error) console.warn('No se pudo refrescar breaches de SLA:', error.message);
    });
  }, []);

  const filteredTickets = useMemo(() => {
    if (dateRange === null) return tickets;
    const cutoff = new Date();
    cutoff.setDate(cutoff.getDate() - dateRange);
    return tickets.filter(t => new Date(t.createdAt) >= cutoff);
  }, [tickets, dateRange]);

  // ─── KPIs ──────────────────────────────────────────────────────────────────
  const total      = filteredTickets.length;
  const open       = filteredTickets.filter(t => t.status === 'open').length;
  const inProgress = filteredTickets.filter(t => t.status === 'in-progress').length;
  const resolved   = filteredTickets.filter(t => t.status === 'resolved' || t.status === 'closed').length;
  const reopened   = filteredTickets.filter(t => t.status === 'reopened').length;

  // ─── Métricas tiempo real ─────────────────────────────────────────────────
  const today      = new Date().toDateString();
  const todayCount = tickets.filter(t => new Date(t.createdAt).toDateString() === today).length;
  const withTime   = filteredTickets.filter(t => (t.status === 'resolved' || t.status === 'closed') && t.updatedAt);
  let avgTime = '—';
  if (withTime.length) {
    const avgMs = withTime.reduce((s, t) => s + (new Date(t.updatedAt) - new Date(t.createdAt)), 0) / withTime.length;
    const h = Math.round(avgMs / 3600000);
    avgTime = h < 24 ? `${h}h` : `${Math.round(h / 24)}d`;
  }
  const rate = total ? Math.round(resolved / total * 100) : 0;

  // ─── 🆕 Tickets VENCIDOS ──────────────────────────────────────────────────
  // Usa SIEMPRE todos los tickets (no filtra por dateRange) porque la alerta debe ser absoluta.
  const overdueTickets = useMemo(() => {
    const now = new Date();
    return tickets
      .filter(t => t.status !== 'resolved' && t.status !== 'closed')
      .map(t => {
        const lastUpdate = new Date(t.updatedAt || t.createdAt);
        const daysSince = Math.floor((now - lastUpdate) / (1000 * 60 * 60 * 24));
        const threshold = OVERDUE_THRESHOLDS[t.priority] ?? 7;
        return { ticket: t, daysSince, threshold, isOverdue: daysSince >= threshold };
      })
      .filter(item => item.isOverdue)
      .sort((a, b) => b.daysSince - a.daysSince) // Más vencidos primero
      .slice(0, 5); // Solo top 5 para no saturar
  }, [tickets]);

  // ─── 🆕 Cumplimiento SLA (ITIL) ───────────────────────────────────────────
  const slaCompliance = useMemo(() => {
    const closedInRange = filteredTickets.filter(
      t => (t.status === 'resolved' || t.status === 'closed') && t.slaResponseDueAt
    );
    if (closedInRange.length === 0) return { response: null, resolution: null, total: 0 };

    let respMet = 0;
    let respTotal = 0;
    let resolMet = 0;
    let resolTotal = 0;

    closedInRange.forEach(t => {
      if (t.slaResponseDueAt && t.firstResponseAt) {
        respTotal++;
        if (new Date(t.firstResponseAt) <= new Date(t.slaResponseDueAt)) respMet++;
      } else if (t.slaResponseDueAt && !t.firstResponseAt) {
        // Cerrado sin primera respuesta registrada: cuenta como no cumplido
        respTotal++;
      }

      if (t.slaResolveDueAt && t.resolvedAt) {
        resolTotal++;
        if (new Date(t.resolvedAt) <= new Date(t.slaResolveDueAt)) resolMet++;
      }
    });

    return {
      response:   respTotal  > 0 ? Math.round(respMet  / respTotal  * 100) : null,
      resolution: resolTotal > 0 ? Math.round(resolMet / resolTotal * 100) : null,
      total: closedInRange.length,
    };
  }, [filteredTickets]);

  // ─── 🆕 Tickets en riesgo de incumplir SLA (abiertos) ─────────────────────
  const slaAtRisk = useMemo(() => {
    return tickets
      .map(t => ({ ticket: t, sla: getSlaStatus(t) }))
      .filter(({ sla, ticket }) =>
        sla && (sla.state === 'breached' || sla.state === 'warning') &&
        ticket.status !== 'resolved' && ticket.status !== 'closed'
      )
      .sort((a, b) => {
        // Vencidos primero, luego por menor tiempo restante
        if (a.sla.state === 'breached' && b.sla.state !== 'breached') return -1;
        if (a.sla.state !== 'breached' && b.sla.state === 'breached') return 1;
        return (a.sla.remainingMs || 0) - (b.sla.remainingMs || 0);
      })
      .slice(0, 5);
  }, [tickets]);

  // ─── 🆕 Tickets CRÍTICOS sin asignar ──────────────────────────────────────
  const criticalUnassigned = useMemo(() => {
    return tickets
      .filter(t =>
        (t.priority === 'critical' || t.priority === 'high') &&
        !t.assigned_to &&
        t.status !== 'resolved' &&
        t.status !== 'closed'
      )
      .sort((a, b) => {
        // Primero los críticos, luego los altos
        if (a.priority === 'critical' && b.priority !== 'critical') return -1;
        if (a.priority !== 'critical' && b.priority === 'critical') return 1;
        return new Date(a.createdAt) - new Date(b.createdAt); // Más viejos primero
      })
      .slice(0, 5);
  }, [tickets]);

  // ─── Datos: tickets por mes ────────────────────────────────────────────────
  const monthlyData = useMemo(() => {
    const now = new Date();
    const months = [];
    for (let i = 5; i >= 0; i--) {
      const d = new Date(now.getFullYear(), now.getMonth() - i, 1);
      months.push({
        key: `${d.getFullYear()}-${d.getMonth()}`,
        label: `${MONTH_NAMES[d.getMonth()]} ${d.getFullYear().toString().slice(-2)}`,
        count: 0,
      });
    }
    tickets.forEach(t => {
      const d = new Date(t.createdAt);
      const key = `${d.getFullYear()}-${d.getMonth()}`;
      const m = months.find(x => x.key === key);
      if (m) m.count++;
    });
    return months;
  }, [tickets]);

  // ─── Datos: prioridad ─────────────────────────────────────────────────────
  const priorityData = useMemo(() => {
    const counts = { critical: 0, high: 0, medium: 0, low: 0 };
    filteredTickets.forEach(t => {
      if (counts[t.priority] !== undefined) counts[t.priority]++;
    });
    return Object.entries(counts)
      .filter(([, count]) => count > 0)
      .map(([key, count]) => ({
        name: PRIORITY_CONFIG[key].label,
        value: count,
        color: PRIORITY_CONFIG[key].color,
      }));
  }, [filteredTickets]);

  // ─── Datos: área ──────────────────────────────────────────────────────────
  const areaData = useMemo(() => {
    const counts = { infraestructura: 0, desarrollo: 0 };
    filteredTickets.forEach(t => {
      if (counts[t.reportType] !== undefined) counts[t.reportType]++;
    });
    return Object.entries(counts)
      .filter(([, count]) => count > 0)
      .map(([key, count]) => ({
        name: AREA_CONFIG[key].label,
        value: count,
        color: AREA_CONFIG[key].color,
      }));
  }, [filteredTickets]);

  // ─── Categorías ────────────────────────────────────────────────────────────
  const catCounts = {};
  filteredTickets.forEach(t => { if (t.category) catCounts[t.category] = (catCounts[t.category] || 0) + 1; });
  const catData = Object.entries(catCounts)
    .sort((a, b) => b[1] - a[1])
    .slice(0, 10)
    .map(([name, value]) => ({ name, value }));

  // ─── Responsables ──────────────────────────────────────────────────────────
  const respMap = {};
  filteredTickets.forEach(t => {
    const name = (t.asset || '').trim() || 'Sin asignar';
    if (!respMap[name]) respMap[name] = { total: 0, resolved: 0, inProgress: 0 };
    respMap[name].total++;
    if (t.status === 'resolved' || t.status === 'closed') respMap[name].resolved++;
    else if (t.status === 'in-progress') respMap[name].inProgress++;
  });
  const respRows = Object.entries(respMap).sort((a, b) => b[1].total - a[1].total);

  // ─── Tickets recientes ─────────────────────────────────────────────────────
  const recent = [...filteredTickets].sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt)).slice(0, 5);

  const rtItems = [
    { value: todayCount,  label: 'Tickets Hoy',              mono: false },
    { value: avgTime,     label: 'Tiempo Prom. Resolución',  mono: false },
    { value: rate + '%',  label: 'Tasa de Resolución',       mono: false },
    { value: clock,       label: 'Última Actualización',     mono: true  },
  ];

  // ─── 🆕 ¿Hay alertas? ─────────────────────────────────────────────────────
  const hasAlerts = overdueTickets.length > 0 || criticalUnassigned.length > 0 || slaAtRisk.length > 0;

  return (
    <div>
      <h1 className="text-2xl font-bold mb-6 tracking-tight">Dashboard</h1>

      {/* Filtro de rango de fechas */}
      <DateRangeFilter value={dateRange} onChange={setDateRange} />

      {/* 🆕 Sección Atención: solo aparece si hay alertas */}
      {hasAlerts && (
        <div className="grid grid-cols-2 gap-4 mb-6 max-[768px]:grid-cols-1">

          {/* 🆕 Tickets en riesgo de SLA */}
          {slaAtRisk.length > 0 && (
            <div className="bg-orange-50 rounded-xl p-5 shadow-sm border border-orange-200">
              <div className="flex items-center gap-2 mb-3">
                <Timer size={18} className="text-orange-600 flex-shrink-0" />
                <h3 className="font-semibold text-orange-900">
                  En riesgo de SLA ({slaAtRisk.length})
                </h3>
              </div>
              <p className="text-xs text-orange-700 mb-3">
                Tickets abiertos con SLA por vencer o vencido (ITIL).
              </p>
              <div className="flex flex-col gap-1">
                {slaAtRisk.map(({ ticket, sla }) => (
                  <div
                    key={ticket.id}
                    onClick={() => onTicketClick(ticket.id)}
                    className="flex items-center justify-between gap-3 px-3 py-2.5 rounded-lg hover:bg-white cursor-pointer transition-colors border border-transparent hover:border-slate-200"
                  >
                    <div className="flex items-center gap-3 min-w-0 flex-1">
                      <span className="text-[0.67rem] font-mono font-bold text-slate-500 flex-shrink-0">
                        {padId(ticket.id)}
                      </span>
                      <div className="min-w-0 flex-1">
                        <div className="text-sm font-semibold truncate">{ticket.subject}</div>
                        <div className="text-xs text-slate-500 truncate">
                          {ticket.asset || 'Sin asignar'}
                        </div>
                      </div>
                    </div>
                    <div className="flex items-center gap-2 flex-shrink-0">
                      <PriorityBadge priority={ticket.priority} />
                      <SlaBadge sla={sla} />
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Tickets vencidos */}
          {overdueTickets.length > 0 && (
            <div className="bg-amber-50 rounded-xl p-5 shadow-sm border border-amber-200">
              <div className="flex items-center gap-2 mb-3">
                <AlertTriangle size={18} className="text-amber-600 flex-shrink-0" />
                <h3 className="font-semibold text-amber-900">
                  Tickets Vencidos ({overdueTickets.length})
                </h3>
              </div>
              <p className="text-xs text-amber-700 mb-3">
                Sin actualizar más allá del tiempo esperado para su prioridad.
              </p>
              <div className="flex flex-col gap-1">
                {overdueTickets.map(({ ticket, daysSince }) => (
                  <AlertTicketItem
                    key={ticket.id}
                    ticket={ticket}
                    onClick={() => onTicketClick(ticket.id)}
                    daysOverdue={daysSince}
                  />
                ))}
              </div>
            </div>
          )}

          {/* Tickets críticos sin asignar */}
          {criticalUnassigned.length > 0 && (
            <div className="bg-red-50 rounded-xl p-5 shadow-sm border border-red-200">
              <div className="flex items-center gap-2 mb-3">
                <AlertCircle size={18} className="text-red-600 flex-shrink-0" />
                <h3 className="font-semibold text-red-900">
                  Sin Asignar ({criticalUnassigned.length})
                </h3>
              </div>
              <p className="text-xs text-red-700 mb-3">
                Tickets críticos o de alta prioridad pendientes de asignar.
              </p>
              <div className="flex flex-col gap-1">
                {criticalUnassigned.map(ticket => (
                  <AlertTicketItem
                    key={ticket.id}
                    ticket={ticket}
                    onClick={() => onTicketClick(ticket.id)}
                  />
                ))}
              </div>
            </div>
          )}
        </div>
      )}

      {/* Stats grid */}
      <div className="grid grid-cols-5 gap-3 mb-3 max-[900px]:grid-cols-3 max-[580px]:grid-cols-2">
        <StatCard value={total}      label="Total Tickets" accent="#3b82f6" Icon={ClipboardList} />
        <StatCard value={open}       label="Abiertos"      accent="#f59e0b" Icon={Clock} />
        <StatCard value={inProgress} label="En Progreso"   accent="#8b5cf6" Icon={RefreshCw} />
        <StatCard value={resolved}   label="Resueltos"     accent="#10b981" Icon={CheckCircle} />
        <StatCard value={reopened}   label="Reabiertos"    accent="#b45309" Icon={RotateCcw} />
      </div>

      {/* 🆕 KPIs de SLA (ITIL) */}
      <div className="grid grid-cols-2 gap-3 mb-6 max-[580px]:grid-cols-1">
        <StatCard
          value={slaCompliance.response   !== null ? `${slaCompliance.response}%`   : '—'}
          label="Cumplimiento SLA Respuesta"
          accent="#0ea5e9"
          Icon={Timer}
        />
        <StatCard
          value={slaCompliance.resolution !== null ? `${slaCompliance.resolution}%` : '—'}
          label="Cumplimiento SLA Resolución"
          accent="#16a34a"
          Icon={Target}
        />
      </div>

      {/* Real-time bar */}
      <div className="flex rounded-xl mb-6 overflow-hidden shadow-lg shadow-[#fb2c36]/25 max-[600px]:flex-wrap" style={{ backgroundColor: '#fb2c36' }}>
        {rtItems.map((item, i) => (
          <div
            key={i}
            className={`flex-1 flex flex-col items-center justify-center text-white py-4 px-3 min-w-[100px] ${i > 0 ? 'border-l border-white/20' : ''}`}
          >
            <span className={`font-bold leading-none ${item.mono ? 'text-lg font-mono tracking-wide' : 'text-[1.45rem] tracking-tight'}`}>
              {item.value}
            </span>
            <span className="text-[0.64rem] uppercase tracking-wider opacity-75 mt-1 font-medium text-center">
              {item.label}
            </span>
          </div>
        ))}
      </div>

      {/* Tendencia mensual */}
      <div className="bg-white rounded-xl p-5 shadow-sm border border-slate-200 mb-6">
        <SectionTitle>Tendencia: Tickets por Mes (últimos 6 meses)</SectionTitle>
        <ResponsiveContainer width="100%" height={240}>
          <BarChart data={monthlyData} margin={{ top: 10, right: 30, left: 0, bottom: 0 }}>
            <CartesianGrid strokeDasharray="3 3" stroke="#f1f5f9" />
            <XAxis dataKey="label" tick={{ fontSize: 11, fill: '#64748b' }} tickLine={false} axisLine={{ stroke: '#e2e8f0' }} />
            <YAxis tick={{ fontSize: 11, fill: '#64748b' }} tickLine={false} axisLine={false} allowDecimals={false} />
            <Tooltip
              cursor={{ fill: '#f8fafc' }}
              contentStyle={{ fontSize: 12, borderRadius: 8, border: '1px solid #e2e8f0', boxShadow: '0 2px 8px rgba(0,0,0,.08)' }}
            />
            <Bar dataKey="count" name="Tickets" fill="#3b82f6" radius={[6, 6, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>

      {/* Prioridad + Área */}
      <div className="grid grid-cols-2 gap-4 mb-6 max-[768px]:grid-cols-1">

        <div className="bg-white rounded-xl p-5 shadow-sm border border-slate-200">
          <SectionTitle>Distribución por Prioridad</SectionTitle>
          {priorityData.length === 0 ? (
            <p className="text-center text-slate-400 py-10 text-sm">Sin datos en este periodo.</p>
          ) : (
            <ResponsiveContainer width="100%" height={260}>
              <PieChart margin={{ top: 8, right: 8, bottom: 8, left: 8 }}>
                <Pie
                  data={priorityData}
                  dataKey="value"
                  nameKey="name"
                  cx="50%"
                  cy="50%"
                  innerRadius={55}
                  outerRadius={90}
                  paddingAngle={3}
                  labelLine={false}
                  label={({ cx, cy, midAngle, innerRadius, outerRadius, value, percent }) => {
                    if (percent < 0.05) return null;
                    const RADIAN = Math.PI / 180;
                    const r = innerRadius + (outerRadius - innerRadius) / 2;
                    const x = cx + r * Math.cos(-midAngle * RADIAN);
                    const y = cy + r * Math.sin(-midAngle * RADIAN);
                    return (
                      <text
                        x={x}
                        y={y}
                        fill="#fff"
                        textAnchor="middle"
                        dominantBaseline="central"
                        fontSize={11}
                        fontWeight={700}
                      >
                        {value}
                      </text>
                    );
                  }}
                >
                  {priorityData.map((entry, i) => (
                    <Cell key={i} fill={entry.color} />
                  ))}
                </Pie>
                <Tooltip
                  contentStyle={{ fontSize: 12, borderRadius: 8, border: '1px solid #e2e8f0', boxShadow: '0 2px 8px rgba(0,0,0,.08)' }}
                />
                <Legend
                  verticalAlign="bottom"
                  height={32}
                  iconType="circle"
                  wrapperStyle={{ fontSize: 11 }}
                  formatter={(name, entry) => `${name} (${entry.payload.value})`}
                />
              </PieChart>
            </ResponsiveContainer>
          )}
        </div>

        <div className="bg-white rounded-xl p-5 shadow-sm border border-slate-200">
          <SectionTitle>Distribución por Área</SectionTitle>
          {areaData.length === 0 ? (
            <p className="text-center text-slate-400 py-10 text-sm">Sin datos en este periodo.</p>
          ) : (
            <ResponsiveContainer width="100%" height={240}>
              <BarChart data={areaData} margin={{ top: 20, right: 30, left: 0, bottom: 5 }}>
                <CartesianGrid strokeDasharray="3 3" stroke="#f1f5f9" />
                <XAxis dataKey="name" tick={{ fontSize: 11, fill: '#64748b' }} tickLine={false} axisLine={{ stroke: '#e2e8f0' }} />
                <YAxis tick={{ fontSize: 11, fill: '#64748b' }} tickLine={false} axisLine={false} allowDecimals={false} />
                <Tooltip
                  cursor={{ fill: '#f8fafc' }}
                  contentStyle={{ fontSize: 12, borderRadius: 8, border: '1px solid #e2e8f0', boxShadow: '0 2px 8px rgba(0,0,0,.08)' }}
                />
                <Bar dataKey="value" name="Tickets" radius={[6, 6, 0, 0]}>
                  {areaData.map((entry, i) => (
                    <Cell key={i} fill={entry.color} />
                  ))}
                </Bar>
              </BarChart>
            </ResponsiveContainer>
          )}
        </div>
      </div>

      {/* Categoría + Responsables */}
      <div className="grid grid-cols-2 gap-4 mb-8 max-[768px]:grid-cols-1">

        <div className="bg-white rounded-xl p-5 shadow-sm border border-slate-200">
          <SectionTitle>Volumen por Categoría</SectionTitle>
          {catData.length === 0 ? (
            <p className="text-center text-slate-400 py-10 text-sm">Sin datos en este periodo.</p>
          ) : (
            <ResponsiveContainer width="100%" height={Math.max(200, catData.length * 36)}>
              <BarChart layout="vertical" data={catData} margin={{ top: 0, right: 28, left: 8, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" horizontal={false} stroke="#f1f5f9" />
                <XAxis type="number" tick={{ fontSize: 11 }} tickLine={false} axisLine={false} allowDecimals={false} />
                <YAxis
                  type="category"
                  dataKey="name"
                  width={130}
                  tick={{ fontSize: 10, fill: '#64748b' }}
                  tickLine={false}
                  axisLine={false}
                />
                <Tooltip
                  cursor={{ fill: '#f8fafc' }}
                  contentStyle={{ fontSize: 12, borderRadius: 8, border: '1px solid #e2e8f0', boxShadow: '0 2px 8px rgba(0,0,0,.08)' }}
                />
                <Bar dataKey="value" name="Tickets" fill="#3b82f6" radius={[0, 4, 4, 0]} />
              </BarChart>
            </ResponsiveContainer>
          )}
        </div>

        <div className="bg-white rounded-xl p-5 shadow-sm border border-slate-200 overflow-auto">
          <SectionTitle>Rendimiento de Responsables</SectionTitle>
          {respRows.length === 0 ? (
            <p className="text-center text-slate-400 py-10 text-sm">Sin datos en este periodo.</p>
          ) : (
            <table className="w-full text-sm">
              <thead>
                <tr>
                  {['Responsable', 'Total', 'Resueltos', 'En Prog.', 'Tasa'].map(h => (
                    <th key={h} className="text-left text-[0.67rem] uppercase tracking-wider text-slate-400 font-bold pb-2 border-b border-slate-100 px-1.5">
                      {h}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {respRows.map(([name, d]) => {
                  const r  = Math.round(d.resolved / d.total * 100);
                  const rc = r >= 70 ? 'text-emerald-600' : r >= 40 ? 'text-amber-500' : 'text-red-500';
                  return (
                    <tr key={name} className="hover:bg-slate-50 transition-colors">
                      <td className="py-2.5 px-1.5 border-b border-slate-50">
                        <div className="flex items-center gap-2">
                          <span
                            className="inline-flex items-center justify-center w-6 h-6 rounded-full text-[0.6rem] font-bold text-white flex-shrink-0"
                            style={{ background: avatarColor(name) }}
                          >
                            {initials(name)}
                          </span>
                          <span className="font-semibold text-xs">{name}</span>
                        </div>
                      </td>
                      <td className="py-2.5 px-1.5 border-b border-slate-50 font-medium">{d.total}</td>
                      <td className="py-2.5 px-1.5 border-b border-slate-50 font-medium">{d.resolved}</td>
                      <td className="py-2.5 px-1.5 border-b border-slate-50 font-medium">{d.inProgress}</td>
                      <td className={`py-2.5 px-1.5 border-b border-slate-50 font-bold ${rc}`}>{r}%</td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          )}
        </div>
      </div>

      {/* Recent tickets */}
      <SectionTitle>Tickets Recientes</SectionTitle>
      {recent.length === 0 ? (
        <p className="text-center text-slate-400 py-10 text-sm">No hay tickets en este periodo.</p>
      ) : (
        recent.map(t => <TicketCard key={t.id} ticket={t} onClick={() => onTicketClick(t.id)} />)
      )}
    </div>
  );
}