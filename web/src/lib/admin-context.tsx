"use client";

import React, { createContext, useContext, useState } from "react";
import {
  INITIAL_ADMIN_USERS,
  INITIAL_AUDIT_LOGS,
  INITIAL_CATEGORIES,
  INITIAL_COMPLAINTS,
  INITIAL_CUSTOMERS,
  INITIAL_LOCATIONS,
  INITIAL_SETTINGS,
  INITIAL_WORKERS,
} from "@/lib/mock-data";
import type {
  AdminRole,
  ComplaintStatus,
  MockAdminUser,
  MockAuditLog,
  MockCategory,
  MockComplaint,
  MockCustomer,
  MockLocation,
  MockWorker,
  SystemSettings,
  WorkerStatus,
} from "@/types";

interface AdminContextValue {
  isAuthenticated: boolean;
  role: AdminRole;
  actorEmail: string;
  assignedDistricts: string[];
  login: (email: string, role: AdminRole) => void;
  logout: () => void;
  setRole: (role: AdminRole) => void;
  workers: MockWorker[];
  customers: MockCustomer[];
  categories: MockCategory[];
  locations: MockLocation[];
  complaints: MockComplaint[];
  adminUsers: MockAdminUser[];
  auditLogs: MockAuditLog[];
  settings: SystemSettings;
  updateWorkerStatus: (
    id: string,
    status: WorkerStatus,
    reason?: string,
    verificationLevel?: 0 | 1 | 2
  ) => void;
  logDocumentView: (workerId: string, docName: string) => void;
  updateCustomerStatus: (id: string, status: MockCustomer["status"]) => void;
  toggleCategoryActive: (id: string) => void;
  addCategory: (cat: Omit<MockCategory, "id" | "workerCount" | "subcategories">) => void;
  approveLocationRequest: (id: string) => void;
  importMockLocations: () => void;
  updateComplaint: (
    id: string,
    patch: { status?: ComplaintStatus; assignedTo?: string; note?: string }
  ) => void;
  addAdminUser: (user: Omit<MockAdminUser, "id" | "lastLogin">) => void;
  toggleAdminUserActive: (id: string) => void;
  updateSettings: (next: SystemSettings) => void;
}

const AdminContext = createContext<AdminContextValue | null>(null);

export function AdminProvider({ children }: { children: React.ReactNode }) {
  const [isAuthenticated, setIsAuthenticated] = useState(true);
  const [role, setRoleState] = useState<AdminRole>("SA");
  const [actorEmail, setActorEmail] = useState("rohit@enterprenex.solutions");
  const [workers, setWorkers] = useState<MockWorker[]>(INITIAL_WORKERS);
  const [customers, setCustomers] = useState<MockCustomer[]>(INITIAL_CUSTOMERS);
  const [categories, setCategories] = useState<MockCategory[]>(INITIAL_CATEGORIES);
  const [locations, setLocations] = useState<MockLocation[]>(INITIAL_LOCATIONS);
  const [complaints, setComplaints] = useState<MockComplaint[]>(INITIAL_COMPLAINTS);
  const [adminUsers, setAdminUsers] = useState<MockAdminUser[]>(INITIAL_ADMIN_USERS);
  const [auditLogs, setAuditLogs] = useState<MockAuditLog[]>(INITIAL_AUDIT_LOGS);
  const [settings, setSettings] = useState<SystemSettings>(INITIAL_SETTINGS);

  const assignedDistricts =
    role === "RA" ? ["Chh. Sambhajinagar"] : ["All Districts"];

  const appendLog = (action: string, entity: string, entityId: string, summary: string) => {
    const now = new Date();
    const ts = `${now.toISOString().slice(0, 10)} ${now.toTimeString().slice(0, 5)}`;
    setAuditLogs((prev) => [
      {
        id: `log-${Date.now()}-${Math.floor(Math.random() * 1000)}`,
        timestamp: ts,
        actor: actorEmail,
        role,
        action,
        entity,
        entityId,
        summary,
      },
      ...prev,
    ]);
  };

  const login = (email: string, nextRole: AdminRole) => {
    setActorEmail(email);
    setRoleState(nextRole);
    setIsAuthenticated(true);
    appendLog("admin.login", "admin_user", email, `Signed in with 2FA as ${nextRole}`);
  };

  const logout = () => {
    setIsAuthenticated(false);
  };

  const setRole = (nextRole: AdminRole) => {
    setRoleState(nextRole);
    const matching = INITIAL_ADMIN_USERS.find((u) => u.role === nextRole);
    if (matching) setActorEmail(matching.email);
  };

  const updateWorkerStatus = (
    id: string,
    status: WorkerStatus,
    reason?: string,
    verificationLevel?: 0 | 1 | 2
  ) => {
    setWorkers((prev) =>
      prev.map((w) => {
        if (w.id !== id) return w;
        const code =
          status === "approved" && w.workerCode === "AK-MH-PENDING"
            ? `AK-MH-000${Math.floor(400 + Math.random() * 500)}`
            : w.workerCode;
        return {
          ...w,
          status,
          workerCode: code,
          statusReason: reason ?? w.statusReason,
          verificationLevel: verificationLevel ?? w.verificationLevel,
        };
      })
    );
    appendLog(
      `worker.${status}`,
      "worker",
      id,
      reason ? `${status}: ${reason}` : `Updated status to ${status}`
    );
  };

  const logDocumentView = (workerId: string, docName: string) => {
    appendLog("document.view", "worker_document", workerId, `Viewed ${docName} (5-min link)`);
  };

  const updateCustomerStatus = (id: string, status: MockCustomer["status"]) => {
    setCustomers((prev) => prev.map((c) => (c.id === id ? { ...c, status } : c)));
    appendLog(`customer.${status}`, "customer", id, `Customer status set to ${status}`);
  };

  const toggleCategoryActive = (id: string) => {
    setCategories((prev) =>
      prev.map((c) => (c.id === id ? { ...c, active: !c.active } : c))
    );
    appendLog("category.toggle", "service_category", id, "Toggled category active state");
  };

  const addCategory = (
    cat: Omit<MockCategory, "id" | "workerCount" | "subcategories">
  ) => {
    const id = cat.nameEn.toLowerCase().replace(/[^a-z0-9]+/g, "-");
    setCategories((prev) => [
      ...prev,
      { ...cat, id, workerCount: 0, subcategories: [] },
    ]);
    appendLog("category.create", "service_category", id, `Created category ${cat.nameEn}`);
  };

  const approveLocationRequest = (id: string) => {
    setLocations((prev) =>
      prev.map((l) =>
        l.id === id ? { ...l, active: true, pendingRequest: false, lgdCode: 547999 } : l
      )
    );
    appendLog("location.approve", "village", id, "Approved requested village");
  };

  const importMockLocations = () => {
    appendLog("location.import_csv", "location_master", "batch-lgd", "Imported 3 demo LGD rows");
  };

  const updateComplaint = (
    id: string,
    patch: { status?: ComplaintStatus; assignedTo?: string; note?: string }
  ) => {
    setComplaints((prev) =>
      prev.map((c) => {
        if (c.id !== id) return c;
        return {
          ...c,
          status: patch.status ?? c.status,
          assignedTo: patch.assignedTo ?? c.assignedTo,
          notes: patch.note ? [...c.notes, patch.note] : c.notes,
        };
      })
    );
    appendLog("complaint.update", "complaint", id, patch.note ?? `Updated status to ${patch.status}`);
  };

  const addAdminUser = (user: Omit<MockAdminUser, "id" | "lastLogin">) => {
    const id = `a-${Date.now()}`;
    setAdminUsers((prev) => [...prev, { ...user, id, lastLogin: "Never" }]);
    appendLog("admin_user.create", "admin_user", id, `Created ${user.role} (${user.email})`);
  };

  const toggleAdminUserActive = (id: string) => {
    setAdminUsers((prev) =>
      prev.map((u) => (u.id === id ? { ...u, active: !u.active } : u))
    );
    appendLog("admin_user.toggle", "admin_user", id, "Toggled admin active state");
  };

  const updateSettings = (next: SystemSettings) => {
    setSettings(next);
    appendLog("settings.update", "system_settings", "global", `Updated settings (radius ${next.defaultRadiusKm}-${next.maxRadiusKm} km)`);
  };

  return (
    <AdminContext.Provider
      value={{
        isAuthenticated,
        role,
        actorEmail,
        assignedDistricts,
        login,
        logout,
        setRole,
        workers,
        customers,
        categories,
        locations,
        complaints,
        adminUsers,
        auditLogs,
        settings,
        updateWorkerStatus,
        logDocumentView,
        updateCustomerStatus,
        toggleCategoryActive,
        addCategory,
        approveLocationRequest,
        importMockLocations,
        updateComplaint,
        addAdminUser,
        toggleAdminUserActive,
        updateSettings,
      }}
    >
      {children}
    </AdminContext.Provider>
  );
}

export function useAdmin() {
  const ctx = useContext(AdminContext);
  if (!ctx) throw new Error("useAdmin must be used inside AdminProvider");
  return ctx;
}
