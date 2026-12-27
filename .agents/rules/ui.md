# Aapla Karagir — UI & Design System Rules (Phase 1 MVP)

These rules apply to the entire repository (`/app` Flutter mobile app and `/web` Next.js admin panel & public website).

## Core UX Principles
1. **One main action per screen**, presented as a large bottom button (sticky where content scrolls).
2. **Every icon has a text label.** Never use unlabeled icon-only buttons for primary or secondary actions.
3. **Minimum sizes:** Category tiles are at least `96dp × 96dp`. All interactive touch targets are at least `48dp × 48dp` (`48px` on web).
4. **Typography & readability:** Body text is at least `16sp`, high contrast (WCAG 2.1 AA: ≥ 4.5:1 normal text, ≥ 3:1 large text). Use **Noto Sans** and **Noto Sans Devanagari**.
5. **Responsive & accessible scaling:** Every mobile screen must render cleanly at `320dp` width and `200%` text scale without horizontal overflow, truncation of critical labels, or clipping.
6. **Multilingual by default:** Languages are **Marathi (`mr`, default)**, **Hindi (`hi`)**, and **English (`en`)**. Zero hard-coded user-facing strings; missing translations fall back to English.
7. **Prefer tapping over typing:** Use large selectable cards, chips, dropdowns/pickers, and voice-typing-friendly fields.
8. **Resilient states:** Every list and data view must explicitly implement **skeleton loading**, **empty**, **error with retry**, and **offline** states (with cached categories on mobile).
9. **Just-in-time permissions:** Ask for location or camera permission only when needed, with a plain-language explanation of why before triggering the OS prompt.
10. **Strict Phase 1 (MVP) scope:** There is **NO** booking, ratings, reviews, payments, subscriptions, advertisements, weekly schedule, Busy status, or job push notifications in MVP. Hide those areas completely.

## Privacy & Safety Rules
- Browsing requires no login; prompt for login on first call, WhatsApp, favourite, or report action.
- Show Call / WhatsApp buttons only when the worker has given separate explicit consent for that channel.
- Never display a worker's full address, date of birth, gender, or exact coordinates to customers or the public.
- Never ask for or store a full Aadhaar number; ask only for a masked copy if uploaded.
- Plainly state in worker consent screens that once a customer dials a number, the customer can see and keep it.
- Plainly state that the verification badge confirms identity checks only, not quality of work.
- Support Executive (`CS`) must see masked mobile numbers in the admin panel.
- Form progress must be saved as a draft so dropped networks do not lose work.

## Design System Tokens
- **Tone:** Warm, trustworthy, simple. Avoid generic purple gradients.
- **Primary (Deep Blue):** `#1B4F8A`
- **Accent (Saffron):** `#E8871E` — always use dark text (`#1A1A1A`) on top of saffron backgrounds for AA contrast.
- **Success (Green):** `#1E7D4F`
- **Error (Red):** `#B3261E`
- **Background:** `#FAF8F5`
- **Spacing grid:** `8dp` base unit (`4, 8, 16, 24, 32, 48`)
- **Card radius:** `12dp`
- **Elevation:** Minimal shadow (subtle border or soft `elevation: 1`)
- **UI-only build:** Realistic mock data only; no backend, database, real OTP, or maps API.
