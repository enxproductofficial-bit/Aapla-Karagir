"use client";

import { useState } from "react";
import { Search } from "lucide-react";
import { INITIAL_CATEGORIES } from "@/lib/mock-data";

export default function ServicesPage() {
  const [query, setQuery] = useState("");
  const q = query.trim().toLowerCase();

  const filtered = INITIAL_CATEGORIES.map((cat) => {
    const subs = cat.subcategories.filter(
      (s) =>
        !q ||
        s.nameEn.toLowerCase().includes(q) ||
        s.nameMr.toLowerCase().includes(q) ||
        s.nameHi.toLowerCase().includes(q) ||
        cat.keywords.toLowerCase().includes(q) ||
        cat.nameEn.toLowerCase().includes(q)
    );
    return { ...cat, subcategories: subs };
  }).filter((c) => c.subcategories.length > 0);

  return (
    <div className="max-w-6xl mx-auto px-4 py-10">
      <h1 className="text-3xl font-bold text-ak-primary-dark">
        Services & Subcategories
      </h1>
      <p className="text-ak-text-secondary mt-1">
        Complete Phase 1 (MVP) catalogue from SRS Section 12.2 (6 categories, 35 subcategories).
      </p>

      <div className="mt-6 max-w-lg relative">
        <Search className="w-5 h-5 text-ak-text-secondary absolute left-3.5 top-3.5" />
        <input
          type="text"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Search electrician, light wala, plumber, puncture…"
          className="ak-input pl-11"
        />
      </div>

      <div className="mt-8 grid md:grid-cols-2 gap-6">
        {filtered.length === 0 ? (
          <div className="ak-card p-8 text-center md:col-span-2 text-ak-text-secondary">
            No services matched &ldquo;{query}&rdquo;. Try another keyword.
          </div>
        ) : (
          filtered.map((cat) => (
            <div key={cat.id} className="ak-card p-6">
              <div className="flex items-baseline justify-between gap-2 mb-3">
                <h2 className="text-xl font-bold text-ak-primary-dark">
                  {cat.nameEn}
                </h2>
                <span className="text-sm text-ak-text-secondary">{cat.nameMr}</span>
              </div>
              <ul className="divide-y divide-ak-border">
                {cat.subcategories.map((sub) => (
                  <li key={sub.nameEn} className="py-2.5 flex items-center justify-between gap-3">
                    <span className="font-medium">{sub.nameEn}</span>
                    <span className="text-sm text-ak-text-secondary">
                      {sub.nameMr} · {sub.nameHi}
                    </span>
                  </li>
                ))}
              </ul>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
