import Link from "next/link";
import { CheckCircle2, ShieldAlert, Download } from "lucide-react";

const STEPS = [
  "Verify mobile number with 6-digit OTP",
  "Enter your name and add a clear profile photo",
  "Pick up to 8 services (mark 1 primary) & years of experience",
  "Select your base village and service areas (villages or 1–50 km radius)",
  "Set working hours (or 24 hours), visiting charge & optional description",
  "Add optional work photos & masked Aadhaar / Voter ID copy",
  "Give separate Call / WhatsApp consent, confirm 18+, and submit",
];

export default function JoinPage() {
  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-8">
      <div>
        <span className="inline-block px-3 py-1 rounded-full bg-ak-success-tint text-ak-success text-sm font-semibold mb-3">
          Free listing in Phase 1 (MVP)
        </span>
        <h1 className="text-3xl font-bold text-ak-primary-dark">
          Join Aapla Karagir as a Skilled Worker
        </h1>
        <p className="text-ak-text-secondary mt-2 text-lg">
          Reach customers in your village and surrounding taluka with zero commission.
        </p>
      </div>

      <div className="ak-card p-6 space-y-4">
        <h2 className="text-xl font-bold">Simple 7-step registration</h2>
        <p className="text-sm text-ak-text-secondary">
          Your progress is saved as a draft at every step so a weak network never loses your work.
        </p>
        <ol className="space-y-3 mt-2">
          {STEPS.map((step, i) => (
            <li key={step} className="flex items-start gap-3">
              <span className="w-7 h-7 rounded-full bg-ak-primary text-white text-sm font-semibold flex items-center justify-center shrink-0">
                {i + 1}
              </span>
              <span className="pt-0.5">{step}</span>
            </li>
          ))}
        </ol>
      </div>

      <div className="ak-card p-6 bg-ak-warning-tint border-ak-accent/50 space-y-2">
        <div className="flex items-center gap-2 font-bold text-ak-text">
          <ShieldAlert className="w-5 h-5 text-ak-warning" />
          <span>Privacy & Aadhaar reminder</span>
        </div>
        <ul className="text-sm space-y-1.5 text-ak-text">
          <li className="flex gap-2">
            <CheckCircle2 className="w-4 h-4 text-ak-success shrink-0 mt-0.5" />
            <span>Never enter your full Aadhaar number — upload a masked copy only (optional).</span>
          </li>
          <li className="flex gap-2">
            <CheckCircle2 className="w-4 h-4 text-ak-success shrink-0 mt-0.5" />
            <span>Your home address, date of birth, gender, and exact coordinates are never shown publicly.</span>
          </li>
          <li className="flex gap-2">
            <CheckCircle2 className="w-4 h-4 text-ak-success shrink-0 mt-0.5" />
            <span>Call and WhatsApp consents are separate. Once a customer dials, they can see and keep the number.</span>
          </li>
        </ul>
      </div>

      <div className="flex flex-wrap gap-3">
        <Link href="/download" className="ak-btn-accent">
          <Download className="w-5 h-5" />
          <span>Download the App to Register</span>
        </Link>
        <Link href="/contact" className="ak-btn-secondary">
          <span>Need help registering?</span>
        </Link>
      </div>
    </div>
  );
}
