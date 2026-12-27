"use client";

import { useState } from "react";
import { Search, Ban, RotateCcw } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { canEditWorkers, formatMobileForRole } from "@/lib/rbac";

export default function WorkersPage() {
  const { workers, role, assignedDistricts, updateWorkerStatus } = useAdmin();
  const [query, setQuery] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");
  const [suspendTarget, setSuspendTarget] = useState<string | null>(null);
  const [reason, setReason] = useState("");

  const visible = workers.filter((w) => {
    if (role === "RA" && !assignedDistricts.includes(w.district)) return false;
    if (statusFilter !== "all" && w.status !== statusFilter) return false;
    const q = query.trim().toLowerCase();
    if (!q) return true;
    return (
      w.name.toLowerCase().includes(q) ||
      w.workerCode.toLowerCase().includes(q) ||
      w.village.toLowerCase().includes(q) ||
      w.category.toLowerCase().includes(q)
    );
  });

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">Worker Management</h1>
        <p className="text-sm text-ak-text-secondary">
          {role === "CS"
            ? "Support Executive view: read-only, mobile numbers masked."
            : role === "RA"
              ? `Regional Admin view: limited to ${assignedDistricts.join(", ")}.`
              : "Search, inspect, suspend, or restore skilled worker profiles."}
        </p>
      </div>

      <div className="flex flex-wrap gap-3">
        <div className="relative flex-1 min-w-[220px]">
          <Search className="w-4 h-4 text-ak-text-secondary absolute left-3.5 top-4" />
          <input
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search name, Worker ID, village, service…"
            className="ak-input pl-10"
          />
        </div>
        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          className="ak-input !w-auto"
        >
          <option value="all">All statuses</option>
          <option value="approved">Approved</option>
          <option value="pending">Pending</option>
          <option value="changes_requested">Changes requested</option>
          <option value="paused">Paused</option>
          <option value="suspended">Suspended</option>
          <option value="rejected">Rejected</option>
        </select>
      </div>

      {suspendTarget && (
        <div className="ak-card p-4 bg-ak-error-tint border-ak-error/40 space-y-3">
          <div className="font-semibold text-ak-error">
            Suspend worker — reason required (FR-019)
          </div>
          <input
            value={reason}
            onChange={(e) => setReason(e.target.value)}
            placeholder="Enter reason for suspension…"
            className="ak-input"
          />
          <div className="flex gap-2">
            <button
              type="button"
              disabled={!reason.trim()}
              onClick={() => {
                updateWorkerStatus(suspendTarget, "suspended", reason.trim());
                setSuspendTarget(null);
                setReason("");
              }}
              className="ak-btn-danger text-sm"
            >
              Confirm Suspend
            </button>
            <button
              type="button"
              onClick={() => setSuspendTarget(null)}
              className="ak-btn-secondary text-sm"
            >
              Cancel
            </button>
          </div>
        </div>
      )}

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">Worker</th>
              <th className="p-3 font-semibold">Mobile</th>
              <th className="p-3 font-semibold">Service &amp; Area</th>
              <th className="p-3 font-semibold">Status</th>
              <th className="p-3 font-semibold">Level</th>
              <th className="p-3 font-semibold">Actions</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {visible.map((w) => (
              <tr key={w.id} className="hover:bg-ak-bg">
                <td className="p-3">
                  <div className="font-semibold">{w.name}</div>
                  <div className="text-xs text-ak-text-secondary">{w.workerCode}</div>
                </td>
                <td className="p-3 font-mono text-xs">
                  {formatMobileForRole(w.mobile, role)}
                </td>
                <td className="p-3">
                  <div>{w.category}</div>
                  <div className="text-xs text-ak-text-secondary">
                    {w.village}, {w.district}
                  </div>
                </td>
                <td className="p-3">
                  <span className="px-2.5 py-1 rounded-full text-xs font-semibold bg-ak-muted">
                    {w.status.replace("_", " ")}
                  </span>
                </td>
                <td className="p-3">L{w.verificationLevel}</td>
                <td className="p-3">
                  {canEditWorkers(role) ? (
                    w.status === "suspended" ? (
                      <button
                        type="button"
                        onClick={() => updateWorkerStatus(w.id, "approved", "Restored by admin")}
                        className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-ak-success text-ak-success text-xs font-semibold hover:bg-ak-success-tint"
                      >
                        <RotateCcw className="w-3.5 h-3.5" />
                        Restore
                      </button>
                    ) : w.status === "approved" || w.status === "paused" ? (
                      <button
                        type="button"
                        onClick={() => setSuspendTarget(w.id)}
                        className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-ak-error text-ak-error text-xs font-semibold hover:bg-ak-error-tint"
                      >
                        <Ban className="w-3.5 h-3.5" />
                        Suspend
                      </button>
                    ) : (
                      <span className="text-xs text-ak-text-secondary">Review in queue</span>
                    )
                  ) : (
                    <span className="text-xs text-ak-text-secondary">View only</span>
                  )}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
