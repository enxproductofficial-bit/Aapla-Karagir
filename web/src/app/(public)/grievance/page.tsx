"use client";

import { useState } from "react";
import { ShieldAlert, CheckCircle2 } from "lucide-react";

export default function GrievancePage() {
  const [ticket, setTicket] = useState<string | null>(null);

  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-6">
      <div className="ak-card p-4 bg-ak-warning-tint border-ak-accent/50 text-sm">
        <strong>PLACEHOLDER:</strong> Named Grievance Officer details below are
        placeholder content pending formal appointment before launch (SRS OD-19).
      </div>

      <div>
        <h1 className="text-3xl font-bold text-ak-primary-dark">Grievance Officer</h1>
        <p className="text-ak-text-secondary mt-1">
          Submit privacy, safety, fraud, or data-rights grievances for traceable resolution.
        </p>
      </div>

      <div className="ak-card p-6 grid sm:grid-cols-2 gap-6">
        <div className="space-y-2 text-sm">
          <div className="font-bold text-base">Officer Contact (Placeholder)</div>
          <div>Name: [Grievance Officer Name — TBD]</div>
          <div>Email: grievance@aaplakaragir.in</div>
          <div>Phone: +91 92268 60060 (9 AM – 7 PM, Mon–Sat)</div>
          <div>Address: Plot No. 148, CIDCO Waluj Mahanagar - 1, Chh. Sambhajinagar, MH 431146</div>
        </div>
        <div className="space-y-2 text-sm">
          <div className="font-bold text-base">Response Timelines (Proposed, SRS 12.8)</div>
          <div className="flex gap-2">
            <ShieldAlert className="w-4 h-4 text-ak-warning shrink-0 mt-0.5" />
            <span>Safety or privacy issues reviewed within <strong>4 working hours</strong>.</span>
          </div>
          <div>Acknowledgement within <strong>24 hours</strong>.</div>
          <div>Resolution target within <strong>7 days</strong>.</div>
        </div>
      </div>

      <div className="ak-card p-6">
        <h2 className="text-xl font-bold mb-4">File a grievance (demo)</h2>
        {ticket ? (
          <div className="p-4 rounded-card bg-ak-success-tint text-ak-success flex gap-3 items-start">
            <CheckCircle2 className="w-5 h-5 shrink-0 mt-0.5" />
            <div>
              <div className="font-semibold">Grievance recorded · Ticket {ticket}</div>
              <div className="text-sm">Demo submission only. No backend request was sent.</div>
            </div>
          </div>
        ) : (
          <form
            className="space-y-4"
            onSubmit={(e) => {
              e.preventDefault();
              setTicket(`CMP-2027-000${Math.floor(80 + Math.random() * 19)}`);
            }}
          >
            <div className="grid sm:grid-cols-2 gap-4">
              <div>
                <label className="block text-sm font-semibold mb-1">Full name</label>
                <input required className="ak-input" />
              </div>
              <div>
                <label className="block text-sm font-semibold mb-1">Registered mobile</label>
                <input required pattern="[6-9][0-9]{9}" className="ak-input" placeholder="10 digits" />
              </div>
            </div>
            <div>
              <label className="block text-sm font-semibold mb-1">Category</label>
              <select className="ak-input">
                <option>Privacy / personal data</option>
                <option>Fraud or scam</option>
                <option>Misbehaviour</option>
                <option>Wrong profile information</option>
                <option>Overcharging</option>
                <option>Other</option>
              </select>
            </div>
            <div>
              <label className="block text-sm font-semibold mb-1">
                Description (min 20 characters)
              </label>
              <textarea required minLength={20} rows={4} className="ak-input" />
            </div>
            <button type="submit" className="ak-btn-primary">
              Submit Grievance
            </button>
          </form>
        )}
      </div>
    </div>
  );
}
