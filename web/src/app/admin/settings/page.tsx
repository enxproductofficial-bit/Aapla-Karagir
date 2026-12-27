"use client";

import { useState } from "react";
import { Save } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { canManageUsersAndSettings } from "@/lib/rbac";

export default function SettingsPage() {
  const { settings, role, updateSettings } = useAdmin();
  const canEdit = canManageUsersAndSettings(role);
  const [draft, setDraft] = useState(settings);
  const [saved, setSaved] = useState(false);

  if (role !== "SA" && role !== "AD") {
    return (
      <div className="ak-card p-6 text-ak-error font-medium">
        Access denied: System Settings are restricted to Super Admin and Admin (read-only).
      </div>
    );
  }

  return (
    <div className="space-y-6 max-w-3xl">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">System Settings</h1>
        <p className="text-sm text-ak-text-secondary">
          Configure radius limits, anti-scraping rate limits, languages, and legal notice version.
        </p>
      </div>

      {saved && (
        <div className="p-3 rounded-card bg-ak-success-tint text-ak-success text-sm font-medium">
          Settings saved and recorded in Audit Logs.
        </div>
      )}

      <div className="ak-card p-6 space-y-5">
        <div className="grid sm:grid-cols-3 gap-4">
          <div>
            <label className="block text-sm font-semibold mb-1">Default radius (km)</label>
            <input
              type="number"
              disabled={!canEdit}
              min={1}
              max={50}
              value={draft.defaultRadiusKm}
              onChange={(e) => setDraft({ ...draft, defaultRadiusKm: Number(e.target.value) })}
              className="ak-input"
            />
          </div>
          <div>
            <label className="block text-sm font-semibold mb-1">Max radius (km)</label>
            <input
              type="number"
              disabled={!canEdit}
              min={5}
              max={50}
              value={draft.maxRadiusKm}
              onChange={(e) => setDraft({ ...draft, maxRadiusKm: Number(e.target.value) })}
              className="ak-input"
            />
          </div>
          <div>
            <label className="block text-sm font-semibold mb-1">Daily contact limit</label>
            <input
              type="number"
              disabled={!canEdit}
              min={5}
              max={100}
              value={draft.dailyContactLimit}
              onChange={(e) => setDraft({ ...draft, dailyContactLimit: Number(e.target.value) })}
              className="ak-input"
            />
          </div>
        </div>

        <div>
          <label className="block text-sm font-semibold mb-1">Active privacy notice version</label>
          <input
            disabled={!canEdit}
            value={draft.privacyNoticeVersion}
            onChange={(e) => setDraft({ ...draft, privacyNoticeVersion: e.target.value })}
            className="ak-input"
          />
        </div>

        <div className="space-y-2 border-t border-ak-border pt-4">
          <div className="text-sm font-semibold">Enabled languages</div>
          <div className="flex flex-wrap gap-4 text-sm">
            {(["mr", "hi", "en"] as const).map((lang) => (
              <label key={lang} className="inline-flex items-center gap-2">
                <input
                  type="checkbox"
                  disabled={!canEdit}
                  checked={draft.enabledLanguages[lang]}
                  onChange={(e) =>
                    setDraft({
                      ...draft,
                      enabledLanguages: {
                        ...draft.enabledLanguages,
                        [lang]: e.target.checked,
                      },
                    })
                  }
                  className="w-4 h-4"
                />
                <span>{lang === "mr" ? "Marathi (मराठी)" : lang === "hi" ? "Hindi (हिन्दी)" : "English"}</span>
              </label>
            ))}
          </div>
        </div>

        <div className="space-y-2 border-t border-ak-border pt-4 text-sm">
          <label className="flex items-center gap-2">
            <input
              type="checkbox"
              disabled={!canEdit}
              checked={draft.assistedRegistration}
              onChange={(e) => setDraft({ ...draft, assistedRegistration: e.target.checked })}
              className="w-4 h-4"
            />
            <span>Allow field staff assisted worker drafts (OD-17)</span>
          </label>
          <label className="flex items-center gap-2">
            <input
              type="checkbox"
              disabled={!canEdit}
              checked={draft.maintenanceMode}
              onChange={(e) => setDraft({ ...draft, maintenanceMode: e.target.checked })}
              className="w-4 h-4"
            />
            <span>Maintenance mode</span>
          </label>
        </div>

        {canEdit && (
          <button
            type="button"
            onClick={() => {
              updateSettings(draft);
              setSaved(true);
            }}
            className="ak-btn-primary"
          >
            <Save className="w-4 h-4" />
            <span>Save Settings</span>
          </button>
        )}
      </div>
    </div>
  );
}
