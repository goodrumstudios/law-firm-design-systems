/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        navy: {
          DEFAULT: '#1B2A4A',
          light: '#2D4070',
          dark: '#111C30',
        },
        slate: '#4A5568',
        gold: {
          DEFAULT: '#B8933F',
          light: '#D4AA5A',
          dark: '#8C6E2E',
        },
        cream: '#FAF8F4',
        warm: '#E8E4DC',
        ink: '#1A1A1A',
      },
      fontFamily: {
        display: ['"Playfair Display"', 'Georgia', 'serif'],
        body: ['"Source Serif 4"', 'Georgia', 'serif'],
        ui: ['Inter', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.5rem, 5vw, 4rem)', { lineHeight: '1.15', letterSpacing: '-0.02em' }],
        h1: ['clamp(2rem, 4vw, 3rem)', { lineHeight: '1.2', letterSpacing: '-0.015em' }],
        h2: ['clamp(1.5rem, 3vw, 2.25rem)', { lineHeight: '1.25' }],
        h3: ['1.25rem', { lineHeight: '1.35' }],
        body: ['1.0625rem', { lineHeight: '1.75' }],
        small: ['0.875rem', { lineHeight: '1.6' }],
      },
      borderRadius: {
        DEFAULT: '0',
        sm: '0',
        md: '0',
        lg: '2px',
        xl: '4px',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 3px 0 rgba(27, 42, 74, 0.08)',
        'card-hover': '0 4px 12px 0 rgba(27, 42, 74, 0.12)',
      },
      spacing: {
        section: '6rem',
        'section-sm': '4rem',
      },
    },
  },
  plugins: [],
}
