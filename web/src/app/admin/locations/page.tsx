"use client";

import { useState } from "react";
import { Upload, CheckCircle2 } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";

export default function LocationsPage() {
  const { locations, role, approveLocationRequest, importMockLocations } = useAdmin();
  const [toast, setToast] = useState<string | null>(null);
  const canEdit = role === "SA" || role === "AD" || role === "RA";

  return (
    <div className="space-y-6">
      <div className="flex items-end justify-between gap-4 flex-wrap">
        <div>
          <h1 className="text-2xl font-bold text-ak-primary-dark">Locations Master (LGD)</h1>
          <p className="text-sm text-ak-text-secondary">
            State → District → Taluka → Village &amp; PIN mappings with missing-village approvals.
          </p>
        </div>
        {canEdit && (
          <button
            type="button"
            onClick={() => {
              importMockLocations();
              setToast("Mock LGD CSV import triggered and logged in Audit Logs.");
            }}
            className="ak-btn-secondary text-sm"
          >
            <Upload className="w-4 h-4" />
            <span>Import LGD CSV (demo)</span>
          </button>
        )}
      </div>

      {toast && (
        <div className="p-3 rounded-card bg-ak-success-tint text-ak-success text-sm font-medium">
          {toast}
        </div>
      )}

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">LGD Code</th>
              <th className="p-3 font-semibold">Village / City</th>
              <th className="p-3 font-semibold">Taluka</th>
              <th className="p-3 font-semibold">District</th>
              <th className="p-3 font-semibold">PIN</th>
              <th className="p-3 font-semibold">Status</th>
              <th className="p-3 font-semibold">Action</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {locations.map((loc) => (
              <tr key={loc.id} className="hover:bg-ak-bg">
                <td className="p-3 font-mono text-xs">
                  {loc.lgdCode === 0 ? "Pending" : loc.lgdCode}
                </td>
                <td className="p-3 font-semibold">{loc.village}</td>
                <td className="p-3">{loc.taluka}</td>
                <td className="p-3">{loc.district}</td>
                <td className="p-3 font-mono">{loc.pincode}</td>
                <td className="p-3">
                  {loc.pendingRequest ? (
                    <span className="px-2.5 py-1 rounded-full text-xs font-semibold bg-ak-warning-tint text-ak-warning">
                      Requested
                    </span>
                  ) : (
                    <span className="px-2.5 py-1 rounded-full text-xs font-semibold bg-ak-success-tint text-ak-success">
                      Active
                    </span>
                  )}
                </td>
                <td className="p-3">
                  {loc.pendingRequest && canEdit ? (
                    <button
                      type="button"
                      onClick={() => {
                        approveLocationRequest(loc.id);
                        setToast(`Approved "${loc.village}" and logged in Audit Logs.`);
                      }}
                      className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg bg-ak-primary text-white text-xs font-semibold"
                    >
                      <CheckCircle2 className="w-3.5 h-3.5" />
                      Approve
                    </button>
                  ) : (
                    <span className="text-xs text-ak-text-secondary">—</span>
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
