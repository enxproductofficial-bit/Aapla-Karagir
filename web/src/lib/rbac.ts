import type { AdminRole } from "@/types";

export const ROLE_LABELS: Record<AdminRole, string> = {
  SA: "Super Admin",
  AD: "Admin",
  RA: "Regional Admin",
  CS: "Support Executive",
};

export interface NavItem {
  href: string;
  label: string;
  roles: AdminRole[];
  icon:
    | "dashboard"
    | "approvals"
    | "workers"
    | "customers"
    | "categories"
    | "locations"
    | "complaints"
    | "users"
    | "settings"
    | "audit";
}

/**
 * Role-based menus strictly aligned to SRS Section 9 & Section 12.10 (MVP only).
 * Booking, Ratings, Subscriptions, Advertisements and Revenue menus are hidden.
 */
export const ADMIN_NAV_ITEMS: NavItem[] = [
  { href: "/admin", label: "Dashboard", roles: ["SA", "AD", "RA"], icon: "dashboard" },
  { href: "/admin/approvals", label: "Approval Queue", roles: ["SA", "AD", "RA"], icon: "approvals" },
  { href: "/admin/workers", label: "Workers", roles: ["SA", "AD", "RA", "CS"], icon: "workers" },
  { href: "/admin/customers", label: "Customers", roles: ["SA", "AD", "RA", "CS"], icon: "customers" },
  { href: "/admin/categories", label: "Categories", roles: ["SA", "AD", "RA"], icon: "categories" },
  { href: "/admin/locations", label: "Locations", roles: ["SA", "AD", "RA"], icon: "locations" },
  { href: "/admin/complaints", label: "Complaint Queue", roles: ["SA", "AD", "RA", "CS"], icon: "complaints" },
  { href: "/admin/users", label: "Admin Users", roles: ["SA", "AD"], icon: "users" },
  { href: "/admin/settings", label: "System Settings", roles: ["SA", "AD"], icon: "settings" },
  { href: "/admin/audit-logs", label: "Audit Logs", roles: ["SA", "AD"], icon: "audit" },
];

/**
 * Masks mobile numbers for Support Executive (CS) per SRS 9.1 & 13.3.
 */
export function formatMobileForRole(mobile: string, role: AdminRole): string {
  const digits = mobile.replace(/\D/g, "");
  if (role === "CS" && digits.length >= 10) {
    const last3 = digits.slice(-3);
    const first2 = digits.slice(-10, -8);
    return `+91 ${first2}XXX XX${last3}`;
  }
  if (digits.length === 10) {
    return `+91 ${digits.slice(0, 5)} ${digits.slice(5)}`;
  }
  return mobile;
}

export function canEditWorkers(role: AdminRole): boolean {
  return role === "SA" || role === "AD" || role === "RA";
}

export function canViewDocuments(role: AdminRole): boolean {
  return role === "SA" || role === "AD" || role === "RA";
}

export function canManageCategories(role: AdminRole): boolean {
  return role === "SA" || role === "AD";
}

export function canManageUsersAndSettings(role: AdminRole): boolean {
  return role === "SA";
}
