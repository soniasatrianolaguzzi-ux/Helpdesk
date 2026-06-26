import { useState } from 'react';
import { Search, Plus, Ticket } from 'lucide-react';
import { TicketCard } from '../components/TicketCard';
import { CATEGORIES } from '../utils/helpers';

const selectCls = 'flex-[1_1_150px] border border-slate-200 rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-blue-500 bg-white';

export function MyTickets({ tickets, user, onTicketClick, onNavigate }) {
  const [search,   setSearch]   = useState('');
  const [status,   setStatus]   = useState('');
  const [priority, setPriority] = useState('');
  const [category, setCategory] = useState('');

  const mine = tickets.filter(t =>
    t.email?.toLowerCase() === user.email?.toLowerCase()
  );

  const filtered = [...mine]
    .sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt))
    .filter(t => !search   || t.subject.toLowerCase().includes(search.toLowerCase()))
    .filter(t => !status   || t.status   === status)
    .filter(t => !priority || t.priority === priority)
    .filter(t => !category || t.category === category);

  return (
    <div>
      <div className="flex items-center justify-between mb-5 flex-wrap gap-3">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">Mis Tickets</h1>
          <p className="text-sm text-slate-500 mt-0.5">
            {mine.length} ticket{mine.length !== 1 ? 's' : ''} registrado{mine.length !== 1 ? 's' : ''} con tu cuenta
          </p>
        </div>
        <button
          onClick={() => onNavigate('new-ticket')}
          className="flex items-center gap-1.5 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm font-semibold shadow-sm transition-colors"
        >
          <Plus size={14} /> Nueva Solicitud
        </button>
      </div>

      {/* Filters */}
      <div className="flex flex-wrap gap-2 mb-6 bg-white p-3 rounded-xl border border-slate-200 shadow-sm">
        <div className="relative flex-[2_1_220px] min-w-0">
          <Search size={15} className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none" />
          <input
            className="w-full border border-slate-200 rounded-lg pl-9 pr-3 py-2 text-sm focus:outline-none focus:border-blue-500 focus:ring-2 focus:ring-blue-500/10"
            placeholder="Buscar por asunto..."
            value={search}
            onChange={e => setSearch(e.target.value)}
          />
        </div>
        <select className={selectCls} value={status}   onChange={e => setStatus(e.target.value)}>
          <option value="">Todos los estados</option>
          <option value="open">Abierto</option>
          <option value="in-progress">En Progreso</option>
          <option value="resolved">Resuelto</option>
          <option value="closed">Cerrado</option>
          <option value="reopened">Reabierto</option>
        </select>
        <select className={selectCls} value={priority} onChange={e => setPriority(e.target.value)}>
          <option value="">Todas las prioridades</option>
          <option value="critical">Crítica</option>
          <option value="high">Alta</option>
          <option value="medium">Media</option>
          <option value="low">Baja</option>
        </select>
        <select className={selectCls} value={category} onChange={e => setCategory(e.target.value)}>
          <option value="">Todas las categorías</option>
          {CATEGORIES.map(c => <option key={c} value={c}>{c}</option>)}
        </select>
      </div>

      {filtered.length === 0 ? (
        <div className="flex flex-col items-center py-16 text-slate-400 gap-3">
          <Ticket size={44} className="opacity-20" />
          {mine.length === 0 ? (
            <>
              <p className="text-sm">Aún no has creado ningún ticket.</p>
              <button
                onClick={() => onNavigate('new-ticket')}
                className="text-blue-600 hover:text-blue-700 text-sm font-semibold transition-colors"
              >
                Crear mi primer ticket →
              </button>
            </>
          ) : (
            <p className="text-sm">No se encontraron tickets con los filtros seleccionados.</p>
          )}
        </div>
      ) : (
        filtered.map(t => <TicketCard key={t.id} ticket={t} onClick={() => onTicketClick(t.id)} />)
      )}
    </div>
  );
}
