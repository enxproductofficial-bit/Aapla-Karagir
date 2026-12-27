import Link from "next/link";
import {
  Zap,
  Droplets,
  Paintbrush,
  Hammer,
  Bike,
  Wrench,
  PhoneCall,
  Search,
  ShieldCheck,
  UserPlus,
  Download,
} from "lucide-react";
import { INITIAL_CATEGORIES } from "@/lib/mock-data";

const ICONS: Record<string, React.ReactNode> = {
  electrical: <Zap className="w-6 h-6" />,
  plumbing: <Droplets className="w-6 h-6" />,
  painting: <Paintbrush className="w-6 h-6" />,
  carpentry: <Hammer className="w-6 h-6" />,
  vehicle: <Bike className="w-6 h-6" />,
  other: <Wrench className="w-6 h-6" />,
};

export default function HomePage() {
  return (
    <div>
      {/* Hero */}
      <section className="bg-ak-primary text-white">
        <div className="max-w-6xl mx-auto px-4 py-14 md:py-20 grid md:grid-cols-2 gap-10 items-center">
          <div>
            <span className="inline-block px-3 py-1 rounded-full bg-ak-accent text-ak-text text-sm font-semibold mb-4">
              Maharashtra · मराठी · हिन्दी · English
            </span>
            <h1 className="text-3xl md:text-5xl font-bold leading-tight">
              Find a trusted local skilled worker in 2 minutes.
            </h1>
            <p className="mt-4 text-lg text-white/90 max-w-xl">
              From electricians and plumbers to mechanics and carpenters — discover
              nearby workers across villages and small towns in Maharashtra and call
              or WhatsApp directly.
            </p>
            <div className="mt-8 flex flex-wrap gap-3">
              <Link href="/download" className="ak-btn-accent">
                <Download className="w-5 h-5" />
                <span>Download Android App</span>
              </Link>
              <Link
                href="/join"
                className="inline-flex items-center justify-center gap-2 min-h-[48px] px-5 py-2.5 rounded-card bg-white text-ak-primary-dark font-semibold hover:bg-ak-primary-tint transition"
              >
                <UserPlus className="w-5 h-5" />
                <span>Join Free as a Worker</span>
              </Link>
            </div>
          </div>

          <div className="bg-white/10 border border-white/20 rounded-2xl p-6 space-y-4">
            <div className="font-semibold text-lg">How Aapla Karagir works (MVP)</div>
            <div className="flex gap-3 items-start">
              <span className="w-9 h-9 rounded-lg bg-ak-accent text-ak-text flex items-center justify-center shrink-0">
                <Search className="w-5 h-5" />
              </span>
              <div>
                <div className="font-semibold">1. Pick your village & service</div>
                <p className="text-sm text-white/80">
                  Use GPS, 6-digit PIN, or pick State → District → Taluka → Village.
                </p>
              </div>
            </div>
            <div className="flex gap-3 items-start">
              <span className="w-9 h-9 rounded-lg bg-ak-accent text-ak-text flex items-center justify-center shrink-0">
                <PhoneCall className="w-5 h-5" />
              </span>
              <div>
                <div className="font-semibold">2. Call or WhatsApp directly</div>
                <p className="text-sm text-white/80">
                  No middlemen, no waiting. Speak directly with available workers nearby.
                </p>
              </div>
            </div>
            <div className="flex gap-3 items-start">
              <span className="w-9 h-9 rounded-lg bg-ak-accent text-ak-text flex items-center justify-center shrink-0">
                <ShieldCheck className="w-5 h-5" />
              </span>
              <div>
                <div className="font-semibold">3. Checked profiles</div>
                <p className="text-sm text-white/80">
                  Verification badges confirm identity checks only — never quality of work.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Categories */}
      <section className="max-w-6xl mx-auto px-4 py-12">
        <div className="flex items-end justify-between gap-4 flex-wrap mb-6">
          <div>
            <h2 className="text-2xl md:text-3xl font-bold text-ak-primary-dark">
              6 service categories, 35+ skills
            </h2>
            <p className="text-ak-text-secondary mt-1">
              Works on 2 GB RAM Android phones and weak village networks.
            </p>
          </div>
          <Link href="/services" className="ak-btn-secondary">
            <span>View all services</span>
          </Link>
        </div>
        <div className="grid sm:grid-cols-2 md:grid-cols-3 gap-4">
          {INITIAL_CATEGORIES.map((cat) => (
            <Link
              key={cat.id}
              href="/services"
              className="ak-card p-5 hover:border-ak-primary transition flex items-start gap-4 min-h-[96px]"
            >
              <span className="w-12 h-12 rounded-xl bg-ak-accent-tint text-ak-text flex items-center justify-center shrink-0">
                {ICONS[cat.id]}
              </span>
              <div>
                <div className="font-semibold text-lg text-ak-text">{cat.nameEn}</div>
                <div className="text-sm text-ak-text-secondary">{cat.nameMr}</div>
                <div className="text-xs text-ak-primary font-medium mt-1">
                  {cat.subcategories.length} subcategories
                </div>
              </div>
            </Link>
          ))}
        </div>
      </section>

      {/* Launch areas + trust banner */}
      <section className="max-w-6xl mx-auto px-4 pb-6">
        <div className="ak-card p-6 md:p-8 bg-ak-warning-tint border-ak-accent/50 flex flex-col md:flex-row md:items-center justify-between gap-6">
          <div>
            <h3 className="text-xl font-bold text-ak-text">
              Starting across Chhatrapati Sambhajinagar, Nashik & Pune
            </h3>
            <p className="text-ak-text-secondary mt-1 max-w-2xl">
              Registration and listing are completely free in Phase 1 (MVP). We do not
              charge commission on work arranged directly by phone.
            </p>
          </div>
          <Link href="/join" className="ak-btn-primary shrink-0">
            <span>Register as a Worker</span>
          </Link>
        </div>
      </section>
    </div>
  );
}
