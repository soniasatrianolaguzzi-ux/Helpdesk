import { MessageSquare } from 'lucide-react';
import { StatusBadge, PriorityBadge, SlaBadge } from './Badge';
import { padId, formatDate, getSlaStatus } from '../utils/helpers';

const BORDER = {
  critical: 'border-l-red-500',
  high:     'border-l-orange-400',
  medium:   'border-l-amber-400',
  low:      'border-l-green-500',
};

export function TicketCard({ ticket, onClick }) {
  const commentCount = (ticket.comments || []).length;
  const sla = getSlaStatus(ticket);

  return (
    <div
      onClick={onClick}
      className={`bg-white rounded-xl px-5 py-4 mb-2.5 shadow-sm border border-slate-200 border-l-4 ${BORDER[ticket.priority]} flex items-center gap-4 cursor-pointer hover:shadow-md hover:-translate-y-px transition-all`}
    >
      <span className="text-xs text-slate-400 font-mono font-semibold min-w-[58px]">
        {padId(ticket.id)}
      </span>
      <div className="flex-1 min-w-0">
        <div className="font-semibold text-[0.95rem] truncate">{ticket.subject}</div>
        <div className="flex flex-wrap gap-1.5 items-center text-xs text-slate-500 mt-1">
          <span>{ticket.name}</span>
          <span>&bull;</span>
          <span>{ticket.category}</span>
          <span>&bull;</span>
          <span>{formatDate(ticket.createdAt)}</span>
          {commentCount > 0 && (
            <>
              <span>&bull;</span>
              <span className="inline-flex items-center gap-1">
                <MessageSquare size={12} />{commentCount}
              </span>
            </>
          )}
        </div>
      </div>
      <div className="flex gap-1.5 flex-wrap items-center justify-end">
        <StatusBadge status={ticket.status} />
        <PriorityBadge priority={ticket.priority} />
        {sla && <SlaBadge sla={sla} />}
      </div>
    </div>
  );
}
