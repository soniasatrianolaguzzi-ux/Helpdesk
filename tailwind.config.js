/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,jsx}'],
  theme: {
    extend: {
      keyframes: {
        'modal-in': {
          from: { opacity: '0', transform: 'scale(.96) translateY(-8px)' },
          to:   { opacity: '1', transform: 'scale(1) translateY(0)' },
        },
        'toast-in': {
          from: { opacity: '0', transform: 'translateY(10px) scale(.96)' },
          to:   { opacity: '1', transform: 'translateY(0) scale(1)' },
        },
      },
      animation: {
        'modal-in': 'modal-in .18s cubic-bezier(.34,1.56,.64,1)',
        'toast-in': 'toast-in .22s cubic-bezier(.34,1.56,.64,1)',
      },
    },
  },
  plugins: [],
}
