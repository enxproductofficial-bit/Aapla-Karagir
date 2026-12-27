"use client";

import { useState } from "react";
import { Plus } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { canManageUsersAndSettings, ROLE_LABELS } from "@/lib/rbac";
import type { AdminRole } from "@/types";

export default function AdminUsersPage() {
  const { adminUsers, role, addAdminUser, toggleAdminUserActive } = useAdmin();
  const canEdit = canManageUsersAndSettings(role);
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [newRole, setNewRole] = useState<AdminRole>("RA");
  const [district, setDistrict] = useState("Nashik");

  if (role !== "SA" && role !== "AD") {
    return (
      <div className="ak-card p-6 text-ak-error font-medium">
        Access denied: Admin Users screen is limited to Super Admin and Admin (read-only).
      </div>
    );
  }

  const handleCreate = (e: React.FormEvent) => {
    e.preventDefault();
    if (!name.trim() || !email.includes("@")) return;
    addAdminUser({
      name: name.trim(),
      email: email.trim(),
      role: newRole,
      districts: newRole === "RA" ? [district] : ["All Districts"],
      active: true,
    });
    setName("");
    setEmail("");
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">Admin Users &amp; Roles</h1>
        <p className="text-sm text-ak-text-secondary">
          {canEdit
            ? "Create, disable, and assign roles & districts (Super Admin only)."
            : "Read-only view for Admin role (SRS 9.2)."}
        </p>
      </div>

      {canEdit && (
        <form onSubmit={handleCreate} className="ak-card p-5 grid sm:grid-cols-2 lg:grid-cols-5 gap-3 items-end">
          <div>
            <label className="block text-xs font-semibold mb-1">Full name</label>
            <input value={name} onChange={(e) => setName(e.target.value)} className="ak-input" required />
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">Email</label>
            <input type="email" value={email} onChange={(e) => setEmail(e.target.value)} className="ak-input" required />
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">Role</label>
            <select value={newRole} onChange={(e) => setNewRole(e.target.value as AdminRole)} className="ak-input">
              <option value="AD">Admin</option>
              <option value="RA">Regional Admin</option>
              <option value="CS">Support Executive</option>
            </select>
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">District (if RA)</label>
            <select value={district} onChange={(e) => setDistrict(e.target.value)} className="ak-input">
              <option>Chh. Sambhajinagar</option>
              <option>Nashik</option>
              <option>Pune</option>
            </select>
          </div>
          <button type="submit" className="ak-btn-primary">
            <Plus className="w-4 h-4" />
            <span>Add User</span>
          </button>
        </form>
      )}

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">Name</th>
              <th className="p-3 font-semibold">Email</th>
              <th className="p-3 font-semibold">Role</th>
              <th className="p-3 font-semibold">Scope</th>
              <th className="p-3 font-semibold">Last Login</th>
              <th className="p-3 font-semibold">Status</th>
              <th className="p-3 font-semibold">Action</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {adminUsers.map((u) => (
              <tr key={u.id} className="hover:bg-ak-bg">
                <td className="p-3 font-semibold">{u.name}</td>
                <td className="p-3">{u.email}</td>
                <td className="p-3">{ROLE_LABELS[u.role]}</td>
                <td className="p-3">{u.districts.join(", ")}</td>
                <td className="p-3 text-xs text-ak-text-secondary">{u.lastLogin}</td>
                <td className="p-3">
                  <span
                    className={`px-2.5 py-1 rounded-full text-xs font-semibold ${
                      u.active
                        ? "bg-ak-success-tint text-ak-success"
                        : "bg-ak-error-tint text-ak-error"
                    }`}
                  >
                    {u.active ? "Active" : "Disabled"}
                  </span>
                </td>
                <td className="p-3">
                  {canEdit && u.role !== "SA" ? (
                    <button
                      type="button"
                      onClick={() => toggleAdminUserActive(u.id)}
                      className="px-3 py-1.5 rounded-lg border border-ak-border text-xs font-semibold hover:bg-ak-muted"
                    >
                      {u.active ? "Disable" : "Enable"}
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
