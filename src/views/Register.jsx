import { useMemo, useRef, useState } from 'react';
import { ArrowRight, CheckCircle2, Eye, EyeOff, ShieldCheck, UserPlus, Users } from 'lucide-react';

const MIN_PASSWORD_LENGTH = 6;
const EMPTY = { name: '', email: '', password: '', confirm: '' };

const fieldCls = (err) =>
  `border rounded-xl px-3.5 py-2.5 text-sm w-full focus:outline-none focus:ring-2 bg-white transition-colors ${
    err
      ? 'border-red-400 focus:border-red-500 focus:ring-red-500/10'
      : 'border-slate-200 focus:border-[#fb2c36] focus:ring-[#fb2c36]/10'
  }`;

const baseChecklist = (password, confirm) => [
  {
    id: 'length',
    label: `Mínimo ${MIN_PASSWORD_LENGTH} caracteres`,
    met: password.length >= MIN_PASSWORD_LENGTH,
  },
  {
    id: 'letter',
    label: 'Incluye al menos una letra',
    met: /[A-Za-zÁÉÍÓÚáéíóúÑñ]/.test(password),
  },
  {
    id: 'number',
    label: 'Incluye al menos un número',
    met: /\d/.test(password),
  },
  {
    id: 'match',
    label: 'Las contraseñas coinciden',
    met: !!confirm && password === confirm,
  },
];

function validateField(name, value, form) {
  switch (name) {
    case 'name':
      return value.trim() ? '' : 'El nombre es obligatorio.';
    case 'email':
      if (!value.trim()) return 'El correo es obligatorio.';
      return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value) ? '' : 'Ingresa un correo válido.';
    case 'password':
      if (!value) return 'La contraseña es obligatoria.';
      if (value.length < MIN_PASSWORD_LENGTH) return `Usa al menos ${MIN_PASSWORD_LENGTH} caracteres.`;
      if (!/[A-Za-zÁÉÍÓÚáéíóúÑñ]/.test(value)) return 'Agrega al menos una letra.';
      if (!/\d/.test(value)) return 'Agrega al menos un número.';
      return '';
    case 'confirm':
      if (!value) return 'Confirma tu contraseña.';
      return value === form.password ? '' : 'Las contraseñas no coinciden.';
    default:
      return '';
  }
}

function validateForm(form) {
  return {
    name: validateField('name', form.name, form),
    email: validateField('email', form.email, form),
    password: validateField('password', form.password, form),
    confirm: validateField('confirm', form.confirm, form),
  };
}

function PasswordField({
  id,
  label,
  value,
  error,
  placeholder,
  autoComplete,
  show,
  onToggle,
  onChange,
  onBlur,
  inputRef,
}) {
  return (
    <div className="flex flex-col gap-1.5">
      <label htmlFor={id} className="text-sm font-medium text-slate-700">
        {label}
      </label>
      <div className="relative">
        <input
          id={id}
          ref={inputRef}
          type={show ? 'text' : 'password'}
          className={`${fieldCls(error)} pr-11`}
          placeholder={placeholder}
          value={value}
          onChange={onChange}
          onBlur={onBlur}
          autoComplete={autoComplete}
          aria-invalid={error ? 'true' : 'false'}
          aria-describedby={error ? `${id}-error` : undefined}
        />
        <button
          type="button"
          onClick={onToggle}
          className="absolute inset-y-0 right-0 flex items-center px-3 text-slate-500 transition-colors hover:text-slate-700"
          aria-label={show ? 'Ocultar contraseña' : 'Mostrar contraseña'}
        >
          {show ? <EyeOff size={18} /> : <Eye size={18} />}
        </button>
      </div>
      {error && (
        <span id={`${id}-error`} className="text-xs font-medium text-red-500">
          {error}
        </span>
      )}
    </div>
  );
}

export function Register({ onRegister, onGoLogin }) {
  const [form, setForm] = useState(EMPTY);
  const [errors, setErrors] = useState({});
  const [touched, setTouched] = useState({});
  const [formError, setFormError] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [showConfirm, setShowConfirm] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [successMessage, setSuccessMessage] = useState('');
  const fieldRefs = useRef({});

  const checklist = useMemo(() => baseChecklist(form.password, form.confirm), [form.password, form.confirm]);

  const setFieldValue = (key, value) => {
    setForm((current) => {
      const next = { ...current, [key]: value };

      setErrors((currentErrors) => {
        const nextErrors = { ...currentErrors };

        if (touched[key]) {
          nextErrors[key] = validateField(key, value, next);
        }

        if (key === 'password' && (touched.confirm || next.confirm)) {
          nextErrors.confirm = validateField('confirm', next.confirm, next);
        }

        return nextErrors;
      });

      return next;
    });

    if (key === 'email' || key === 'name') {
      setFormError('');
    }
  };

  const handleBlur = (key) => {
    setTouched((current) => ({ ...current, [key]: true }));
    setErrors((current) => ({ ...current, [key]: validateField(key, form[key], form) }));

    if (key === 'password' && form.confirm) {
      setTouched((current) => ({ ...current, confirm: true }));
      setErrors((current) => ({
        ...current,
        password: validateField('password', form.password, form),
        confirm: validateField('confirm', form.confirm, form),
      }));
    }
  };

  const focusFirstError = (nextErrors) => {
    const firstField = Object.entries(nextErrors).find(([, value]) => value)?.[0];
    fieldRefs.current[firstField]?.focus();
  };

  const handleSubmit = async (event) => {
    event.preventDefault();
    setFormError('');

    const nextErrors = validateForm(form);
    setErrors(nextErrors);
    setTouched({ name: true, email: true, password: true, confirm: true });

    if (Object.values(nextErrors).some(Boolean)) {
      focusFirstError(nextErrors);
      return;
    }

    setIsSubmitting(true);
    const result = await Promise.resolve(onRegister(form.name, form.email, form.password));

    if (!result?.ok) {
      setIsSubmitting(false);
      setFormError(result?.formError || 'No pudimos crear tu cuenta. Intenta nuevamente.');
      setErrors((current) => ({ ...current, ...(result?.fieldErrors || {}) }));
      focusFirstError(result?.fieldErrors || {});
      return;
    }

    setIsSubmitting(false);
    setSuccessMessage(result.nextStepMessage || 'Cuenta creada correctamente.');
  };

  return (
    <div className="min-h-screen flex items-center justify-center p-4" style={{ backgroundColor: '#fb2c36' }}>
      <div className="w-full max-w-md rounded-[28px] bg-white/95 p-8 shadow-2xl shadow-black/20 backdrop-blur">
        <div className="mb-6 flex flex-col items-center text-center">
          <div className="mb-3 rounded-2xl p-3 text-white shadow-lg shadow-[#fb2c36]/30" style={{ backgroundColor: '#fb2c36' }}>
            <Users size={28} />
          </div>
          <h1 className="text-2xl font-bold tracking-tight text-slate-900">Crea tu cuenta</h1>
          <p className="mt-2 text-sm text-slate-600">
            Regístrate para enviar tickets y dar seguimiento a tus solicitudes.
          </p>
        </div>

        {successMessage ? (
          <div className="rounded-3xl border border-emerald-200 bg-emerald-50 p-6 text-center">
            <div className="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-emerald-100 text-emerald-600">
              <CheckCircle2 size={28} />
            </div>
            <h2 className="text-lg font-semibold text-slate-900">Cuenta creada</h2>
            <p className="mt-2 text-sm leading-6 text-slate-600">{successMessage}</p>
            <div className="mt-4 rounded-2xl bg-white px-4 py-3 text-left text-sm text-slate-600 shadow-sm">
              <p className="font-medium text-slate-800">Qué sigue</p>
              <p className="mt-1">
                Entrarás como usuario estándar. Más adelante puedes conectar un backend real para validación,
                recuperación y confirmación por correo.
              </p>
            </div>
          </div>
        ) : (
          <>
            <div className="mb-5 rounded-2xl border border-[#fb2c36]/20 bg-[#fb2c36]/10 px-4 py-3 text-sm text-slate-700">
              <div className="flex items-start gap-3">
                <ShieldCheck size={18} className="mt-0.5 shrink-0" style={{ color: '#fb2c36' }} />
                <div>
                  <p className="font-medium text-slate-900">Registro rápido y seguro para demo</p>
                  <p className="mt-1 text-slate-600">
                    Tu cuenta se crea como <span className="font-medium">usuario</span> y entrarás automáticamente
                    al panel al finalizar.
                  </p>
                </div>
              </div>
            </div>

            <form onSubmit={handleSubmit} noValidate className="space-y-4">
              <div className="flex flex-col gap-1.5">
                <label htmlFor="register-name" className="text-sm font-medium text-slate-700">
                  Nombre completo
                </label>
                <input
                  id="register-name"
                  ref={(node) => {
                    fieldRefs.current.name = node;
                  }}
                  className={fieldCls(errors.name)}
                  placeholder="Juan García"
                  value={form.name}
                  onChange={(event) => setFieldValue('name', event.target.value)}
                  onBlur={() => handleBlur('name')}
                  autoComplete="name"
                  aria-invalid={errors.name ? 'true' : 'false'}
                  aria-describedby={errors.name ? 'register-name-error' : undefined}
                />
                {errors.name && (
                  <span id="register-name-error" className="text-xs font-medium text-red-500">
                    {errors.name}
                  </span>
                )}
              </div>

              <div className="flex flex-col gap-1.5">
                <label htmlFor="register-email" className="text-sm font-medium text-slate-700">
                  Correo electrónico
                </label>
                <input
                  id="register-email"
                  ref={(node) => {
                    fieldRefs.current.email = node;
                  }}
                  type="email"
                  className={fieldCls(errors.email)}
                  placeholder="correo@empresa.com"
                  value={form.email}
                  onChange={(event) => setFieldValue('email', event.target.value)}
                  onBlur={() => handleBlur('email')}
                  autoComplete="email"
                  aria-invalid={errors.email ? 'true' : 'false'}
                  aria-describedby={errors.email ? 'register-email-error' : 'register-email-help'}
                />
                <span id="register-email-help" className="text-xs text-slate-500">
                  Usaremos este correo para identificar tu acceso dentro del demo.
                </span>
                {errors.email && (
                  <span id="register-email-error" className="text-xs font-medium text-red-500">
                    {errors.email}
                  </span>
                )}
              </div>

              <div className="space-y-3 rounded-2xl border border-slate-200 bg-slate-50 p-4">
                <PasswordField
                  id="register-password"
                  label="Contraseña"
                  value={form.password}
                  error={errors.password}
                  placeholder="Mínimo 6 caracteres"
                  autoComplete="new-password"
                  show={showPassword}
                  onToggle={() => setShowPassword((current) => !current)}
                  onChange={(event) => setFieldValue('password', event.target.value)}
                  onBlur={() => handleBlur('password')}
                  inputRef={(node) => {
                    fieldRefs.current.password = node;
                  }}
                />
                <div className="grid gap-2 text-xs text-slate-600">
                  {checklist.map((item) => (
                    <div key={item.id} className={`flex items-center gap-2 ${item.met ? 'text-emerald-700' : 'text-slate-500'}`}>
                      <CheckCircle2 size={14} className={item.met ? 'text-emerald-600' : 'text-slate-300'} />
                      <span>{item.label}</span>
                    </div>
                  ))}
                </div>
                <PasswordField
                  id="register-confirm"
                  label="Confirmar contraseña"
                  value={form.confirm}
                  error={errors.confirm}
                  placeholder="Repite tu contraseña"
                  autoComplete="new-password"
                  show={showConfirm}
                  onToggle={() => setShowConfirm((current) => !current)}
                  onChange={(event) => setFieldValue('confirm', event.target.value)}
                  onBlur={() => handleBlur('confirm')}
                  inputRef={(node) => {
                    fieldRefs.current.confirm = node;
                  }}
                />
              </div>

              {formError && (
                <div className="rounded-2xl border border-red-200 bg-red-50 px-3.5 py-3 text-sm text-red-600">
                  {formError}
                </div>
              )}

              <button
                type="submit"
                disabled={isSubmitting}
                className="flex w-full items-center justify-center gap-2 rounded-xl bg-[#fb2c36] px-4 py-3 font-semibold text-white shadow-sm shadow-[#fb2c36]/30 transition-colors hover:bg-[#e02530] active:bg-[#c41f29] disabled:cursor-not-allowed disabled:bg-[#fb2c36]/50"
              >
                {isSubmitting ? 'Creando cuenta...' : <><UserPlus size={17} /> Crear cuenta</>}
              </button>
            </form>
          </>
        )}

        <div className="mt-6 rounded-2xl border border-slate-200 bg-slate-50 p-4 text-center">
          <p className="text-sm text-slate-600">¿Ya tienes cuenta?</p>
          <button
            type="button"
            onClick={onGoLogin}
            className="mt-3 inline-flex items-center gap-2 rounded-xl border border-[#fb2c36]/30 bg-white px-4 py-2.5 font-semibold text-[#fb2c36] transition-colors hover:border-[#fb2c36]/50 hover:bg-[#fb2c36]/10"
          >
            Ir a iniciar sesión <ArrowRight size={16} />
          </button>
        </div>
      </div>
    </div>
  );
}
