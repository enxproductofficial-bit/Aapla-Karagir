"use client";

import React from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import {
  LayoutDashboard,
  ClipboardCheck,
  HardHat,
  Users,
  Grid3x3,
  MapPin,
  Flag,
  ShieldCheck,
  Settings,
  ScrollText,
  LogOut,
  Wrench,
  ExternalLink,
} from "lucide-react";
import { AdminProvider, useAdmin } from "@/lib/admin-context";
import { ADMIN_NAV_ITEMS, ROLE_LABELS, type NavItem } from "@/lib/rbac";
import type { AdminRole } from "@/types";

const NAV_ICONS: Record<NavItem["icon"], React.ReactNode> = {
  dashboard: <LayoutDashboard className="w-5 h-5" />,
  approvals: <ClipboardCheck className="w-5 h-5" />,
  workers: <HardHat className="w-5 h-5" />,
  customers: <Users className="w-5 h-5" />,
  categories: <Grid3x3 className="w-5 h-5" />,
  locations: <MapPin className="w-5 h-5" />,
  complaints: <Flag className="w-5 h-5" />,
  users: <ShieldCheck className="w-5 h-5" />,
  settings: <Settings className="w-5 h-5" />,
  audit: <ScrollText className="w-5 h-5" />,
};

function AdminShell({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const router = useRouter();
  const { isAuthenticated, role, actorEmail, assignedDistricts, setRole, logout } =
    useAdmin();

  if (pathname === "/admin/login") {
    return <>{children}</>;
  }

  if (!isAuthenticated) {
    return (
      <div className="min-h-screen flex items-center justify-center p-6 bg-ak-bg">
        <div className="ak-card p-8 max-w-md w-full text-center space-y-4">
          <h1 className="text-2xl font-bold text-ak-primary-dark">Admin session ended</h1>
          <p className="text-ak-text-secondary">
            Please sign in with email, password, and authenticator code.
          </p>
          <Link href="/admin/login" className="ak-btn-primary w-full">
            Go to Admin Login
          </Link>
        </div>
      </div>
    );
  }

  const allowedNav = ADMIN_NAV_ITEMS.filter((item) => item.roles.includes(role));

  return (
    <div className="min-h-screen flex flex-col lg:flex-row bg-ak-bg">
      {/* Sidebar */}
      <aside className="lg:w-64 bg-ak-primary-dark text-white shrink-0 flex flex-col">
        <div className="p-4 border-b border-white/15 flex items-center gap-2.5">
          <span className="w-9 h-9 rounded-lg bg-ak-accent text-ak-text flex items-center justify-center">
            <Wrench className="w-5 h-5" />
          </span>
          <div>
            <div className="font-bold leading-tight">आपला कारागीर</div>
            <div className="text-xs text-white/75">Admin Console (MVP)</div>
          </div>
        </div>

        <nav className="p-3 space-y-1 flex-1 overflow-x-auto flex lg:flex-col gap-1">
          {allowedNav.map((item) => {
            const active =
              item.href === "/admin"
                ? pathname === "/admin"
                : pathname.startsWith(item.href);
            return (
              <Link
                key={item.href}
                href={item.href}
                className={`flex items-center gap-2.5 px-3 py-2.5 min-h-[48px] rounded-lg text-sm font-medium whitespace-nowrap transition ${
                  active
                    ? "bg-ak-accent text-ak-text font-semibold"
                    : "text-white/90 hover:bg-white/10"
                }`}
              >
                {NAV_ICONS[item.icon]}
                <span>{item.label}</span>
              </Link>
            );
          })}
        </nav>

        <div className="p-3 border-t border-white/15 space-y-2 text-xs">
          <Link
            href="/"
            className="flex items-center gap-2 px-3 py-2 rounded-lg text-white/85 hover:bg-white/10"
          >
            <ExternalLink className="w-4 h-4" />
            <span>Public Website</span>
          </Link>
          <button
            type="button"
            onClick={() => {
              logout();
              router.push("/admin/login");
            }}
            className="w-full flex items-center gap-2 px-3 py-2 rounded-lg text-white/85 hover:bg-white/10"
          >
            <LogOut className="w-4 h-4" />
            <span>Sign out</span>
          </button>
        </div>
      </aside>

      {/* Main area */}
      <div className="flex-1 flex flex-col min-w-0">
        <header className="bg-ak-surface border-b border-ak-border px-4 lg:px-6 py-3 flex items-center justify-between gap-4 flex-wrap">
          <div className="text-sm">
            <span className="font-semibold text-ak-primary-dark">
              {ROLE_LABELS[role]}
            </span>
            <span className="text-ak-text-secondary">
              {" "}
              · {actorEmail} · Scope: {assignedDistricts.join(", ")}
            </span>
          </div>

          <div className="flex items-center gap-2 flex-wrap">
            <span className="text-xs font-medium text-ak-text-secondary">
              Preview role:
            </span>
            {(["SA", "AD", "RA", "CS"] as AdminRole[]).map((r) => (
              <button
                key={r}
                type="button"
                onClick={() => {
                  setRole(r);
                  if (r === "CS" && pathname === "/admin") {
                    router.push("/admin/complaints");
                  }
                }}
                className={`px-3 py-1.5 min-h-[48px] min-w-[48px] rounded-full text-xs font-semibold border transition ${
                  role === r
                    ? "bg-ak-primary text-white border-ak-primary"
                    : "bg-white text-ak-text border-ak-border hover:bg-ak-primary-tint"
                }`}
              >
                {r}
              </button>
            ))}
          </div>
        </header>

        <main className="p-4 lg:p-6 max-w-7xl w-full mx-auto flex-1">
          {children}
        </main>
      </div>
    </div>
  );
}

export default function AdminLayout({ children }: { children: React.ReactNode }) {
  return (
    <AdminProvider>
      <AdminShell>{children}</AdminShell>
    </AdminProvider>
  );
}
