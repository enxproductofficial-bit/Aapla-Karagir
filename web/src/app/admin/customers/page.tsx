"use client";

import { useState } from "react";
import { Search } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { formatMobileForRole } from "@/lib/rbac";

export default function CustomersPage() {
  const { customers, role, updateCustomerStatus } = useAdmin();
  const [query, setQuery] = useState("");
  const canEdit = role === "SA" || role === "AD";

  const visible = customers.filter((c) => {
    const q = query.trim().toLowerCase();
    if (!q) return true;
    return (
      c.name.toLowerCase().includes(q) ||
      c.village.toLowerCase().includes(q) ||
      c.district.toLowerCase().includes(q)
    );
  });

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">Customer Management</h1>
        <p className="text-sm text-ak-text-secondary">
          {role === "CS"
            ? "Support Executive view: mobile numbers masked."
            : "Manage customer records, blocks, and DPDP deletion requests."}
        </p>
      </div>

      <div className="relative max-w-md">
        <Search className="w-4 h-4 text-ak-text-secondary absolute left-3.5 top-4" />
        <input
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Search customer, village, district…"
          className="ak-input pl-10"
        />
      </div>

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">Name</th>
              <th className="p-3 font-semibold">Mobile</th>
              <th className="p-3 font-semibold">Location</th>
              <th className="p-3 font-semibold">Lang</th>
              <th className="p-3 font-semibold">Status</th>
              <th className="p-3 font-semibold">Actions</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {visible.map((c) => (
              <tr key={c.id} className="hover:bg-ak-bg">
                <td className="p-3 font-semibold">{c.name}</td>
                <td className="p-3 font-mono text-xs">
                  {formatMobileForRole(c.mobile, role)}
                </td>
                <td className="p-3">
                  {c.village}, {c.district}
                </td>
                <td className="p-3 uppercase">{c.language}</td>
                <td className="p-3">
                  <span
                    className={`px-2.5 py-1 rounded-full text-xs font-semibold ${
                      c.status === "active"
                        ? "bg-ak-success-tint text-ak-success"
                        : c.status === "deletion_requested"
                          ? "bg-ak-warning-tint text-ak-warning"
                          : "bg-ak-error-tint text-ak-error"
                    }`}
                  >
                    {c.status.replace("_", " ")}
                  </span>
                  {c.deletionDueAt && (
                    <div className="text-xs text-ak-text-secondary mt-0.5">
                      Erase by {c.deletionDueAt}
                    </div>
                  )}
                </td>
                <td className="p-3">
                  {canEdit ? (
                    <button
                      type="button"
                      onClick={() =>
                        updateCustomerStatus(
                          c.id,
                          c.status === "blocked" ? "active" : "blocked"
                        )
                      }
                      className="px-3 py-1.5 rounded-lg border border-ak-border text-xs font-semibold hover:bg-ak-muted"
                    >
                      {c.status === "blocked" ? "Unblock" : "Block"}
                    </button>
                  ) : (
                    <span className="text-xs text-ak-text-secondary">Read only</span>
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
