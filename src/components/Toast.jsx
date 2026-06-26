import { useEffect } from 'react';

export function Toast({ message, type, onHide }) {
  useEffect(() => {
    if (!message) return;
    const t = setTimeout(onHide, 3000);
    return () => clearTimeout(t);
  }, [message, onHide]);

  if (!message) return null;

  return (
    <div className={`fixed bottom-6 right-6 z-50 bg-slate-900 text-white px-5 py-3 rounded-xl text-sm font-medium shadow-xl border-l-4 animate-toast-in ${
      type === 'error' ? 'border-l-red-500' : 'border-l-emerald-500'
    }`}>
      {message}
    </div>
  );
}
