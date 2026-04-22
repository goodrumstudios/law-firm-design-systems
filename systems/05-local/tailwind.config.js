/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        forest: {
          DEFAULT: '#2C5F2E',
          light: '#3D7A40',
          dark: '#1C3E1D',
          tint: '#EEF4EE',
        },
        rust: {
          DEFAULT: '#B5451B',
          light: '#CC5522',
          dark: '#8C3515',
        },
        taupe: '#7A6F64',
        moss: '#C8D8C8',
        cream: '#FFFDF8',
      },
      fontFamily: {
        display: ['"Libre Baskerville"', 'Georgia', 'serif'],
        body: ['Mulish', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2rem, 4vw, 3.25rem)', { lineHeight: '1.25' }],
        h1: ['clamp(1.75rem, 3vw, 2.75rem)', { lineHeight: '1.3' }],
        h2: ['clamp(1.375rem, 2.5vw, 2rem)', { lineHeight: '1.35' }],
        h3: ['1.125rem', { lineHeight: '1.4' }],
        body: ['1rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
      },
      borderRadius: {
        DEFAULT: '0.375rem',
        sm: '0.25rem',
        md: '0.375rem',
        lg: '0.5rem',
        xl: '0.75rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(44, 95, 46, 0.08)',
        'card-hover': '0 4px 12px 0 rgba(44, 95, 46, 0.12)',
      },
    },
  },
  plugins: [],
}
