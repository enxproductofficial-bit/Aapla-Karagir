export type AdminRole = "SA" | "AD" | "RA" | "CS";

export type WorkerStatus =
  | "draft"
  | "pending"
  | "changes_requested"
  | "approved"
  | "rejected"
  | "paused"
  | "suspended";

export type ComplaintStatus =
  | "open"
  | "assigned"
  | "in_progress"
  | "waiting_for_user"
  | "resolved"
  | "closed";

export interface MockWorker {
  id: string;
  workerCode: string;
  name: string;
  mobile: string;
  district: string;
  taluka: string;
  village: string;
  pincode: string;
  category: string;
  subcategories: string[];
  experienceYears: number;
  visitingCharge: number;
  status: WorkerStatus;
  verificationLevel: 0 | 1 | 2;
  availability: "available" | "not_available";
  callConsent: boolean;
  whatsappConsent: boolean;
  duplicateWarning?: string;
  documents: { name: string; type: "masked_aadhaar" | "voter_id" | "photo" }[];
  submittedAt: string;
  statusReason?: string;
  profileViews: number;
  callTaps: number;
}

export interface MockCustomer {
  id: string;
  name: string;
  mobile: string;
  district: string;
  village: string;
  language: "mr" | "hi" | "en";
  status: "active" | "blocked" | "deletion_requested";
  joinedAt: string;
  deletionDueAt?: string;
}

export interface MockCategory {
  id: string;
  nameEn: string;
  nameMr: string;
  nameHi: string;
  keywords: string;
  active: boolean;
  sortOrder: number;
  workerCount: number;
  subcategories: { nameEn: string; nameMr: string; nameHi: string }[];
}

export interface MockLocation {
  id: string;
  lgdCode: number;
  state: string;
  district: string;
  taluka: string;
  village: string;
  pincode: string;
  active: boolean;
  pendingRequest?: boolean;
}

export interface MockComplaint {
  id: string;
  ticketNo: string;
  raisedByName: string;
  raisedByMobile: string;
  workerCode: string;
  workerName: string;
  district: string;
  type:
    | "fraud"
    | "misbehaviour"
    | "overcharging"
    | "poor_work"
    | "wrong_profile"
    | "privacy"
    | "other";
  priority: "high" | "normal";
  status: ComplaintStatus;
  assignedTo: string;
  description: string;
  notes: string[];
  createdAt: string;
  dueAt: string;
}

export interface MockAdminUser {
  id: string;
  name: string;
  email: string;
  role: AdminRole;
  districts: string[];
  active: boolean;
  lastLogin: string;
}

export interface MockAuditLog {
  id: string;
  timestamp: string;
  actor: string;
  role: AdminRole;
  action: string;
  entity: string;
  entityId: string;
  summary: string;
}

export interface SystemSettings {
  defaultRadiusKm: number;
  maxRadiusKm: number;
  dailyContactLimit: number;
  enabledLanguages: { mr: boolean; hi: boolean; en: boolean };
  assistedRegistration: boolean;
  maintenanceMode: boolean;
  privacyNoticeVersion: string;
}
