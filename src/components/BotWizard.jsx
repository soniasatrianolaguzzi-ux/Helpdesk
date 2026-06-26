import { useState, useEffect, useRef } from 'react';
import { X, Send, Bot, CheckCircle2, Ticket, MessageSquare } from 'lucide-react';
import { KB, findArea, findCategory } from '../data/botKnowledgeBase';
import { priorityToImpactUrgency } from '../utils/helpers';

const STORAGE_KEY = 'helpdesk-supabase-auth';

// Carga las categorías reales desde BD para mapear nombre → id al crear ticket.
async function fetchCategories() {
  const supabaseUrl     = import.meta.env.VITE_SUPABASE_URL;
  const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

  let token = supabaseAnonKey;
  const stored = localStorage.getItem(STORAGE_KEY);
  if (stored) {
    try { token = JSON.parse(stored).access_token || supabaseAnonKey; } catch {}
  }

  try {
    const response = await fetch(
      `${supabaseUrl}/rest/v1/categories?is_active=eq.true&select=id,name,area`,
      {
        headers: {
          apikey: supabaseAnonKey,
          Authorization: `Bearer ${token}`,
          Accept: 'application/json',
        },
      },
    );
    if (!response.ok) return [];
    return (await response.json()) || [];
  } catch {
    return [];
  }
}

function BubbleBot({ children }) {
  return (
    <div className="flex gap-2">
      <span className="inline-flex items-center justify-center w-8 h-8 rounded-full bg-blue-100 text-blue-600 flex-shrink-0">
        <Bot size={16} />
      </span>
      <div className="max-w-[80%] bg-slate-100 text-slate-800 px-3 py-2 rounded-2xl rounded-bl-sm text-sm whitespace-pre-wrap leading-relaxed">
        {children}
      </div>
    </div>
  );
}

function BubbleUser({ children }) {
  return (
    <div className="flex justify-end">
      <div className="max-w-[80%] bg-blue-600 text-white px-3 py-2 rounded-2xl rounded-br-sm text-sm whitespace-pre-wrap leading-relaxed">
        {children}
      </div>
    </div>
  );
}

function QuickReplies({ options, onPick }) {
  return (
    <div className="flex flex-wrap gap-2 pl-10">
      {options.map((opt, i) => (
        <button
          key={i}
          onClick={() => onPick(opt)}
          className="text-xs font-medium bg-white border border-blue-300 text-blue-700 hover:bg-blue-50 px-3 py-1.5 rounded-full transition-colors"
        >
          {opt.label}
        </button>
      ))}
    </div>
  );
}

export function BotWizard({ onClose, onCreateTicket, onTalkToHuman, user, showToast }) {
  // Cada turno es { role: 'bot' | 'user', content: string } para mostrar en burbujas
  // y luego armar el transcript del ticket.
  const [turns, setTurns] = useState([
    { role: 'bot', content: `Hola${user?.name ? ` ${user.name.split(' ')[0]}` : ''}. Soy el Asistente. Puedo ayudarte con dudas comunes; si no resuelvo, te abro un ticket.\n\n¿En qué área necesitas ayuda?` },
  ]);
  const [step, setStep]             = useState('area');       // area → category → faq → didItHelp → escalateNote → talkNote → done
  const [areaKey, setAreaKey]       = useState(null);
  const [categoryName, setCategory] = useState(null);
  const [faqQ, setFaqQ]             = useState(null);
  const [freeText, setFreeText]     = useState('');
  const [allCategories, setAllCategories] = useState([]);
  const [submitting, setSubmitting] = useState(false);

  const scrollRef = useRef(null);

  useEffect(() => { fetchCategories().then(setAllCategories); }, []);

  useEffect(() => {
    scrollRef.current?.scrollTo({ top: scrollRef.current.scrollHeight, behavior: 'smooth' });
  }, [turns, step]);

  const pushUser = (text) => setTurns(t => [...t, { role: 'user', content: text }]);
  const pushBot  = (text) => setTurns(t => [...t, { role: 'bot',  content: text }]);

  // ─────────── Flow handlers ───────────
  const pickArea = (opt) => {
    pushUser(opt.label);
    setAreaKey(opt.key);
    setStep('category');
    pushBot('¿Sobre qué tema específicamente?');
  };

  const pickCategory = (opt) => {
    pushUser(opt.name);
    setCategory(opt.name);
    setStep('faq');
    pushBot('¿Cuál de estas preguntas se parece más a tu situación? Si ninguna aplica, dime "ninguna".');
  };

  const pickFaq = (opt) => {
    pushUser(opt.q);
    setFaqQ(opt);
    pushBot(opt.a);
    setStep('didItHelp');
    setTimeout(() => pushBot('¿Esto resolvió tu problema?'), 350);
  };

  const pickNoneOfFaq = () => {
    pushUser('Ninguna');
    setFaqQ(null);
    pushBot('Entendido. Para esto necesitamos a un técnico.\n\nCuéntame brevemente qué está pasando para incluirlo en el ticket:');
    setStep('escalateNote');
  };

  const pickDidItHelp = (helped) => {
    pushUser(helped ? 'Sí, gracias' : 'No, sigue el problema');
    if (helped) {
      pushBot('¡Me da gusto haber ayudado! Si vuelves a necesitar algo, escríbeme. 👋');
      setStep('done');
      setTimeout(() => onClose?.(), 1800);
    } else {
      pushBot('Sin problema. Cuéntame brevemente algún detalle adicional para que el técnico tenga contexto:');
      setStep('escalateNote');
    }
  };

  const handleEscalate = async () => {
    if (submitting) return;
    const note = freeText.trim();
    if (!note) {
      pushBot('Escribe al menos una línea con el detalle, por favor.');
      return;
    }
    pushUser(note);

    const area = findArea(areaKey);
    const cat  = allCategories.find(c => c.name === categoryName && c.area === areaKey);
    if (!cat) {
      pushBot('No pude identificar la sub-área en el catálogo. Intenta de nuevo o usa "Hablar con un humano".');
      return;
    }

    const subject = faqQ
      ? `${categoryName}: ${faqQ.q}`
      : `${categoryName}: solicitud desde asistente`;

    const description = buildDescription({ area: area?.label, categoryName, faqQ, note, turns });

    const { impact, urgency } = priorityToImpactUrgency('medium');

    setSubmitting(true);
    try {
      const result = await onCreateTicket({
        name:        user?.name  || '',
        email:       user?.email || '',
        phone:       '',
        priority:    'medium',
        impact,
        urgency,
        reportType:  areaKey,
        category_id: cat.id,
        subject,
        description,
        assigned_to: null,
        files:       [],
      });

      pushBot(
        result?.autoAssigned && result?.assignedToName
          ? `Listo. Creé tu ticket y se asignó a ${result.assignedToName}. Lo verás en "Mis Tickets".`
          : 'Listo, tu ticket fue creado. Lo verás en "Mis Tickets" y un técnico te contactará.',
      );
      showToast?.('Ticket creado desde el asistente.');
      setStep('done');
      setTimeout(() => onClose?.(), 2200);
    } catch (err) {
      console.error('Error creando ticket desde bot:', err);
      pushBot('Hubo un problema creando el ticket. Intenta de nuevo o usa "Hablar con un humano".');
    } finally {
      setSubmitting(false);
    }
  };

  const handleTalkToHuman = async () => {
    if (submitting) return;
    const note = freeText.trim();
    if (!note) {
      pushBot('Escríbeme tu consulta y la envío al equipo.');
      return;
    }
    pushUser(note);
    setSubmitting(true);
    try {
      const ok = await onTalkToHuman(note);
      if (ok) {
        showToast?.('Conversación iniciada con el equipo.');
        onClose?.();
      } else {
        pushBot('No pude enviar tu mensaje al equipo. Intenta de nuevo.');
      }
    } finally {
      setSubmitting(false);
    }
  };

  // ─────────── Render del step actual ───────────
  const renderStepUI = () => {
    if (step === 'area') {
      return (
        <QuickReplies
          options={KB.areas.map(a => ({ label: a.label, key: a.key, hint: a.hint }))}
          onPick={pickArea}
        />
      );
    }

    if (step === 'category') {
      const area = findArea(areaKey);
      return (
        <QuickReplies
          options={(area?.categories || []).map(c => ({ label: c.name, name: c.name }))}
          onPick={pickCategory}
        />
      );
    }

    if (step === 'faq') {
      const cat = findCategory(areaKey, categoryName);
      const opts = (cat?.faqs || []).map(f => ({ label: f.q, q: f.q, a: f.a }));
      return (
        <div className="flex flex-wrap gap-2 pl-10">
          {opts.map((opt, i) => (
            <button
              key={i}
              onClick={() => pickFaq(opt)}
              className="text-xs font-medium bg-white border border-blue-300 text-blue-700 hover:bg-blue-50 px-3 py-1.5 rounded-full transition-colors text-left"
            >
              {opt.label}
            </button>
          ))}
          <button
            onClick={pickNoneOfFaq}
            className="text-xs font-medium bg-white border border-slate-300 text-slate-600 hover:bg-slate-50 px-3 py-1.5 rounded-full transition-colors"
          >
            Ninguna de las anteriores
          </button>
        </div>
      );
    }

    if (step === 'didItHelp') {
      return (
        <div className="flex flex-wrap gap-2 pl-10">
          <button
            onClick={() => pickDidItHelp(true)}
            className="flex items-center gap-1.5 text-xs font-medium bg-emerald-50 border border-emerald-300 text-emerald-700 hover:bg-emerald-100 px-3 py-1.5 rounded-full transition-colors"
          >
            <CheckCircle2 size={12} /> Sí, gracias
          </button>
          <button
            onClick={() => pickDidItHelp(false)}
            className="flex items-center gap-1.5 text-xs font-medium bg-white border border-blue-300 text-blue-700 hover:bg-blue-50 px-3 py-1.5 rounded-full transition-colors"
          >
            No, sigue el problema
          </button>
        </div>
      );
    }

    if (step === 'escalateNote') {
      return (
        <div className="pl-10 space-y-2">
          <textarea
            autoFocus
            value={freeText}
            onChange={e => setFreeText(e.target.value)}
            placeholder="Ej: el error aparece al guardar la factura, folio 12345…"
            rows={3}
            className="w-full border border-slate-200 rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-blue-500 resize-y"
          />
          <div className="flex flex-wrap gap-2">
            <button
              onClick={handleEscalate}
              disabled={submitting || !freeText.trim()}
              className="flex items-center gap-1.5 text-xs font-semibold bg-blue-600 hover:bg-blue-700 disabled:bg-blue-300 text-white px-3 py-1.5 rounded-full transition-colors"
            >
              <Ticket size={12} /> {submitting ? 'Creando…' : 'Crear ticket'}
            </button>
            <button
              onClick={handleTalkToHuman}
              disabled={submitting || !freeText.trim()}
              className="flex items-center gap-1.5 text-xs font-medium bg-white border border-slate-300 text-slate-700 hover:bg-slate-50 disabled:opacity-50 px-3 py-1.5 rounded-full transition-colors"
            >
              <MessageSquare size={12} /> Hablar con un humano
            </button>
          </div>
        </div>
      );
    }

    return null; // 'done'
  };

  return (
    <div
      className="fixed inset-0 bg-slate-900/50 backdrop-blur-sm flex items-center justify-center z-50 p-4"
      onClick={e => e.target === e.currentTarget && onClose?.()}
    >
      <div className="bg-white rounded-2xl w-full max-w-lg shadow-2xl flex flex-col max-h-[85vh]">
        <div className="flex items-center justify-between px-5 pt-4 pb-3 border-b border-slate-200">
          <div className="flex items-center gap-2">
            <span className="inline-flex items-center justify-center w-8 h-8 rounded-full bg-blue-100 text-blue-600">
              <Bot size={16} />
            </span>
            <div>
              <h2 className="text-base font-bold leading-tight">Asistente</h2>
              <p className="text-[0.7rem] text-slate-500">Te ayudo o te abro un ticket.</p>
            </div>
          </div>
          <button
            onClick={onClose}
            className="bg-slate-100 hover:bg-slate-200 text-slate-500 rounded-lg p-1.5 transition-colors"
          >
            <X size={16} />
          </button>
        </div>

        <div ref={scrollRef} className="flex-1 overflow-y-auto px-4 py-4 space-y-3 bg-slate-50/30">
          {turns.map((t, i) =>
            t.role === 'bot' ? <BubbleBot key={i}>{t.content}</BubbleBot> : <BubbleUser key={i}>{t.content}</BubbleUser>,
          )}
          {renderStepUI()}
        </div>

        <div className="px-5 py-2 border-t border-slate-200 text-[0.65rem] text-slate-400 text-center">
          El asistente usa respuestas frecuentes. Si necesitas algo más complejo, abrirá un ticket por ti.
        </div>
      </div>
    </div>
  );
}

function buildDescription({ area, categoryName, faqQ, note, turns }) {
  const lines = [
    '[Ticket generado desde el Asistente Bot]',
    '',
    `Área: ${area || '-'}`,
    `Sub-área: ${categoryName || '-'}`,
  ];
  if (faqQ) {
    lines.push(`Pregunta consultada: ${faqQ.q}`);
    lines.push('Respuesta sugerida por el bot:');
    lines.push(faqQ.a);
    lines.push('');
    lines.push('El usuario indicó que no resolvió el problema.');
  } else {
    lines.push('El usuario no encontró su caso en las preguntas frecuentes.');
  }
  lines.push('');
  lines.push('Detalle del usuario:');
  lines.push(note);
  lines.push('');
  lines.push('--- Transcript completo ---');
  for (const t of turns) {
    lines.push(`${t.role === 'bot' ? 'Bot' : 'Usuario'}: ${t.content}`);
  }
  return lines.join('\n');
}
