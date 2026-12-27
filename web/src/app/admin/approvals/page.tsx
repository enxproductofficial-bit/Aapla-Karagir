"use client";

import { useState } from "react";
import { AlertTriangle, Eye, CheckCircle2, XCircle, MessageSquareWarning } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { canViewDocuments, formatMobileForRole } from "@/lib/rbac";

export default function ApprovalsPage() {
  const { workers, role, updateWorkerStatus, logDocumentView } = useAdmin();
  const queue = workers.filter(
    (w) => w.status === "pending" || w.status === "changes_requested"
  );
  const [selectedId, setSelectedId] = useState<string>(queue[0]?.id ?? "");
  const [reason, setReason] = useState("");
  const [actionError, setActionError] = useState<string | null>(null);
  const [viewedDoc, setViewedDoc] = useState<string | null>(null);
  const [toast, setToast] = useState<string | null>(null);

  const selected = queue.find((w) => w.id === selectedId) ?? queue[0];

  if (!canViewDocuments(role)) {
    return (
      <div className="ak-card p-6 text-ak-error font-medium">
        Access denied: Approval queue &amp; worker documents are not available for Support Executive.
      </div>
    );
  }

  const handleDecision = (
    decision: "approved_l1" | "approved_l2" | "changes_requested" | "rejected"
  ) => {
    if (!selected) return;
    if ((decision === "changes_requested" || decision === "rejected") && !reason.trim()) {
      setActionError("A reason is mandatory to reject or request changes (FR-016, TC-012).");
      return;
    }
    setActionError(null);
    if (decision === "approved_l1") {
      updateWorkerStatus(selected.id, "approved", "Approved Level 1 (phone & profile checked)", 1);
      setToast(`${selected.name} approved at Level 1. Audit log & mock SMS recorded.`);
    } else if (decision === "approved_l2") {
      updateWorkerStatus(selected.id, "approved", "Approved Level 2 (ID document checked)", 2);
      setToast(`${selected.name} approved at Level 2. Audit log & mock SMS recorded.`);
    } else {
      updateWorkerStatus(selected.id, decision, reason.trim());
      setToast(`Marked ${decision.replace("_", " ")} with reason.`);
    }
    setReason("");
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">Registration Approval Queue</h1>
        <p className="text-sm text-ak-text-secondary">
          Target SLA: 24 working hours. Every document view &amp; decision is logged immutably.
        </p>
      </div>

      {toast && (
        <div className="p-3 rounded-card bg-ak-success-tint text-ak-success text-sm font-medium border border-ak-success/30">
          {toast}
        </div>
      )}

      {queue.length === 0 ? (
        <div className="ak-card p-8 text-center text-ak-text-secondary">
          All caught up! No pending or changes-requested worker applications.
        </div>
      ) : (
        <div className="grid lg:grid-cols-3 gap-6">
          {/* Queue list */}
          <div className="space-y-3">
            {queue.map((w) => (
              <button
                key={w.id}
                type="button"
                onClick={() => {
                  setSelectedId(w.id);
                  setViewedDoc(null);
                  setActionError(null);
                }}
                className={`w-full text-left ak-card p-4 transition ${
                  selected?.id === w.id ? "border-ak-primary ring-2 ring-ak-primary/20" : ""
                }`}
              >
                <div className="flex items-start justify-between gap-2">
                  <div className="font-bold">{w.name}</div>
                  <span
                    className={`px-2 py-0.5 rounded-full text-xs font-semibold ${
                      w.status === "pending"
                        ? "bg-ak-warning-tint text-ak-warning"
                        : "bg-ak-accent-tint text-ak-text"
                    }`}
                  >
                    {w.status === "pending" ? "Pending" : "Changes req."}
                  </span>
                </div>
                <div className="text-sm text-ak-text-secondary mt-1">
                  {w.category} · {w.village}, {w.district}
                </div>
                {w.duplicateWarning && (
                  <div className="mt-2 inline-flex items-center gap-1 text-xs font-semibold text-ak-error">
                    <AlertTriangle className="w-3.5 h-3.5" />
                    <span>Possible duplicate</span>
                  </div>
                )}
              </button>
            ))}
          </div>

          {/* Detail & decision pane */}
          {selected && (
            <div className="lg:col-span-2 ak-card p-6 space-y-5">
              <div className="flex items-start justify-between gap-4 flex-wrap">
                <div>
                  <h2 className="text-xl font-bold">{selected.name}</h2>
                  <p className="text-sm text-ak-text-secondary">
                    {formatMobileForRole(selected.mobile, role)} · Submitted {selected.submittedAt}
                  </p>
                </div>
                <span className="px-3 py-1 rounded-full bg-ak-primary-tint text-ak-primary-dark text-xs font-semibold">
                  {selected.subcategories.join(", ")}
                </span>
              </div>

              {selected.duplicateWarning && (
                <div className="p-4 rounded-card bg-ak-error-tint border border-ak-error/40 flex gap-3 items-start">
                  <AlertTriangle className="w-5 h-5 text-ak-error shrink-0 mt-0.5" />
                  <div className="text-sm">
                    <div className="font-bold text-ak-error">Duplicate warning</div>
                    <div>{selected.duplicateWarning}</div>
                  </div>
                </div>
              )}

              <div className="grid sm:grid-cols-2 gap-3 text-sm bg-ak-muted rounded-card p-4">
                <div><strong>Location:</strong> {selected.village}, {selected.taluka}, {selected.district} ({selected.pincode})</div>
                <div><strong>Experience:</strong> {selected.experienceYears} years</div>
                <div><strong>Visiting charge:</strong> {selected.visitingCharge === 0 ? "Free" : `₹${selected.visitingCharge}`}</div>
                <div><strong>Consents:</strong> Call ({selected.callConsent ? "Yes" : "No"}) · WhatsApp ({selected.whatsappConsent ? "Yes" : "No"})</div>
              </div>

              {/* Document viewer */}
              <div className="space-y-2">
                <div className="font-semibold text-sm">
                  Private Documents (5-min signed link · access logged per SEC-007)
                </div>
                <div className="flex flex-wrap gap-2">
                  {selected.documents.map((doc) => (
                    <button
                      key={doc.name}
                      type="button"
                      onClick={() => {
                        setViewedDoc(doc.name);
                        logDocumentView(selected.id, doc.name);
                      }}
                      className="ak-btn-secondary text-sm !min-h-[48px] !py-1.5"
                    >
                      <Eye className="w-4 h-4" />
                      <span>{doc.name}</span>
                    </button>
                  ))}
                </div>
                {viewedDoc && (
                  <div className="p-6 rounded-card border-2 border-dashed border-ak-border bg-ak-bg text-center space-y-1">
                    <div className="font-semibold text-ak-primary-dark">
                      Viewing: {viewedDoc}
                    </div>
                    <div className="text-xs text-ak-text-secondary">
                      Mock private preview · Signed URL expires in 04:58 · Access recorded in Audit Logs.
                      (Remember: masked Aadhaar only — never full 12 digits.)
                    </div>
                  </div>
                )}
              </div>

              {/* Reason + actions */}
              <div className="space-y-3 border-t border-ak-border pt-4">
                <label className="block text-sm font-semibold">
                  Decision reason (required for Reject or Request Changes)
                </label>
                <textarea
                  rows={2}
                  value={reason}
                  onChange={(e) => {
                    setReason(e.target.value);
                    if (actionError) setActionError(null);
                  }}
                  placeholder="e.g. Profile photo is unclear — please upload a brighter face photo."
                  className="ak-input"
                />
                {actionError && (
                  <div className="text-sm text-ak-error font-medium">{actionError}</div>
                )}
                <div className="flex flex-wrap gap-2">
                  <button
                    type="button"
                    onClick={() => handleDecision("approved_l1")}
                    className="ak-btn-primary text-sm"
                  >
                    <CheckCircle2 className="w-4 h-4" />
                    <span>Approve (Level 1)</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDecision("approved_l2")}
                    className="ak-btn-accent text-sm"
                  >
                    <CheckCircle2 className="w-4 h-4" />
                    <span>Approve (Level 2 ID)</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDecision("changes_requested")}
                    className="ak-btn-secondary text-sm"
                  >
                    <MessageSquareWarning className="w-4 h-4" />
                    <span>Request Changes</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDecision("rejected")}
                    className="ak-btn-danger text-sm"
                  >
                    <XCircle className="w-4 h-4" />
                    <span>Reject</span>
                  </button>
                </div>
              </div>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
