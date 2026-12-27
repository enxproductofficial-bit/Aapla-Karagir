export default function TermsPage() {
  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-6">
      <div className="ak-card p-4 bg-ak-warning-tint border-ak-accent/50 text-sm">
        <strong>PLACEHOLDER LEGAL TEXT — NOT FINAL:</strong> These draft Terms of Use
        require review by legal counsel before launch (SRS Section 17.3, OD-18).
      </div>

      <h1 className="text-3xl font-bold text-ak-primary-dark">
        Terms of Use (Draft Placeholder)
      </h1>

      <div className="ak-card p-6 space-y-5 leading-relaxed">
        <section>
          <h2 className="text-lg font-bold">1. Independent service providers</h2>
          <p className="text-ak-text-secondary">
            Aapla Karagir is a local discovery directory operated by Enterprenex Solutions Pvt. Ltd.
            Skilled workers listed on the platform are independent individuals and are{" "}
            <strong>not employees, agents, or contractors</strong> of Enterprenex Solutions.
          </p>
        </section>
        <section>
          <h2 className="text-lg font-bold">2. No work guarantee or escrow in MVP</h2>
          <p className="text-ak-text-secondary">
            Enterprenex does not fix rates, guarantee work quality, or hold customer money.
            Verification badges confirm identity checks only — not quality of workmanship.
            All service agreements and payments happen directly between customer and worker.
          </p>
        </section>
        <section>
          <h2 className="text-lg font-bold">3. Eligibility &amp; acceptable use</h2>
          <p className="text-ak-text-secondary">
            Users must be at least 18 years old. Scraping phone numbers, uploading fake or
            full Aadhaar numbers, spam, or misbehaviour may lead to immediate suspension.
          </p>
        </section>
      </div>
    </div>
  );
}
