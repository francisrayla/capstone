"use client";

import { useEffect, useState } from "react";
import { fetchCoordinatorData } from "@/lib/coordinatorApi";
import { apiFetch } from "@/lib/apiFetch";
import NavIcon from "@/components/NavIcon";
import { Page, PageHeader, Section } from "@/components/dash/page";

const VIEWERS = ["Supervisor", "Coordinator", "Dean"];

const CHOICES = [
  {
    value: true,
    title: "Supervisor and intern",
    text: "The intern can read their own evaluation and score, and gets an alert when it is submitted or updated.",
    internSees: true,
  },
  {
    value: false,
    title: "Supervisor only",
    text: "The evaluation stays private. The intern sees no evaluation, no score and no alert about it.",
    internSees: false,
  },
];

function Who({ label, yes }) {
  return (
    <li className={`flex items-center gap-1.5 text-sm ${yes ? "text-slate-800" : "text-slate-500"}`}>
      <span
        aria-hidden="true"
        className={`grid h-5 w-5 shrink-0 place-items-center rounded-full ${yes ? "bg-emerald-100 text-emerald-700" : "bg-slate-100 text-slate-500"}`}
      >
        <NavIcon name={yes ? "check" : "close"} size={12} />
      </span>
      <span>
        {label}
        <span className="sr-only">{yes ? " can see evaluations" : " cannot see evaluations"}</span>
      </span>
    </li>
  );
}

/** Coordinator setting: may interns read their own evaluation, or only the people who evaluate and monitor? */
export default function EvaluationVisibilityCard() {
  const [visible, setVisible] = useState(null); // null while loading
  const [saving, setSaving] = useState(false);
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");
  const [reloads, setReloads] = useState(0);

  useEffect(() => {
    let live = true;
    fetchCoordinatorData("evaluation-visibility")
      .then((d) => {
        if (!live) return;
        setVisible(Boolean(d.visible_to_intern));
        setError("");
      })
      .catch(() => live && setError("We couldn't load this setting."));
    return () => {
      live = false;
    };
  }, [reloads]);

  async function choose(next) {
    if (saving || visible === null || next === visible) return;
    setSaving(true);
    setError("");
    setMessage("");
    try {
      const res = await apiFetch("/api/coordinator/evaluation-visibility", {
        method: "PATCH",
        headers: { "Content-Type": "application/json", Accept: "application/json" },
        body: JSON.stringify({ visible_to_intern: next }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok || !data.success) throw new Error(data.message || "We couldn't save that. Please try again.");
      setVisible(Boolean(data.visible_to_intern));
      setMessage(data.message);
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <Page size="narrow">
      <PageHeader title="Who can see evaluations" sentence="Choose whether interns can read the evaluation their supervisor gives them." />

      <Section>
        {error && (
          <p className="k-note is-risk mb-4" role="alert">
            <span>{error}</span>
            {visible === null && <button type="button" onClick={() => setReloads((n) => n + 1)}>Try again</button>}
          </p>
        )}

        <div role="radiogroup" aria-label="Who can see evaluations" className="grid gap-3 sm:grid-cols-2">
          {CHOICES.map((c) => {
            const selected = visible === c.value;
            return (
              <button
                key={c.title}
                type="button"
                role="radio"
                aria-checked={selected}
                disabled={saving || visible === null}
                onClick={() => choose(c.value)}
                className={`flex flex-col rounded-xl border p-4 text-left transition disabled:opacity-60 ${
                  selected ? "border-blue-600 bg-blue-50/60 ring-2 ring-blue-600/30" : "border-slate-200 bg-white hover:border-slate-400"
                }`}
              >
                <span className="flex items-center justify-between gap-2">
                  <span className="text-base font-semibold text-slate-900">{c.title}</span>
                  <span
                    aria-hidden="true"
                    className={`grid h-5 w-5 shrink-0 place-items-center rounded-full border ${selected ? "border-blue-600 bg-blue-600 text-white" : "border-slate-300 bg-white"}`}
                  >
                    {selected && <NavIcon name="check" size={12} />}
                  </span>
                </span>
                <span className="mt-1 text-sm text-slate-600">{c.text}</span>
                <span className="mt-3 border-t border-slate-200 pt-3">
                  <span className="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-500">Who can see it</span>
                  <ul className="grid grid-cols-2 gap-y-1.5">
                    {VIEWERS.map((v) => <Who key={v} label={v} yes />)}
                    <Who label="Intern" yes={c.internSees} />
                  </ul>
                </span>
              </button>
            );
          })}
        </div>

        <p className="mt-4 text-sm text-slate-600">
          This applies to every intern of your school, including evaluations that were already given. You can change it any time, and it takes effect right away.
        </p>
        <p className="mt-2 min-h-5 text-sm font-medium text-emerald-700" role="status" aria-live="polite">
          {saving ? "Saving…" : message}
        </p>
      </Section>
    </Page>
  );
}
