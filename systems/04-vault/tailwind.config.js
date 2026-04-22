/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ['./src/**/*.{html,js,jsx,ts,tsx,astro,vue,svelte,mdx}'],
  theme: {
    extend: {
      colors: {
        obsidian: '#141414',
        ivory: '#FAFAF8',
        gold: {
          DEFAULT: '#C9A84C',
          light: '#DEC068',
          muted: '#A8893A',
        },
        linen: '#F0EDE6',
        stone: '#9B9589',
        feather: '#E2DDD6',
      },
      fontFamily: {
        display: ['"Cormorant Garamond"', 'Georgia', 'serif'],
        body: ['Jost', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        hero: ['clamp(3rem, 5.5vw, 5rem)', { lineHeight: '1.1', letterSpacing: '-0.03em' }],
        h1: ['clamp(2.25rem, 4vw, 3.75rem)', { lineHeight: '1.15', letterSpacing: '-0.02em' }],
        h2: ['clamp(1.625rem, 2.5vw, 2.5rem)', { lineHeight: '1.2', letterSpacing: '-0.01em' }],
        h3: ['1.25rem', { lineHeight: '1.3', letterSpacing: '0.01em' }],
        body: ['0.9375rem', { lineHeight: '1.85', letterSpacing: '0.01em' }],
        caption: ['0.75rem', { lineHeight: '1.5', letterSpacing: '0.08em' }],
      },
      borderRadius: {
        DEFAULT: '0',
        sm: '0',
        md: '0',
        lg: '0',
        xl: '0',
        full: '9999px',
      },
      letterSpacing: {
        widest: '0.2em',
        wider: '0.1em',
      },
    },
  },
  plugins: [],
}
