export default function PrivacyPage() {
  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-6">
      <div className="ak-card p-4 bg-ak-warning-tint border-ak-accent/50 text-sm">
        <strong>PLACEHOLDER LEGAL TEXT — NOT FINAL:</strong> This draft privacy notice
        summarises SRS Section 17.2 (DPDP Act, 2023 &amp; DPDP Rules, 2025) and must be
        reviewed and approved by legal counsel before launch (OD-18).
      </div>

      <h1 className="text-3xl font-bold text-ak-primary-dark">
        Privacy Notice (Draft Placeholder)
      </h1>
      <p className="text-sm text-ak-text-secondary">
        Version: v0.9-draft-2026-12 · Effective date: [TBD]
      </p>

      <div className="ak-card p-6 space-y-5 leading-relaxed">
        <section>
          <h2 className="text-lg font-bold">1. Data we collect</h2>
          <p className="text-ak-text-secondary">
            Customers: mobile number (OTP), language preference, optional name, and approximate
            location (village/PIN or optional GPS). Workers: profile details, service areas,
            charges, optional work photos, optional masked ID copy (never full Aadhaar),
            and private residential address (never shown publicly).
          </p>
        </section>
        <section>
          <h2 className="text-lg font-bold">2. Purpose &amp; separate consents</h2>
          <p className="text-ak-text-secondary">
            Consents for sign-in, showing a worker&apos;s number for calls, and showing it for
            WhatsApp are collected separately and unticked by default. Once a customer dials
            a worker&apos;s number, they can see and keep it.
          </p>
        </section>
        <section>
          <h2 className="text-lg font-bold">3. Your rights &amp; withdrawal</h2>
          <p className="text-ak-text-secondary">
            You may view, correct, nominate, withdraw consent, or request account deletion
            directly inside the app or via our Account Deletion and Grievance Officer pages.
          </p>
        </section>
        <section>
          <h2 className="text-lg font-bold">4. Children &amp; retention</h2>
          <p className="text-ak-text-secondary">
            Aapla Karagir is strictly for adults aged 18 and older. OTP records are kept for
            90 days, rejected applicant ID documents for 90 days, and deleted accounts are
            hidden immediately and erased/anonymised within 30 days (subject to statutory retention).
          </p>
        </section>
      </div>
    </div>
  );
}
