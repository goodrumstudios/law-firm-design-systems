/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        teal: {
          DEFAULT: '#1A5276',
          light: '#2471A3',
          dark: '#0E2F44',
          tint: '#EBF5FB',
        },
        terra: {
          DEFAULT: '#C4622D',
          light: '#D4793F',
          dark: '#9C4E24',
        },
        dove: '#6B7280',
        ink: '#1F2937',
        sky: '#EBF5FB',
      },
      fontFamily: {
        display: ['Lora', 'Georgia', 'serif'],
        body: ['"Nunito Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.25rem, 4.5vw, 3.5rem)', { lineHeight: '1.2', letterSpacing: '-0.015em' }],
        h1: ['clamp(1.875rem, 3.5vw, 2.75rem)', { lineHeight: '1.25' }],
        h2: ['clamp(1.5rem, 2.5vw, 2rem)', { lineHeight: '1.3' }],
        h3: ['1.25rem', { lineHeight: '1.4' }],
        body: ['1.0625rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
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
        card: '0 1px 4px 0 rgba(26, 82, 118, 0.08)',
        'card-hover': '0 6px 16px 0 rgba(26, 82, 118, 0.14)',
      },
    },
  },
  plugins: [],
}
