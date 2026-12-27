"use client";

import { useState } from "react";
import { useAdmin } from "@/lib/admin-context";
import { formatMobileForRole } from "@/lib/rbac";
import type { ComplaintStatus } from "@/types";

export default function ComplaintsPage() {
  const { complaints, role, actorEmail, updateComplaint } = useAdmin();
  const [selectedId, setSelectedId] = useState(complaints[0]?.id ?? "");
  const [note, setNote] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");

  const filtered = complaints.filter(
    (c) => statusFilter === "all" || c.status === statusFilter
  );
  const selected = filtered.find((c) => c.id === selectedId) ?? filtered[0];

  const handleStatus = (status: ComplaintStatus) => {
    if (!selected) return;
    updateComplaint(selected.id, {
      status,
      note: `Status updated to ${status.replace("_", " ")} by ${actorEmail}.`,
    });
  };

  return (
    <div className="space-y-6">
      <div className="flex items-end justify-between gap-4 flex-wrap">
        <div>
          <h1 className="text-2xl font-bold text-ak-primary-dark">Basic Complaint Queue</h1>
          <p className="text-sm text-ak-text-secondary">
            {role === "CS"
              ? "Support Executive view: mobile numbers are masked for privacy (SRS 9.1)."
              : "Track, assign, note, escalate, and close user reports."}
          </p>
        </div>
        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          className="ak-input !w-auto text-sm"
        >
          <option value="all">All statuses</option>
          <option value="open">Open</option>
          <option value="assigned">Assigned</option>
          <option value="in_progress">In progress</option>
          <option value="waiting_for_user">Waiting for user</option>
          <option value="resolved">Resolved</option>
          <option value="closed">Closed</option>
        </select>
      </div>

      <div className="grid lg:grid-cols-3 gap-6">
        <div className="space-y-3">
          {filtered.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => setSelectedId(c.id)}
              className={`w-full text-left ak-card p-4 transition ${
                selected?.id === c.id ? "border-ak-primary ring-2 ring-ak-primary/20" : ""
              }`}
            >
              <div className="flex items-center justify-between gap-2">
                <span className="font-mono text-xs font-bold text-ak-primary-dark">
                  {c.ticketNo}
                </span>
                <span
                  className={`px-2 py-0.5 rounded-full text-xs font-semibold ${
                    c.priority === "high"
                      ? "bg-ak-error-tint text-ak-error"
                      : "bg-ak-muted text-ak-text-secondary"
                  }`}
                >
                  {c.priority}
                </span>
              </div>
              <div className="font-semibold mt-1 capitalize">
                {c.type.replace("_", " ")} · {c.workerName}
              </div>
              <div className="text-xs text-ak-text-secondary mt-0.5">
                {c.district} · {c.status.replace("_", " ")}
              </div>
            </button>
          ))}
        </div>

        {selected && (
          <div className="lg:col-span-2 ak-card p-6 space-y-5">
            <div className="flex items-start justify-between gap-4 flex-wrap">
              <div>
                <h2 className="text-xl font-bold">{selected.ticketNo}</h2>
                <p className="text-sm text-ak-text-secondary">
                  Raised by <strong>{selected.raisedByName}</strong> (
                  <span className="font-mono">
                    {formatMobileForRole(selected.raisedByMobile, role)}
                  </span>
                  ) · Against {selected.workerName} ({selected.workerCode})
                </p>
              </div>
              <span className="px-3 py-1 rounded-full bg-ak-warning-tint text-ak-warning text-xs font-semibold">
                Due: {selected.dueAt}
              </span>
            </div>

            <div className="p-4 rounded-card bg-ak-muted text-sm space-y-1">
              <div className="font-semibold capitalize">
                Type: {selected.type.replace("_", " ")}
              </div>
              <div>{selected.description}</div>
              <div className="text-xs text-ak-text-secondary pt-1">
                Assigned to: {selected.assignedTo}
              </div>
            </div>

            <div className="space-y-2">
              <div className="font-semibold text-sm">History &amp; Notes</div>
              <ul className="space-y-1.5 text-sm">
                {selected.notes.map((n, i) => (
                  <li key={i} className="p-2.5 rounded-lg bg-ak-bg border border-ak-border">
                    {n}
                  </li>
                ))}
              </ul>
            </div>

            <div className="flex gap-2">
              <input
                value={note}
                onChange={(e) => setNote(e.target.value)}
                placeholder="Add internal resolution note…"
                className="ak-input"
              />
              <button
                type="button"
                disabled={!note.trim()}
                onClick={() => {
                  updateComplaint(selected.id, { note: `${actorEmail}: ${note.trim()}` });
                  setNote("");
                }}
                className="ak-btn-secondary shrink-0"
              >
                Add Note
              </button>
            </div>

            <div className="flex flex-wrap gap-2 border-t border-ak-border pt-4">
              <button
                type="button"
                onClick={() =>
                  updateComplaint(selected.id, {
                    assignedTo: `${actorEmail} (${role})`,
                    status: "assigned",
                    note: `Assigned to ${actorEmail}`,
                  })
                }
                className="ak-btn-secondary text-sm"
              >
                Assign to Me
              </button>
              <button
                type="button"
                onClick={() => handleStatus("in_progress")}
                className="ak-btn-primary text-sm"
              >
                Mark In Progress
              </button>
              <button
                type="button"
                onClick={() => handleStatus("resolved")}
                className="ak-btn-accent text-sm"
              >
                Resolve
              </button>
              <button
                type="button"
                onClick={() => handleStatus("closed")}
                className="ak-btn-danger text-sm"
              >
                Close Ticket
              </button>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
