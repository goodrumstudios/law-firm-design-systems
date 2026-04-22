/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        plum: {
          DEFAULT: '#3D1A5E',
          light: '#5A2D82',
          dark: '#280E3F',
          tint: '#F3EEF8',
        },
        amber: {
          DEFAULT: '#E07B39',
          light: '#EB9557',
          dark: '#C0622A',
        },
        warm: '#6B6570',
        lilac: '#D5C9E2',
        parchment: '#FDFCFB',
      },
      fontFamily: {
        display: ['Spectral', 'Georgia', 'serif'],
        body: ['"IBM Plex Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(2.25rem, 4.5vw, 4rem)', { lineHeight: '1.2', letterSpacing: '-0.02em' }],
        h1: ['clamp(1.875rem, 3.5vw, 3rem)', { lineHeight: '1.25' }],
        h2: ['clamp(1.5rem, 2.5vw, 2.25rem)', { lineHeight: '1.3' }],
        h3: ['1.25rem', { lineHeight: '1.4' }],
        body: ['1rem', { lineHeight: '1.8' }],
        small: ['0.875rem', { lineHeight: '1.65' }],
      },
      borderRadius: {
        DEFAULT: '0.5rem',
        sm: '0.375rem',
        md: '0.5rem',
        lg: '0.75rem',
        xl: '1rem',
        full: '9999px',
      },
      boxShadow: {
        card: '0 1px 4px 0 rgba(61, 26, 94, 0.08)',
        'card-hover': '0 6px 16px 0 rgba(61, 26, 94, 0.12)',
      },
    },
  },
  plugins: [],
}
