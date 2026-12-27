"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { ShieldCheck, Lock, KeyRound } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { ROLE_LABELS } from "@/lib/rbac";
import type { AdminRole } from "@/types";

export default function AdminLoginPage() {
  const router = useRouter();
  const { login } = useAdmin();
  const [email, setEmail] = useState("rohit@enterprenex.solutions");
  const [password, setPassword] = useState("Enterprenex@2026!");
  const [totp, setTotp] = useState("482910");
  const [role, setRole] = useState<AdminRole>("SA");
  const [error, setError] = useState<string | null>(null);

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!email.includes("@")) {
      setError("Enter a valid admin email address.");
      return;
    }
    if (password.length < 12) {
      setError("Admin password must be at least 12 characters (SRS SEC-004).");
      return;
    }
    if (!/^\d{6}$/.test(totp)) {
      setError("Enter the 6-digit authenticator (TOTP) code.");
      return;
    }
    setError(null);
    login(email, role);
    router.push(role === "CS" ? "/admin/complaints" : "/admin");
  };

  return (
    <div className="min-h-screen bg-ak-bg flex items-center justify-center p-4">
      <div className="ak-card max-w-md w-full p-6 sm:p-8 space-y-6">
        <div className="text-center space-y-2">
          <div className="w-14 h-14 mx-auto rounded-2xl bg-ak-primary text-white flex items-center justify-center">
            <ShieldCheck className="w-8 h-8" />
          </div>
          <h1 className="text-2xl font-bold text-ak-primary-dark">
            Aapla Karagir Admin
          </h1>
          <p className="text-sm text-ak-text-secondary">
            Sign in with email, password &amp; mandatory authenticator code (FR-007).
          </p>
        </div>

        {error && (
          <div className="p-3 rounded-card bg-ak-error-tint text-ak-error text-sm font-medium border border-ak-error/30">
            {error}
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label className="block text-sm font-semibold mb-1">Admin email</label>
            <input
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              className="ak-input"
              required
            />
          </div>
          <div>
            <label className="block text-sm font-semibold mb-1 flex items-center gap-1.5">
              <Lock className="w-4 h-4 text-ak-text-secondary" />
              <span>Password (min 12 characters)</span>
            </label>
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="ak-input"
              required
            />
          </div>
          <div>
            <label className="block text-sm font-semibold mb-1 flex items-center gap-1.5">
              <KeyRound className="w-4 h-4 text-ak-text-secondary" />
              <span>6-digit Authenticator Code (TOTP)</span>
            </label>
            <input
              type="text"
              inputMode="numeric"
              maxLength={6}
              value={totp}
              onChange={(e) => setTotp(e.target.value.replace(/\D/g, ""))}
              className="ak-input tracking-widest text-center text-lg font-semibold"
              required
            />
          </div>

          <div>
            <label className="block text-sm font-semibold mb-1.5">
              Demo role (SRS Section 9)
            </label>
            <div className="grid grid-cols-2 gap-2">
              {(["SA", "AD", "RA", "CS"] as AdminRole[]).map((r) => (
                <button
                  key={r}
                  type="button"
                  onClick={() => setRole(r)}
                  className={`px-3 py-2 min-h-[48px] rounded-card border text-sm font-medium transition ${
                    role === r
                      ? "bg-ak-primary-tint border-ak-primary text-ak-primary-dark font-semibold"
                      : "bg-white border-ak-border text-ak-text hover:bg-ak-muted"
                  }`}
                >
                  {r}: {ROLE_LABELS[r]}
                </button>
              ))}
            </div>
          </div>

          <button type="submit" className="ak-btn-primary w-full">
            Sign in securely (mock)
          </button>
        </form>

        <div className="text-center text-xs text-ak-text-secondary space-y-1">
          <div>Accounts lock after 5 failed attempts · 30-min idle timeout (SEC-004).</div>
          <Link href="/" className="text-ak-primary hover:underline inline-block mt-1">
            ← Back to public website
          </Link>
        </div>
      </div>
    </div>
  );
}
