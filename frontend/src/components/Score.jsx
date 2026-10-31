"use client";

import { Bar } from "@/components/dash";

/*
 * How a score or rating is drawn everywhere (evaluations, task ratings, dashboards): the same colours mean the same
 * thing on every screen. Colours come from the global status palette, so light, dark and glass all follow.
 *
 *   >= 85 %  Excellent (green)     >= 70 %  Good (blue)     >= 50 %  Fair (amber)     below  Needs work (red)
 */

export function scoreTier(value, max = 100) {
  const pct = max > 0 ? (Number(value) / Number(max)) * 100 : 0;
  if (pct >= 85) return { label: "Excellent", tone: "ok", pct };
  if (pct >= 70) return { label: "Good", tone: "info", pct };
  if (pct >= 50) return { label: "Fair", tone: "warn", pct };
  return { label: "Needs work", tone: "risk", pct };
}

const FILL = { ok: "var(--ui-ok-bar)", info: "var(--ui-info-bar)", warn: "var(--ui-warn-bar)", risk: "var(--ui-risk-bar)" };
const INK = { ok: "var(--ui-ok)", info: "var(--ui-info)", warn: "var(--ui-warn)", risk: "var(--ui-risk)" };

/** A round gauge with the score in the middle. `max` defaults to 100; `label` writes the tier word under it. */
export function ScoreRing({ value, max = 100, size = 64, label = false }) {
  const tier = scoreTier(value, max);
  const stroke = Math.max(5, Math.round(size / 10));
  const r = (size - stroke) / 2;
  const c = 2 * Math.PI * r;
  const filled = (Math.min(100, Math.max(0, tier.pct)) / 100) * c;
  const shown = Number.isInteger(Number(value)) ? Number(value) : Number(value).toFixed(1);

  return (
    <span className="inline-flex flex-col items-center gap-1" role="img" aria-label={`Score ${shown} out of ${max}, ${tier.label}`}>
      <span className="score-ring relative inline-grid place-items-center" style={{ width: size, height: size, "--ring": FILL[tier.tone] }}>
        <svg width={size} height={size} viewBox={`0 0 ${size} ${size}`} className="-rotate-90" aria-hidden="true">
          <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke="var(--ui-track)" strokeWidth={stroke} />
          <circle
            cx={size / 2}
            cy={size / 2}
            r={r}
            fill="none"
            stroke={FILL[tier.tone]}
            strokeWidth={stroke}
            strokeLinecap="round"
            strokeDasharray={`${filled} ${c}`}
          />
        </svg>
        <span className="absolute font-semibold leading-none text-slate-900" style={{ fontSize: Math.max(11, Math.round(size / 3.2)) }}>{shown}</span>
      </span>
      {label && <span className="text-xs font-semibold" style={{ color: INK[tier.tone] }}>{tier.label}</span>}
    </span>
  );
}

/** One line of a rubric: the name, a bar filled to the score, and "n/max" in the tier's colour. */
export function ScoreBar({ label, value, max }) {
  const tier = scoreTier(value, max);
  return (
    <div>
      <div className="flex items-baseline justify-between gap-3 text-sm">
        <span className="min-w-0 text-slate-700">{label}</span>
        <span className="shrink-0 font-semibold" style={{ color: INK[tier.tone] }}>{Number(value)}/{Number(max)}</span>
      </div>
      <Bar pct={tier.pct} tone={tier.tone} size="thin" label={`${label}: ${Number(value)} out of ${Number(max)}`} />
    </div>
  );
}

/** A 1..max rating as a row of little steps (a task rating out of 10). */
export function RatingSteps({ value, max = 10 }) {
  const tier = scoreTier(value, max);
  return (
    <span className="flex min-w-0 flex-1 gap-1" role="img" aria-label={`Rating ${value} out of ${max}, ${tier.label}`}>
      {Array.from({ length: max }, (_, i) => (
        <span
          key={i}
          className="h-2.5 min-w-0 flex-1 rounded-full"
          style={{ background: i < Number(value) ? FILL[tier.tone] : "var(--ui-track)" }}
        />
      ))}
    </span>
  );
}
