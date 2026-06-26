import { useRef, useState } from 'react';
import { Eye, EyeOff } from 'lucide-react';

const fieldCls = (err) =>
  `border rounded-xl px-3.5 py-2.5 text-sm w-full focus:outline-none focus:ring-2 bg-white transition-colors ${
    err
      ? 'border-red-400 focus:border-red-500 focus:ring-red-500/10'
      : 'border-slate-200 focus:border-[#fb2c36] focus:ring-[#fb2c36]/15'
  }`;

function PasswordField({ value, error, show, onToggle, onChange, inputRef }) {
  return (
    <div className="flex flex-col gap-1.5">
      <label htmlFor="login-password" className="text-sm font-medium text-slate-700">
        Contraseña
      </label>
      <div className="relative">
        <input
          id="login-password"
          ref={inputRef}
          type={show ? 'text' : 'password'}
          className={`${fieldCls(error)} pr-11`}
          placeholder="Escribe tu contraseña"
          value={value}
          onChange={onChange}
          autoComplete="current-password"
          aria-invalid={error ? 'true' : 'false'}
          aria-describedby={error ? 'login-password-error' : undefined}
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
        <span id="login-password-error" className="text-xs font-medium text-red-500">
          {error}
        </span>
      )}
    </div>
  );
}

export function Login({ onLogin, onGoRegister }) {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [errors, setErrors] = useState({});
  const [formError, setFormError] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const emailRef = useRef(null);
  const passwordRef = useRef(null);

  const validate = () => {
    const nextErrors = {
      email: email.trim() ? '' : 'Ingresa tu correo.',
      password: password ? '' : 'Ingresa tu contraseña.',
    };

    setErrors(nextErrors);
    return nextErrors;
  };

  const focusFirstError = (nextErrors) => {
    if (nextErrors.email) {
      emailRef.current?.focus();
      return;
    }

    if (nextErrors.password) {
      passwordRef.current?.focus();
    }
  };

  const handleSubmit = async (event) => {
    event.preventDefault();
    setFormError('');

    const nextErrors = validate();
    if (nextErrors.email || nextErrors.password) {
      focusFirstError(nextErrors);
      return;
    }

    setIsSubmitting(true);
    const result = await Promise.resolve(onLogin(email, password));
    setIsSubmitting(false);

    if (!result?.ok) {
      setErrors((current) => ({ ...current, ...(result?.fieldErrors || {}) }));
      setFormError(result?.formError || 'No pudimos iniciar sesión.');
      if (result?.fieldErrors?.email || result?.fieldErrors?.password) {
        focusFirstError(result.fieldErrors);
      } else {
        passwordRef.current?.focus();
      }
    }
  };

  return (
    <div className="min-h-screen grid grid-cols-1 lg:grid-cols-2 bg-white">
      {/* Lado izquierdo: formulario */}
      <div className="flex items-center justify-center p-6 sm:p-10">
        <div className="w-full max-w-md">
          <div className="mb-8 text-center">
            <h1 className="text-4xl font-bold tracking-tight">
              <span className="text-slate-900">Helpdesk</span>
              <span className="text-[#fb2c36]"> TCM</span>
            </h1>
            <p className="mt-3 text-sm text-slate-500">Inicia sesión</p>
          </div>

          <form onSubmit={handleSubmit} noValidate className="space-y-4">
            <div className="flex flex-col gap-1.5">
              <label htmlFor="login-email" className="text-sm font-medium text-slate-700">
                Correo
              </label>
              <input
                id="login-email"
                ref={emailRef}
                type="email"
                className={fieldCls(errors.email)}
                placeholder="correo@empresa.com"
                value={email}
                onChange={(event) => {
                  setEmail(event.target.value);
                  setErrors((current) => ({ ...current, email: '' }));
                  setFormError('');
                }}
                autoComplete="email"
                aria-invalid={errors.email ? 'true' : 'false'}
                aria-describedby={errors.email ? 'login-email-error' : undefined}
              />
              {errors.email && (
                <span id="login-email-error" className="text-xs font-medium text-red-500">
                  {errors.email}
                </span>
              )}
            </div>

            <PasswordField
              value={password}
              error={errors.password}
              show={showPassword}
              onToggle={() => setShowPassword((current) => !current)}
              onChange={(event) => {
                setPassword(event.target.value);
                setErrors((current) => ({ ...current, password: '' }));
                setFormError('');
              }}
              inputRef={passwordRef}
            />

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
              {isSubmitting ? 'Ingresando...' : 'Entrar'}
            </button>
          </form>

          <p className="mt-8 text-xs text-slate-500 leading-relaxed">
            <span className="font-semibold text-slate-700">Recuerda:</span> La seguridad de la información es prioridad. Por favor, no compartas tu acceso y asegúrate de cerrar sesión al finalizar.
          </p>

          <div className="mt-6 text-center">
            <button
              type="button"
              onClick={onGoRegister}
              className="text-sm font-medium text-slate-500 hover:text-[#fb2c36] transition-colors"
            >
              ¿No tienes cuenta? Crear cuenta
            </button>
          </div>
        </div>
      </div>

      {/* Lado derecho: imagen */}
      <div
        className="hidden lg:block bg-cover bg-center"
        style={{ backgroundImage: 'url(/login_image.jpg)' }}
        aria-hidden="true"
      />
    </div>
  );
}
