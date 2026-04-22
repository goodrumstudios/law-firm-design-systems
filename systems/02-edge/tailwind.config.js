/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        ink: {
          DEFAULT: '#0D0D0D',
          light: '#1F1F1F',
        },
        charcoal: '#2D2D2D',
        signal: {
          DEFAULT: '#C0392B',
          light: '#E74C3C',
          dark: '#922B21',
        },
        offwhite: '#F5F5F5',
        mid: '#888888',
      },
      fontFamily: {
        display: ['"Barlow Condensed"', 'Impact', 'sans-serif'],
        body: ['"DM Sans"', 'system-ui', 'sans-serif'],
        accent: ['Barlow', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(3.5rem, 8vw, 7rem)', { lineHeight: '0.95', letterSpacing: '-0.02em' }],
        h1: ['clamp(2.5rem, 5vw, 5rem)', { lineHeight: '1.0', letterSpacing: '-0.01em' }],
        h2: ['clamp(1.75rem, 3.5vw, 3rem)', { lineHeight: '1.05' }],
        h3: ['1.375rem', { lineHeight: '1.2' }],
        body: ['1rem', { lineHeight: '1.7' }],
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
    },
  },
  plugins: [],
}
