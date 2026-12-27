import Link from "next/link";
import { ShieldCheck, MapPin, PhoneCall, Flag, Download } from "lucide-react";

export default function CustomersPage() {
  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-8">
      <div>
        <h1 className="text-3xl font-bold text-ak-primary-dark">
          For Customers
        </h1>
        <p className="text-ak-text-secondary mt-2 text-lg">
          Find reliable local tradespeople near your village in Marathi, Hindi, or English.
        </p>
      </div>

      <div className="grid sm:grid-cols-2 gap-4">
        <div className="ak-card p-5 space-y-2">
          <MapPin className="w-6 h-6 text-ak-primary" />
          <h2 className="font-bold text-lg">Works even without GPS</h2>
          <p className="text-sm text-ak-text-secondary">
            Pick your village, enter a 6-digit PIN code, or allow GPS only when you want.
          </p>
        </div>
        <div className="ak-card p-5 space-y-2">
          <PhoneCall className="w-6 h-6 text-ak-primary" />
          <h2 className="font-bold text-lg">Direct Call & WhatsApp</h2>
          <p className="text-sm text-ak-text-secondary">
            Browse without login. Sign in once with OTP on your first call, WhatsApp, save, or report.
          </p>
        </div>
        <div className="ak-card p-5 space-y-2">
          <ShieldCheck className="w-6 h-6 text-ak-success" />
          <h2 className="font-bold text-lg">Clear Verification Badges</h2>
          <p className="text-sm text-ak-text-secondary">
            Badges show identity checks (phone or masked ID checked by our team), not quality of work.
          </p>
        </div>
        <div className="ak-card p-5 space-y-2">
          <Flag className="w-6 h-6 text-ak-error" />
          <h2 className="font-bold text-lg">Easy Problem Reporting</h2>
          <p className="text-sm text-ak-text-secondary">
            Report wrong details, overcharging, or privacy concerns directly from any worker profile.
          </p>
        </div>
      </div>

      <div className="flex flex-wrap gap-3">
        <Link href="/download" className="ak-btn-primary">
          <Download className="w-5 h-5" />
          <span>Get the Android App</span>
        </Link>
        <Link href="/services" className="ak-btn-secondary">
          <span>Browse Services</span>
        </Link>
      </div>
    </div>
  );
}
