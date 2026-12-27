import Link from "next/link";
import { Wrench, Phone, ShieldCheck, Menu } from "lucide-react";

const NAV_LINKS = [
  { href: "/services", label: "Services" },
  { href: "/join", label: "Join as Worker" },
  { href: "/customers", label: "For Customers" },
  { href: "/download", label: "Download" },
  { href: "/contact", label: "Contact" },
];

export default function PublicLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <div className="min-h-screen flex flex-col bg-ak-bg">
      <header className="bg-ak-surface border-b border-ak-border sticky top-0 z-30">
        <div className="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between gap-4 flex-wrap">
          <Link href="/" className="flex items-center gap-2.5 min-h-[48px]">
            <span className="w-10 h-10 rounded-xl bg-ak-accent text-ak-text flex items-center justify-center">
              <Wrench className="w-5 h-5" />
            </span>
            <div>
              <div className="font-bold text-lg leading-tight text-ak-primary-dark">
                आपला कारागीर
              </div>
              <div className="text-xs text-ak-text-secondary">Aapla Karagir</div>
            </div>
          </Link>

          <nav className="flex items-center gap-2 flex-wrap" aria-label="Main navigation">
            {NAV_LINKS.map((item) => (
              <Link
                key={item.href}
                href={item.href}
                className="px-3 py-2 min-h-[48px] inline-flex items-center rounded-card text-sm font-medium text-ak-text hover:bg-ak-primary-tint hover:text-ak-primary-dark transition"
              >
                {item.label}
              </Link>
            ))}
            <Link
              href="/admin"
              className="ak-btn-primary text-sm !px-4"
            >
              <ShieldCheck className="w-4 h-4" />
              <span>Admin Panel</span>
            </Link>
          </nav>
        </div>
      </header>

      <main className="flex-1">{children}</main>

      <footer className="bg-ak-primary-dark text-white mt-16">
        <div className="max-w-6xl mx-auto px-4 py-10 grid md:grid-cols-4 gap-8 text-sm">
          <div>
            <div className="font-bold text-lg mb-2">आपला कारागीर · Aapla Karagir</div>
            <p className="text-white/80 leading-relaxed">
              Local skilled-worker directory for villages and small towns in Maharashtra.
              Direct calls & WhatsApp — no middlemen.
            </p>
            <p className="text-white/70 mt-3 text-xs">
              Enterprenex Solutions Pvt. Ltd., Plot No. 148, CIDCO Waluj Mahanagar - 1,
              Chhatrapati Sambhajinagar, MH 431146
            </p>
          </div>
          <div>
            <div className="font-semibold mb-3">Explore</div>
            <ul className="space-y-2 text-white/85">
              <li><Link href="/services" className="hover:underline">Services (6 categories)</Link></li>
              <li><Link href="/join" className="hover:underline">Join as a worker</Link></li>
              <li><Link href="/customers" className="hover:underline">For customers</Link></li>
              <li><Link href="/download" className="hover:underline">Download Android app</Link></li>
            </ul>
          </div>
          <div>
            <div className="font-semibold mb-3">Support & Legal</div>
            <ul className="space-y-2 text-white/85">
              <li><Link href="/contact" className="hover:underline">Contact & Support</Link></li>
              <li><Link href="/grievance" className="hover:underline">Grievance Officer</Link></li>
              <li><Link href="/privacy" className="hover:underline">Privacy Notice (Draft)</Link></li>
              <li><Link href="/terms" className="hover:underline">Terms of Use (Draft)</Link></li>
              <li><Link href="/account-deletion" className="hover:underline">Account Deletion</Link></li>
            </ul>
          </div>
          <div>
            <div className="font-semibold mb-3">Helpline</div>
            <div className="flex items-center gap-2 text-white/95 font-semibold">
              <Phone className="w-4 h-4 text-ak-accent" />
              <span>+91 92268 60060</span>
            </div>
            <p className="text-white/75 mt-1">9:00 AM – 7:00 PM, Mon–Sat</p>
            <p className="text-white/75 mt-2">contact@enterprenex.solutions</p>
            <div className="mt-4 inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/10 text-xs text-white/90">
              <Menu className="w-3.5 h-3.5" />
              <span>Marathi · हिन्दी · English</span>
            </div>
          </div>
        </div>
        <div className="border-t border-white/15 py-4 px-4 text-center text-xs text-white/70">
          Phase 1 (MVP) UI prototype with mock data. © 2026 Enterprenex Solutions Pvt. Ltd.
        </div>
      </footer>
    </div>
  );
}
