"use client";

import { useState } from "react";
import Link from "next/link";
import NavIcon from "@/components/NavIcon";
import { Skeleton } from "@/components/ui";
import "@/components/dash/dash.css";

/**
 * THE "To do" list for every role (Dean, coordinator, supervisor, intern, super admin), shown at the top of each
 * dashboard. Items come from GET /api/notifications/attention already counted and linked; this component only draws
 * them, so the look of the list is changed here and nowhere else. Icons are Lucide, mapped by name in
 * components/NavIcon.jsx.
 *
 * items: [{ key, tone: "red" | "amber" | "blue" | "green", title, detail, href, count?, info? }]
 * `info` items need no action (good news or a heads-up); they are listed after the ones that do.
 * Items without an href are drawn as plain (non-clickable) rows.
 */
const TONES = {
  red: { dot: "bg-red-100 text-red-700", bar: "bg-red-500", icon: "alert" },
  amber: { dot: "bg-amber-100 text-amber-700", bar: "bg-amber-400", icon: "bell" },
  blue: { dot: "bg-blue-100 text-blue-700", bar: "bg-blue-400", icon: "info" },
  green: { dot: "bg-emerald-100 text-emerald-700", bar: "bg-emerald-400", icon: "ok" },
};

// A picture that says what the item is about; anything not listed falls back to its tone's icon.
const ICONS = {
  activities: "activities", rejected_activities: "activities",
  attention: "alert", red_flags: "alert", expired: "alert",
  auto_closed: "attendance", clock_in: "attendance", clock_out: "attendance", no_clock_in: "attendance", behind_hours: "attendance",
  companies_no_supervisor: "companies", no_supervisor: "supervisors",
  documents: "documents", missing_documents: "documents", rejected_documents: "documents", document_review: "documents", stale_documents: "documents",
  evaluation: "evaluations", ready_to_evaluate: "evaluations", evaluation_due: "evaluations",
  expiring: "calendar", not_started: "calendar", close_deployment: "calendar",
  finished: "graduation", day_done: "ok", report_ready: "ok", report_items: "file", narrative_template: "file",
  inactive: "users", pending_accounts: "user",
  inquiries: "inquiries", tickets: "support",
  payments: "billing", subscription_ending: "billing", subscription_inactive: "billing", plan_changes: "plans",
  supervisor_invites: "mail", coordinator_invite: "mail", invitation: "mail", stale_invites: "mail",
  coordinator_quiet: "coordinator", no_coordinator: "coordinator",
  tasks_overdue: "tasks", tasks_soon: "tasks", tasks_to_rate: "tasks",
};

// The short button-like word on the right of a row, so people know what happens when they tap it.
const ACTIONS = {
  clock_in: "Clock in", clock_out: "Time out",
  red_flags: "Review", activities: "Review", documents: "Review", document_review: "Review", rejected_activities: "Fix", rejected_documents: "Fix",
  tasks_to_rate: "Rate", tasks_overdue: "Open", tasks_soon: "Open",
  ready_to_evaluate: "Evaluate", evaluation_due: "Evaluate",
  payments: "Verify", inquiries: "Reply", tickets: "Reply",
  missing_documents: "Upload", report_items: "Continue", report_ready: "Open report",
  pending_accounts: "Resend", supervisor_invites: "Resend", coordinator_invite: "Resend", stale_invites: "Resend",
  companies_no_supervisor: "Assign", no_supervisor: "Assign",
};

const VISIBLE = 4;

function Row({ item }) {
  const tone = TONES[item.tone] ?? TONES.blue;
  const icon = ICONS[item.key] ?? tone.icon;
  const action = item.href ? ACTIONS[item.key] ?? "Open" : null;
  const body = (
    <>
      <span aria-hidden="true" className={`absolute inset-y-3 left-0 w-1 rounded-r-full ${tone.bar}`} />
      <span className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-full ${tone.dot}`}>
        <NavIcon name={icon} size={18} />
      </span>
      <span className="min-w-0 flex-1">
        <span className="block text-[15px] font-semibold leading-snug text-slate-900">{item.title}</span>
        {item.detail && <span className="mt-0.5 block text-sm leading-snug text-slate-600">{item.detail}</span>}
      </span>
      {action && (
        <span className="ml-1 inline-flex shrink-0 items-center gap-1 rounded-full bg-slate-100 px-3 py-1.5 text-sm font-semibold text-slate-800 transition group-hover:bg-slate-900 group-hover:text-white max-sm:px-2.5">
          <span className="max-sm:sr-only">{action}</span>
          <NavIcon name="arrow" size={14} />
        </span>
      )}
    </>
  );
  const cls = "group relative flex items-center gap-3.5 px-4 py-3.5 sm:px-5";
  return item.href ? (
    <Link href={item.href} data-count={item.count ?? undefined} className={`${cls} transition hover:bg-slate-50`}>{body}</Link>
  ) : (
    <div data-count={item.count ?? undefined} className={cls}>{body}</div>
  );
}

export default function AttentionQueue({
  title = "To do",
  items,
  loading = false,
  emptyTitle = "You're all caught up",
  emptyText = "Nothing needs you right now. We'll list it here when something does.",
}) {
  const [showAll, setShowAll] = useState(false);
  // Things that need an action first, then the "good to know" ones; the server's order is kept inside each group.
  const list = [...(items ?? [])].sort((a, b) => Number(Boolean(a.info)) - Number(Boolean(b.info)));
  const todo = list.filter((i) => !i.info).length;
  const shown = showAll ? list : list.slice(0, VISIBLE);
  const hidden = list.length - shown.length;

  const summary = loading
    ? "Checking what is waiting for you…"
    : todo > 0
      ? `${todo} ${todo === 1 ? "thing needs" : "things need"} you. Tap one to get started.`
      : list.length > 0
        ? "Nothing needs you right now. Just a few updates."
        : "Nothing is waiting for you.";

  return (
    <section aria-label={title}>
      <div className="mb-3 flex items-center justify-between gap-3">
        <div className="min-w-0">
          <h2 className="text-lg font-semibold text-slate-900">{title}</h2>
          <p className="text-sm text-slate-600">{summary}</p>
        </div>
        {!loading && todo > 0 && (
          <span className="shrink-0 rounded-full bg-red-100 px-3 py-1 text-sm font-semibold text-red-700" aria-label={`${todo} to do`}>{todo}</span>
        )}
      </div>

      {loading ? (
        <div className="grid grid-cols-1 gap-3 lg:grid-cols-2">
          <Skeleton className="h-20" />
          <Skeleton className="h-20" />
        </div>
      ) : list.length === 0 ? (
        <div className="flex items-center gap-4 rounded-2xl bg-emerald-50 px-5 py-5">
          <span className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full bg-emerald-100 text-emerald-700"><NavIcon name="ok" size={24} /></span>
          <div className="min-w-0">
            <p className="text-base font-semibold text-slate-900">{emptyTitle}</p>
            <p className="text-sm text-slate-600">{emptyText}</p>
          </div>
        </div>
      ) : (
        <div className="dash-card is-flush divide-y divide-slate-100 overflow-hidden">
          {shown.map((item) => <Row key={item.key} item={item} />)}
          {(hidden > 0 || showAll) && list.length > VISIBLE && (
            <button
              type="button"
              onClick={() => setShowAll((v) => !v)}
              aria-expanded={showAll}
              className="flex w-full items-center justify-center px-4 py-3 text-sm font-semibold text-blue-700 transition hover:bg-slate-50 max-sm:min-h-[44px]"
            >
              {showAll ? "Show fewer" : `Show ${hidden} more`}
            </button>
          )}
        </div>
      )}
    </section>
  );
}
