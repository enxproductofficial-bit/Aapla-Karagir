import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        ak: {
          primary: "#1B4F8A",
          "primary-dark": "#133A66",
          "primary-tint": "#EAF1F8",
          accent: "#E8871E",
          "accent-tint": "#FDF0DF",
          success: "#1E7D4F",
          "success-tint": "#E8F5EE",
          error: "#B3261E",
          "error-tint": "#FBECEB",
          warning: "#8A4F00",
          "warning-tint": "#FFF3E0",
          bg: "#FAF8F5",
          surface: "#FFFFFF",
          muted: "#F1EDE6",
          border: "#D9D4CC",
          text: "#1A1A1A",
          "text-secondary": "#4F4B45",
        },
      },
      borderRadius: {
        card: "12px",
      },
      fontFamily: {
        sans: [
          "var(--font-noto-sans)",
          "var(--font-noto-devanagari)",
          "Noto Sans",
          "Noto Sans Devanagari",
          "sans-serif",
        ],
      },
    },
  },
  plugins: [],
};

export default config;
