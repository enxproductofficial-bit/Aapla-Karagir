"use client";

import { useState } from "react";
import Link from "next/link";
import { Users, HardHat, ClipboardCheck, PhoneCall, BarChart3 } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { DISTRICT_TREND_DATA } from "@/lib/mock-data";

export default function AdminDashboardPage() {
  const { workers, customers, complaints, role } = useAdmin();
  const [districtFilter, setDistrictFilter] = useState("All");
  const [dateRange, setDateRange] = useState("Last 30 days");

  if (role === "CS") {
    return (
      <div className="ak-card p-6 space-y-3">
        <h1 className="text-xl font-bold text-ak-error">Restricted for Support Executive</h1>
        <p className="text-ak-text-secondary">
          Per SRS Section 12.10, Support Executives work from the Complaint Queue and masked user lists.
        </p>
        <Link href="/admin/complaints" className="ak-btn-primary">
          Open Complaint Queue
        </Link>
      </div>
    );
  }

  const scopedWorkers =
    districtFilter === "All"
      ? workers
      : workers.filter((w) => w.district === districtFilter);

  const pendingCount = scopedWorkers.filter((w) => w.status === "pending").length;
  const approvedCount = scopedWorkers.filter((w) => w.status === "approved").length;
  const openComplaints = complaints.filter(
    (c) => c.status !== "resolved" && c.status !== "closed"
  ).length;
  const totalCallTaps = scopedWorkers.reduce((sum, w) => sum + w.callTaps, 0);

  const trendRows =
    districtFilter === "All"
      ? DISTRICT_TREND_DATA
      : DISTRICT_TREND_DATA.filter((d) => d.district === districtFilter);
  const maxCalls = Math.max(...DISTRICT_TREND_DATA.map((d) => d.calls));

  return (
    <div className="space-y-6">
      <div className="flex items-end justify-between gap-4 flex-wrap">
        <div>
          <h1 className="text-2xl font-bold text-ak-primary-dark">Dashboard Overview</h1>
          <p className="text-sm text-ak-text-secondary">
            Phase 1 (MVP) operational summary — mock data
          </p>
        </div>
        <div className="flex flex-wrap gap-2">
          <select
            value={dateRange}
            onChange={(e) => setDateRange(e.target.value)}
            className="ak-input !w-auto text-sm"
            aria-label="Date range filter"
          >
            <option>Last 7 days</option>
            <option>Last 30 days</option>
            <option>Last 90 days</option>
          </select>
          <select
            value={districtFilter}
            onChange={(e) => setDistrictFilter(e.target.value)}
            className="ak-input !w-auto text-sm"
            aria-label="District filter"
          >
            <option value="All">All Districts</option>
            <option value="Chh. Sambhajinagar">Chh. Sambhajinagar</option>
            <option value="Nashik">Nashik</option>
            <option value="Pune">Pune</option>
          </select>
        </div>
      </div>

      {/* KPI cards */}
      <div className="grid sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <KpiCard
          label="Approved Workers"
          value={approvedCount}
          hint={`${scopedWorkers.length} total records`}
          icon={<HardHat className="w-5 h-5 text-ak-primary" />}
        />
        <KpiCard
          label="Customers"
          value={customers.length}
          hint={dateRange}
          icon={<Users className="w-5 h-5 text-ak-primary" />}
        />
        <KpiCard
          label="Pending Approvals"
          value={pendingCount}
          hint="Target: 24 working hrs"
          icon={<ClipboardCheck className="w-5 h-5 text-ak-warning" />}
        />
        <KpiCard
          label="Call Taps / Open Reports"
          value={`${totalCallTaps} / ${openComplaints}`}
          hint="Taps, not connected calls"
          icon={<PhoneCall className="w-5 h-5 text-ak-success" />}
        />
      </div>

      {/* District trend chart */}
      <div className="ak-card p-6 space-y-4">
        <div className="flex items-center justify-between gap-2 flex-wrap">
          <div className="flex items-center gap-2">
            <BarChart3 className="w-5 h-5 text-ak-primary" />
            <h2 className="text-lg font-bold">District Trend: Workers &amp; Contact Taps</h2>
          </div>
          <span className="text-xs text-ak-text-secondary">{dateRange}</span>
        </div>

        <div className="space-y-4">
          {trendRows.map((row) => (
            <div key={row.district} className="space-y-1.5">
              <div className="flex justify-between text-sm font-medium">
                <span>{row.district}</span>
                <span className="text-ak-text-secondary">
                  {row.workers} workers · {row.calls} contact taps
                </span>
              </div>
              <div className="w-full h-6 bg-ak-muted rounded-full overflow-hidden flex">
                <div
                  className="bg-ak-primary h-full rounded-full transition-all"
                  style={{ width: `${Math.round((row.calls / maxCalls) * 100)}%` }}
                />
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* Quick actions */}
      <div className="grid sm:grid-cols-2 gap-4">
        <Link href="/admin/approvals" className="ak-card p-5 hover:border-ak-primary transition">
          <div className="font-bold text-lg text-ak-primary-dark">
            Review Approval Queue ({pendingCount} pending)
          </div>
          <p className="text-sm text-ak-text-secondary mt-1">
            Inspect masked ID documents, check duplicate warnings, and approve or request changes.
          </p>
        </Link>
        <Link href="/admin/complaints" className="ak-card p-5 hover:border-ak-primary transition">
          <div className="font-bold text-lg text-ak-primary-dark">
            Open Complaint Queue ({openComplaints} active)
          </div>
          <p className="text-sm text-ak-text-secondary mt-1">
            Assign tickets, add internal notes, escalate safety/privacy issues within 4 hours.
          </p>
        </Link>
      </div>
    </div>
  );
}

function KpiCard({
  label,
  value,
  hint,
  icon,
}: {
  label: string;
  value: number | string;
  hint: string;
  icon: React.ReactNode;
}) {
  return (
    <div className="ak-card p-5 space-y-2">
      <div className="flex items-center justify-between">
        <span className="text-sm font-medium text-ak-text-secondary">{label}</span>
        {icon}
      </div>
      <div className="text-3xl font-bold text-ak-text">{value}</div>
      <div className="text-xs text-ak-text-secondary">{hint}</div>
    </div>
  );
}
