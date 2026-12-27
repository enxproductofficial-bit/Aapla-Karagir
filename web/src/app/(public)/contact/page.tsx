"use client";

import { useState } from "react";
import { Phone, Mail, MapPin, Clock, CheckCircle2 } from "lucide-react";

export default function ContactPage() {
  const [submitted, setSubmitted] = useState(false);

  return (
    <div className="max-w-5xl mx-auto px-4 py-10 space-y-8">
      <div>
        <h1 className="text-3xl font-bold text-ak-primary-dark">Contact & Support</h1>
        <p className="text-ak-text-secondary mt-1">
          Need help finding a worker, updating your profile, or completing OTP login?
        </p>
      </div>

      <div className="grid md:grid-cols-2 gap-6">
        <div className="ak-card p-6 space-y-4">
          <h2 className="text-xl font-bold">Support details</h2>
          <div className="flex gap-3 items-start">
            <Phone className="w-5 h-5 text-ak-primary mt-0.5" />
            <div>
              <div className="font-semibold">Helpline</div>
              <div>+91 92268 60060</div>
            </div>
          </div>
          <div className="flex gap-3 items-start">
            <Clock className="w-5 h-5 text-ak-primary mt-0.5" />
            <div>
              <div className="font-semibold">Hours (proposed, OD-20)</div>
              <div>9:00 AM – 7:00 PM, Monday to Saturday</div>
            </div>
          </div>
          <div className="flex gap-3 items-start">
            <Mail className="w-5 h-5 text-ak-primary mt-0.5" />
            <div>
              <div className="font-semibold">Email</div>
              <div>contact@enterprenex.solutions</div>
            </div>
          </div>
          <div className="flex gap-3 items-start">
            <MapPin className="w-5 h-5 text-ak-primary mt-0.5" />
            <div>
              <div className="font-semibold">Office</div>
              <div className="text-sm text-ak-text-secondary">
                Enterprenex Solutions Pvt. Ltd., Plot No. 148, Shrinand Plaza, CIDCO Waluj
                Mahanagar - 1, Chhatrapati Sambhajinagar, MH 431146
              </div>
            </div>
          </div>
        </div>

        <div className="ak-card p-6">
          <h2 className="text-xl font-bold mb-4">Send a message (demo)</h2>
          {submitted ? (
            <div className="p-4 rounded-card bg-ak-success-tint text-ak-success flex gap-3 items-start">
              <CheckCircle2 className="w-5 h-5 shrink-0 mt-0.5" />
              <div>
                <div className="font-semibold">Message received (mock)</div>
                <div className="text-sm">Our support team will reach out within 24 hours.</div>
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
                <label className="block text-sm font-semibold mb-1">Full name</label>
                <input required className="ak-input" placeholder="Your name" />
              </div>
              <div>
                <label className="block text-sm font-semibold mb-1">Mobile number</label>
                <input
                  required
                  pattern="[6-9][0-9]{9}"
                  className="ak-input"
                  placeholder="10-digit mobile number"
                />
              </div>
              <div>
                <label className="block text-sm font-semibold mb-1">How can we help?</label>
                <textarea required rows={3} className="ak-input" placeholder="Describe your question…" />
              </div>
              <button type="submit" className="ak-btn-primary w-full">
                Send message
              </button>
            </form>
          )}
        </div>
      </div>
    </div>
  );
}
