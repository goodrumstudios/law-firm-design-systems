/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        slate: {
          DEFAULT: '#2B3A52',
          light: '#3D5068',
          dark: '#1C2738',
        },
        electric: {
          DEFAULT: '#2563EB',
          light: '#3B82F6',
          dark: '#1D4ED8',
        },
        cool: '#F8FAFC',
        muted: '#64748B',
        border: '#E2E8F0',
      },
      fontFamily: {
        display: ['Fraunces', 'Georgia', 'serif'],
        body: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.5rem, 5vw, 4.5rem)', { lineHeight: '1.15', letterSpacing: '-0.025em' }],
        h1: ['clamp(2rem, 4vw, 3.5rem)', { lineHeight: '1.2', letterSpacing: '-0.02em' }],
        h2: ['clamp(1.5rem, 2.75vw, 2.25rem)', { lineHeight: '1.25' }],
        h3: ['1.25rem', { lineHeight: '1.35' }],
        body: ['1rem', { lineHeight: '1.75' }],
        small: ['0.875rem', { lineHeight: '1.6' }],
      },
      borderRadius: {
        DEFAULT: '0.5rem',
        sm: '0.375rem',
        md: '0.5rem',
        lg: '0.75rem',
        xl: '1rem',
        '2xl': '1.5rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(43, 58, 82, 0.08)',
        'card-hover': '0 8px 24px 0 rgba(43, 58, 82, 0.12)',
        nav: '0 1px 4px 0 rgba(43, 58, 82, 0.08)',
      },
    },
  },
  plugins: [],
}
