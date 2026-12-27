"use client";

import { useState } from "react";
import { Lock } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";

export default function AuditLogsPage() {
  const { auditLogs, role } = useAdmin();
  const [query, setQuery] = useState("");

  if (role !== "SA" && role !== "AD") {
    return (
      <div className="ak-card p-6 text-ak-error font-medium">
        Access denied: Audit Logs are restricted to Super Admin and Admin (SRS 9.2).
      </div>
    );
  }

  const q = query.trim().toLowerCase();
  const visible = auditLogs.filter(
    (log) =>
      !q ||
      log.actor.toLowerCase().includes(q) ||
      log.action.toLowerCase().includes(q) ||
      log.entity.toLowerCase().includes(q) ||
      log.summary.toLowerCase().includes(q)
  );

  return (
    <div className="space-y-6">
      <div className="flex items-start justify-between gap-4 flex-wrap">
        <div>
          <h1 className="text-2xl font-bold text-ak-primary-dark">Audit Logs</h1>
          <p className="text-sm text-ak-text-secondary">
            Append-only immutable trail. Nobody — including Super Admin — can edit or delete entries (FR-093).
          </p>
        </div>
        <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-ak-primary-tint text-ak-primary-dark text-xs font-semibold">
          <Lock className="w-3.5 h-3.5" />
          Read-only · Retained ≥ 1 year
        </span>
      </div>

      <input
        value={query}
        onChange={(e) => setQuery(e.target.value)}
        placeholder="Filter by actor, action, entity, or summary…"
        className="ak-input max-w-md"
      />

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">Timestamp (IST)</th>
              <th className="p-3 font-semibold">Actor</th>
              <th className="p-3 font-semibold">Role</th>
              <th className="p-3 font-semibold">Action</th>
              <th className="p-3 font-semibold">Entity</th>
              <th className="p-3 font-semibold">Summary</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {visible.map((log) => (
              <tr key={log.id} className="hover:bg-ak-bg">
                <td className="p-3 font-mono text-xs whitespace-nowrap">{log.timestamp}</td>
                <td className="p-3">{log.actor}</td>
                <td className="p-3 font-semibold">{log.role}</td>
                <td className="p-3 font-mono text-xs text-ak-primary-dark">{log.action}</td>
                <td className="p-3 text-xs">{log.entity} ({log.entityId})</td>
                <td className="p-3">{log.summary}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}
