"use client";

import { useEffect, useState } from "react";
import { fetchApiData } from "@/lib/apiFetch";
import { Card, Skel } from "@/components/dash";
import { TrendChart } from "@/components/Charts";

const hours = (v) => `${Number(v).toLocaleString("en-PH", { maximumFractionDigits: 1 })} h`;

/**
 * "Hours rendered" for the last eight weeks, as a trend line. `prefix` is the role whose /charts endpoint to read
 * (coordinator, dean or supervisor); the server decides whose interns are counted.
 */
export default function HoursTrendCard({ prefix }) {
  const [points, setPoints] = useState(null); // null while loading

  useEffect(() => {
    let live = true;
    fetchApiData(prefix, "charts")
      .then((d) => live && setPoints((d.hours_trend ?? []).map((p) => ({ label: p.label, value: p.hours }))))
      .catch(() => live && setPoints([]));
    return () => {
      live = false;
    };
  }, [prefix]);

  const total = (points ?? []).reduce((n, p) => n + p.value, 0);

  return (
    <Card title="Hours rendered" help="Approved hours per week, last 8 weeks.">
      {points === null ? (
        <Skel height={200} />
      ) : points.length === 0 ? (
        <p className="dash-empty">The chart could not be loaded right now.</p>
      ) : (
        <>
          <TrendChart points={points} format={hours} ariaLabel="Approved hours rendered per week over the last 8 weeks" />
          <dl className="mt-4 grid grid-cols-3 gap-3 border-t border-slate-200 pt-4">
            {[
              ["Total, 8 weeks", hours(total)],
              ["Weekly average", hours(total / points.length)],
              ["Best week", hours(Math.max(...points.map((p) => p.value)))],
            ].map(([label, value]) => (
              <div key={label} className="min-w-0">
                <dt className="text-xs text-slate-500">{label}</dt>
                <dd className="mt-0.5 truncate text-base font-semibold text-slate-900">{value}</dd>
              </div>
            ))}
          </dl>
        </>
      )}
    </Card>
  );
}
