"use client";

import { useState } from "react";
import { Plus, Trash2 } from "lucide-react";
import { useAdmin } from "@/lib/admin-context";
import { canManageCategories } from "@/lib/rbac";

export default function CategoriesPage() {
  const { categories, role, toggleCategoryActive, addCategory } = useAdmin();
  const canEdit = canManageCategories(role);
  const [nameEn, setNameEn] = useState("");
  const [nameMr, setNameMr] = useState("");
  const [nameHi, setNameHi] = useState("");
  const [keywords, setKeywords] = useState("");
  const [notice, setNotice] = useState<string | null>(null);

  const handleAdd = (e: React.FormEvent) => {
    e.preventDefault();
    if (!nameEn.trim() || !nameMr.trim()) {
      setNotice("Both English and Marathi names are required (SRS 12.2).");
      return;
    }
    addCategory({
      nameEn: nameEn.trim(),
      nameMr: nameMr.trim(),
      nameHi: nameHi.trim() || nameMr.trim(),
      keywords: keywords.trim(),
      active: true,
      sortOrder: categories.length + 1,
    });
    setNameEn("");
    setNameMr("");
    setNameHi("");
    setKeywords("");
    setNotice("Category added and logged in Audit Logs.");
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-ak-primary-dark">Service Categories</h1>
        <p className="text-sm text-ak-text-secondary">
          Manage 3-language categories &amp; search keywords without an app update (FR-090).
        </p>
      </div>

      {notice && (
        <div className="p-3 rounded-card bg-ak-warning-tint border border-ak-accent/50 text-sm font-medium">
          {notice}
        </div>
      )}

      {canEdit && (
        <form onSubmit={handleAdd} className="ak-card p-5 grid sm:grid-cols-2 lg:grid-cols-5 gap-3 items-end">
          <div>
            <label className="block text-xs font-semibold mb-1">Name (EN)*</label>
            <input value={nameEn} onChange={(e) => setNameEn(e.target.value)} className="ak-input" placeholder="e.g. Solar Services" />
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">Name (MR)*</label>
            <input value={nameMr} onChange={(e) => setNameMr(e.target.value)} className="ak-input" placeholder="उदा. सौर ऊर्जा सेवा" />
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">Name (HI)</label>
            <input value={nameHi} onChange={(e) => setNameHi(e.target.value)} className="ak-input" placeholder="जैसे सौर सेवाएं" />
          </div>
          <div>
            <label className="block text-xs font-semibold mb-1">Search Keywords</label>
            <input value={keywords} onChange={(e) => setKeywords(e.target.value)} className="ak-input" placeholder="solar, panel" />
          </div>
          <button type="submit" className="ak-btn-primary">
            <Plus className="w-4 h-4" />
            <span>Add Category</span>
          </button>
        </form>
      )}

      <div className="ak-card overflow-x-auto">
        <table className="w-full text-sm text-left">
          <thead className="bg-ak-muted border-b border-ak-border">
            <tr>
              <th className="p-3 font-semibold">Order</th>
              <th className="p-3 font-semibold">Names (EN / MR / HI)</th>
              <th className="p-3 font-semibold">Subcategories</th>
              <th className="p-3 font-semibold">Workers</th>
              <th className="p-3 font-semibold">Status</th>
              <th className="p-3 font-semibold">Actions</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-ak-border">
            {categories.map((cat) => (
              <tr key={cat.id} className="hover:bg-ak-bg">
                <td className="p-3 font-semibold">{cat.sortOrder}</td>
                <td className="p-3">
                  <div className="font-semibold">{cat.nameEn}</div>
                  <div className="text-xs text-ak-text-secondary">
                    {cat.nameMr} · {cat.nameHi}
                  </div>
                  <div className="text-xs text-ak-primary mt-0.5">{cat.keywords}</div>
                </td>
                <td className="p-3">{cat.subcategories.length}</td>
                <td className="p-3">{cat.workerCount}</td>
                <td className="p-3">
                  <span
                    className={`px-2.5 py-1 rounded-full text-xs font-semibold ${
                      cat.active
                        ? "bg-ak-success-tint text-ak-success"
                        : "bg-ak-muted text-ak-text-secondary"
                    }`}
                  >
                    {cat.active ? "Active" : "Inactive"}
                  </span>
                </td>
                <td className="p-3">
                  {canEdit ? (
                    <div className="flex gap-2">
                      <button
                        type="button"
                        onClick={() => toggleCategoryActive(cat.id)}
                        className="px-3 py-1.5 rounded-lg border border-ak-border text-xs font-semibold hover:bg-ak-muted"
                      >
                        {cat.active ? "Deactivate" : "Activate"}
                      </button>
                      <button
                        type="button"
                        onClick={() =>
                          setNotice(
                            cat.workerCount > 0
                              ? `Cannot delete "${cat.nameEn}" — ${cat.workerCount} workers are linked (TC-017). Deactivate it instead.`
                              : `Demo: "${cat.nameEn}" can be safely removed.`
                          )
                        }
                        className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-ak-error/40 text-ak-error text-xs font-semibold hover:bg-ak-error-tint"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                        Delete
                      </button>
                    </div>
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
