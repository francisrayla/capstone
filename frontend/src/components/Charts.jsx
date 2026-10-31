"use client";

import { useId } from "react";
import Link from "next/link";

/*
 * Small SVG charts for the dashboards (no chart library): a trend line, a bar chart, a donut and a bar list.
 * Colours come from the global palette (--ui-*), so light, dark and glass all follow. Every chart has a text
 * alternative and a plain-words summary line, and works without hover (touch) because the numbers are also
 * printed, not only drawn.
 */

const TONE = {
  accent: "var(--ui-accent)",
  ok: "var(--ui-ok-bar)",
  warn: "var(--ui-warn-bar)",
  risk: "var(--ui-risk-bar)",
  info: "var(--ui-info-bar)",
  muted: "var(--ui-mute-bar)",
};

/** A "nice" top for an axis: 12 -> 12, 87 -> 100, 0 -> 1. */
function niceMax(max) {
  if (!(max > 0)) return 1;
  const pow = 10 ** Math.floor(Math.log10(max));
  const n = max / pow;
  const step = n <= 1 ? 1 : n <= 2 ? 2 : n <= 5 ? 5 : 10;
  return step * pow;
}

const compact = (n) => (Math.abs(n) >= 1000 ? `${(n / 1000).toFixed(n >= 10000 ? 0 : 1).replace(/\.0$/, "")}k` : `${Math.round(n * 10) / 10}`);

/**
 * A line with a soft area under it. points: [{ label, value }]. `format` writes a value for the summary and tooltips.
 */
export function TrendChart({ points, format = (v) => String(v), height = 170, tone = "accent", ariaLabel }) {
  const uid = useId().replace(/:/g, "");
  const W = 600;
  const padL = 36;
  const padR = 10;
  const padT = 12;
  const padB = 26;
  const values = points.map((p) => Number(p.value) || 0);
  const top = niceMax(Math.max(...values, 0));
  const innerW = W - padL - padR;
  const innerH = height - padT - padB;
  const x = (i) => padL + (points.length <= 1 ? innerW / 2 : (i / (points.length - 1)) * innerW);
  const y = (v) => padT + innerH - (v / top) * innerH;
  const line = values.map((v, i) => `${i === 0 ? "M" : "L"}${x(i).toFixed(1)} ${y(v).toFixed(1)}`).join(" ");
  const area = `${line} L${x(values.length - 1).toFixed(1)} ${padT + innerH} L${x(0).toFixed(1)} ${padT + innerH} Z`;
  const color = TONE[tone] ?? TONE.accent;
  const peak = values.indexOf(Math.max(...values));
  const ticks = [0, 0.5, 1].map((f) => f * top);
  const last = values.at(-1) ?? 0;
  const before = values.at(-2);

  return (
    <div>
      <svg viewBox={`0 0 ${W} ${height}`} role="img" aria-label={ariaLabel} className="block h-auto w-full">
        <defs>
          <linearGradient id={`g${uid}`} x1="0" y1="0" x2="0" y2="1">
            <stop offset="0%" stopColor={color} stopOpacity="0.38" />
            <stop offset="100%" stopColor={color} stopOpacity="0" />
          </linearGradient>
        </defs>
        {ticks.map((t) => (
          <g key={t}>
            <line x1={padL} x2={W - padR} y1={y(t)} y2={y(t)} stroke="var(--ui-line)" strokeDasharray={t === 0 ? undefined : "3 5"} />
            <text x={padL - 8} y={y(t) + 4} textAnchor="end" fontSize="11" fill="var(--ui-faint)">{compact(t)}</text>
          </g>
        ))}
        <path d={area} fill={`url(#g${uid})`} />
        <path d={line} fill="none" stroke={color} strokeWidth="2.5" strokeLinejoin="round" strokeLinecap="round" />
        {values.map((v, i) => (
          <circle key={i} cx={x(i)} cy={y(v)} r={i === values.length - 1 || i === peak ? 4.5 : 3} fill="var(--ui-surface)" stroke={color} strokeWidth="2">
            <title>{`${points[i].label}: ${format(v)}`}</title>
          </circle>
        ))}
        {points.map((p, i) =>
          i % Math.ceil(points.length / 6) === 0 || i === points.length - 1 ? (
            <text key={i} x={x(i)} y={height - 6} textAnchor="middle" fontSize="11" fill="var(--ui-faint)">{p.label}</text>
          ) : null
        )}
      </svg>
      <p className="mt-1 text-sm text-slate-600">
        {Math.max(...values, 0) === 0 ? (
          "Nothing recorded in this period yet."
        ) : (
          <>
            This week <strong className="text-slate-900">{format(last)}</strong>
            {before != null && (
              <>
                {" "}
                ({last === before ? "same as last week" : `${last > before ? "up" : "down"} ${format(Math.abs(last - before))} from last week`})
              </>
            )}
            . Best week: <strong className="text-slate-900">{points[peak].label}</strong> ({format(values[peak])}).
          </>
        )}
      </p>
    </div>
  );
}

/** Vertical bars, one per period. points: [{ label, value }]. */
export function BarChart({ points, format = (v) => String(v), height = 170, tone = "accent", ariaLabel }) {
  const uid = useId().replace(/:/g, "");
  const W = 600;
  const padL = 40;
  const padR = 8;
  const padT = 12;
  const padB = 26;
  const values = points.map((p) => Number(p.value) || 0);
  const top = niceMax(Math.max(...values, 0));
  const innerW = W - padL - padR;
  const innerH = height - padT - padB;
  const slot = innerW / points.length;
  const bw = Math.min(46, slot * 0.58);
  const color = TONE[tone] ?? TONE.accent;

  return (
    <svg viewBox={`0 0 ${W} ${height}`} role="img" aria-label={ariaLabel} className="block h-auto w-full">
      <defs>
        <linearGradient id={`b${uid}`} x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={color} stopOpacity="1" />
          <stop offset="100%" stopColor={color} stopOpacity="0.45" />
        </linearGradient>
      </defs>
      {[0, 0.5, 1].map((f) => {
        const yy = padT + innerH - f * innerH;
        return (
          <g key={f}>
            <line x1={padL} x2={W - padR} y1={yy} y2={yy} stroke="var(--ui-line)" strokeDasharray={f === 0 ? undefined : "3 5"} />
            <text x={padL - 8} y={yy + 4} textAnchor="end" fontSize="11" fill="var(--ui-faint)">{compact(f * top)}</text>
          </g>
        );
      })}
      {values.map((v, i) => {
        const h = Math.max(v > 0 ? 3 : 0, (v / top) * innerH);
        const bx = padL + slot * i + (slot - bw) / 2;
        return (
          <g key={i}>
            <rect x={bx} y={padT + innerH - h} width={bw} height={h} rx="6" fill={`url(#b${uid})`}>
              <title>{`${points[i].label}: ${format(v)}`}</title>
            </rect>
            <text x={bx + bw / 2} y={height - 6} textAnchor="middle" fontSize="11" fill="var(--ui-faint)">{points[i].label}</text>
          </g>
        );
      })}
    </svg>
  );
}

/**
 * A ring split into parts with the total in the middle and a legend with the counts.
 * segments: [{ key, label, value, tone, href? }]
 */
export function DonutChart({ segments, centerValue, centerLabel, size = 148, ariaLabel }) {
  const total = segments.reduce((n, s) => n + (Number(s.value) || 0), 0);
  const stroke = 18;
  const r = (size - stroke) / 2;
  const c = 2 * Math.PI * r;
  const gap = total > 0 && segments.filter((s) => s.value > 0).length > 1 ? 3 : 0;
  let offset = 0;

  return (
    <div className="flex flex-wrap items-center gap-x-6 gap-y-4">
      <span className="relative inline-grid shrink-0 place-items-center" style={{ width: size, height: size }}>
        <svg width={size} height={size} viewBox={`0 0 ${size} ${size}`} className="-rotate-90" role="img" aria-label={ariaLabel}>
          <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke="var(--ui-track)" strokeWidth={stroke} />
          {total > 0 &&
            segments.map((s) => {
              const len = (s.value / total) * c;
              const dash = Math.max(0, len - gap);
              const el = s.value > 0 ? (
                <circle
                  key={s.key}
                  cx={size / 2}
                  cy={size / 2}
                  r={r}
                  fill="none"
                  stroke={TONE[s.tone] ?? TONE.accent}
                  strokeWidth={stroke}
                  strokeDasharray={`${dash} ${c - dash}`}
                  strokeDashoffset={-offset}
                  strokeLinecap="butt"
                >
                  <title>{`${s.label}: ${s.value}`}</title>
                </circle>
              ) : null;
              offset += len;
              return el;
            })}
        </svg>
        <span className="absolute text-center leading-tight">
          <span className="block text-2xl font-semibold text-slate-900">{centerValue ?? total}</span>
          {centerLabel && <span className="block text-xs text-slate-500">{centerLabel}</span>}
        </span>
      </span>
      <ul className="min-w-0 max-w-sm flex-1 space-y-1.5 text-sm">
        {segments.map((s) => {
          const row = (
            <>
              <span className="h-2.5 w-2.5 shrink-0 rounded-full" style={{ background: TONE[s.tone] ?? TONE.accent }} aria-hidden="true" />
              <span className="min-w-0 flex-1 text-slate-700">{s.label}</span>
              <span className="font-semibold text-slate-900">{s.value}</span>
              {total > 0 && <span className="w-10 text-right text-xs text-slate-500">{Math.round((s.value / total) * 100)}%</span>}
            </>
          );
          return (
            <li key={s.key}>
              {s.href ? (
                <Link href={s.href} className="flex items-center gap-2 rounded-lg px-1 py-0.5 hover:bg-slate-100">{row}</Link>
              ) : (
                <span className="flex items-center gap-2 px-1 py-0.5">{row}</span>
              )}
            </li>
          );
        })}
      </ul>
    </div>
  );
}

/** Horizontal bars with the name and the value on one line each. rows: [{ key, label, value, note? }]. */
export function BarList({ rows, format = (v) => String(v), tone = "accent" }) {
  const max = Math.max(...rows.map((r) => Number(r.value) || 0), 0);
  return (
    <ul className="space-y-3">
      {rows.map((r) => (
        <li key={r.key}>
          <div className="flex items-baseline justify-between gap-3 text-sm">
            <span className="min-w-0 truncate text-slate-700">{r.label}</span>
            <span className="shrink-0 font-semibold text-slate-900">{format(r.value)}</span>
          </div>
          <div className="dash-bar is-thick" role="presentation">
            <span style={{ width: `${max > 0 ? ((Number(r.value) || 0) / max) * 100 : 0}%`, background: TONE[tone] ?? TONE.accent }} />
          </div>
          {r.note && <p className="mt-0.5 text-xs text-slate-500">{r.note}</p>}
        </li>
      ))}
    </ul>
  );
}
