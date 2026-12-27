"use client";

import { useState } from "react";
import { Trash2, CheckCircle2 } from "lucide-react";

export default function AccountDeletionPage() {
  const [submitted, setSubmitted] = useState(false);

  return (
    <div className="max-w-3xl mx-auto px-4 py-10 space-y-6">
      <div className="ak-card p-4 bg-ak-warning-tint border-ak-accent/50 text-sm">
        <strong>PLACEHOLDER WEB DELETION FLOW:</strong> Required for Google Play &amp;
        App Store compliance (SRS Section 17.4). OTP verification will be connected in
        backend integration.
      </div>

      <h1 className="text-3xl font-bold text-ak-primary-dark">
        Request Account Deletion
      </h1>
      <p className="text-ak-text-secondary">
        When confirmed, your profile is hidden immediately and personal data is erased or
        anonymised within <strong>30 days</strong>, except records required to be retained by law.
      </p>

      <div className="ak-card p-6">
        {submitted ? (
          <div className="p-4 rounded-card bg-ak-success-tint text-ak-success flex gap-3 items-start">
            <CheckCircle2 className="w-5 h-5 shrink-0 mt-0.5" />
            <div>
              <div className="font-semibold">Deletion request scheduled (demo)</div>
              <div className="text-sm">
                Reference: DEL-2027-00104. Your data would be hidden immediately and erased within 30 days.
              </div>
            </div>
          </div>
        ) : (
          <form
            className="space-y-4"
            onSubmit={(e) => {
              e.preventDefault();
              setSubmitted(true);
            }}
          >
            <div>
              <label className="block text-sm font-semibold mb-1">
                Registered Indian mobile number
              </label>
              <input
                required
                pattern="[6-9][0-9]{9}"
                className="ak-input"
                placeholder="10 digits starting with 6–9"
              />
            </div>
            <div>
              <label className="block text-sm font-semibold mb-1">
                Reason (optional)
              </label>
              <textarea rows={3} className="ak-input" placeholder="Tell us why you are leaving…" />
            </div>
            <label className="flex gap-2.5 items-start text-sm">
              <input required type="checkbox" className="mt-1 w-4 h-4" />
              <span>
                I understand my account will be hidden at once and personal data erased within
                30 days.
              </span>
            </label>
            <button type="submit" className="ak-btn-danger">
              <Trash2 className="w-4 h-4" />
              <span>Submit Deletion Request</span>
            </button>
          </form>
        )}
      </div>
    </div>
  );
}
