"use client";

import { useEffect, useState } from "react";
import { apiFetch } from "@/lib/apiFetch";
import { fetchSupervisorData } from "@/lib/supervisorApi";
import NavIcon from "@/components/NavIcon";
import { Banner } from "@/components/ui";
import { Btn, FormField, Input, Page, PageHeader } from "@/components/dash/page";
import { cleanNumber } from "@/lib/inputRules";

const OPTIONS = [
  {
    value: "single",
    title: "One time in and one time out",
    entries: "2 entries a day",
    text: "Interns time in once when they arrive and time out once when they leave. Best when interns work straight through the day.",
    example: [["Time in", "8:00 AM"], ["Time out", "5:00 PM"]],
  },
  {
    value: "split",
    title: "Morning and afternoon",
    entries: "4 entries a day",
    text: "Interns time in and out in the morning, then again in the afternoon, so the lunch break is not counted.",
    example: [["Morning in", "8:00 AM"], ["Morning out", "12:00 PM"], ["Afternoon in", "1:00 PM"], ["Afternoon out", "5:00 PM"]],
  },
];

function hoursOf(schedule) {
  return {
    work_start: schedule?.work_start ?? "",
    work_end: schedule?.work_end ?? "",
    late_grace_minutes: String(schedule?.late_grace_minutes ?? 10),
  };
}

export default function AttendanceSettings() {
  const [company, setCompany] = useState(null);
  const [saved, setSaved] = useState(null); // what the server has
  const [choice, setChoice] = useState(null); // what is selected on screen
  const [hours, setHours] = useState({ work_start: "", work_end: "", late_grace_minutes: "10" }); // the working hours on screen
  const [savedHours, setSavedHours] = useState(null); // the working hours the server has
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");
  const [notice, setNotice] = useState("");

  useEffect(() => {
    fetchSupervisorData("attendance-settings")
      .then((r) => {
        setCompany(r.company);
        setSaved(r.attendance_mode);
        setChoice(r.attendance_mode);
        const h = hoursOf(r.schedule);
        setHours(h);
        setSavedHours(h);
      })
      .catch((e) => setError(e.message))
      .finally(() => setLoading(false));
  }, []);

  async function save() {
    setSaving(true);
    setError("");
    setNotice("");
    try {
      const res = await apiFetch("/api/supervisor/attendance-settings", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          attendance_mode: choice,
          work_start: hours.work_start || null,
          work_end: hours.work_end || null,
          late_grace_minutes: hours.late_grace_minutes === "" ? null : Number(hours.late_grace_minutes),
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok || !data.success) throw new Error(data.message || "Could not save the setting. Please try again.");
      setSaved(data.attendance_mode);
      const h = hoursOf(data.schedule);
      setHours(h);
      setSavedHours(h);
      setNotice("Saved. The interns of your company were told about the change.");
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  }

  const hoursChanged = savedHours && JSON.stringify(hours) !== JSON.stringify(savedHours);
  const hoursIncomplete = !!hours.work_start !== !!hours.work_end;
  const hoursBackwards = !!hours.work_start && !!hours.work_end && hours.work_end <= hours.work_start;
  const changed = (choice !== saved || hoursChanged) && !hoursIncomplete && !hoursBackwards;

  return (
    <Page>
      <PageHeader
        title="Attendance format"
        sentence={<>Choose how the interns of {company ? <strong className="font-semibold text-slate-800">{company.name}</strong> : "your company"} record attendance.</>}
      />

      {error && <Banner tone="red">{error}</Banner>}
      {notice && <Banner tone="green">{notice}</Banner>}

      {loading ? (
        <p className="dash-card text-center text-sm text-slate-500">Loading…</p>
      ) : (
        <>
          <div role="radiogroup" aria-label="Attendance format" className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            {OPTIONS.map((o) => {
              const on = choice === o.value;
              return (
                <button
                  key={o.value}
                  type="button"
                  role="radio"
                  aria-checked={on}
                  onClick={() => setChoice(o.value)}
                  className={`flex min-w-0 flex-col justify-start rounded-3xl border p-5 text-left transition ${on ? "border-blue-500 bg-blue-50 ring-1 ring-blue-500" : "border-slate-200 bg-white hover:border-slate-300"}`}
                >
                  <div className="flex items-start justify-between gap-3">
                    <p className="text-base font-semibold text-slate-900">{o.title}</p>
                    <span className={`mt-0.5 grid h-5 w-5 shrink-0 place-items-center rounded-full border-2 ${on ? "border-blue-600 bg-blue-600" : "border-slate-300"}`}>
                      {on && <span className="h-2 w-2 rounded-full bg-white" />}
                    </span>
                  </div>
                  <p className="mt-1 text-xs font-semibold text-blue-700">{o.entries}</p>
                  <p className="mt-2 text-sm text-slate-600">{o.text}</p>
                  <ul className="mt-4 space-y-1 rounded-xl bg-slate-50 p-3 text-sm">
                    {o.example.map(([label, time]) => (
                      <li key={label} className="flex justify-between gap-3 text-slate-700">
                        <span>{label}</span>
                        <span className="font-semibold text-slate-900">{time}</span>
                      </li>
                    ))}
                  </ul>
                  {saved === o.value && (
                    <p className="mt-3 inline-flex items-center gap-1 text-xs font-semibold text-emerald-700">
                      <NavIcon name="check" size={14} /> Currently used
                    </p>
                  )}
                </button>
              );
            })}
          </div>

          <section className="dash-card space-y-4" aria-labelledby="work-hours-title">
            <div>
              <h2 id="work-hours-title" className="text-base font-semibold text-slate-900">Working hours and late</h2>
              <p className="mt-1 text-sm text-slate-600">
                Set the hours of {company?.name ?? "your company"}. A time in later than the start time plus the grace period is marked <strong className="font-semibold">Late</strong> for you, the coordinator and the Dean.
                The end time is also the cutoff: interns can no longer time in after it, and a time in that was never closed is timed out at it. The grace period below is also the extra time allowed after the end time.
                The same hours are used to work out each intern&apos;s expected end date. Leave both times empty if you do not want these rules.
              </p>
            </div>
            <div className="grid grid-cols-1 gap-4 sm:grid-cols-3">
              <FormField label="Start time">
                <Input type="time" value={hours.work_start} onChange={(e) => setHours((h) => ({ ...h, work_start: e.target.value }))} />
              </FormField>
              <FormField label="End time">
                <Input type="time" value={hours.work_end} onChange={(e) => setHours((h) => ({ ...h, work_end: e.target.value }))} />
              </FormField>
              <FormField label="Grace period (minutes)" hint="Minutes of leeway after the start (before Late) and after the end (last time in, auto time out).">
                <Input type="text" inputMode="numeric" autoComplete="off" value={hours.late_grace_minutes} onChange={(e) => setHours((h) => ({ ...h, late_grace_minutes: cleanNumber(e.target.value, { maxDigits: 3 }) }))} />
              </FormField>
            </div>
            {hoursIncomplete && <p className="k-note is-warn" role="alert">Set both the start time and the end time.</p>}
            {hoursBackwards && <p className="k-note is-warn" role="alert">The end time must be after the start time.</p>}
            {(hours.work_start || hours.work_end) && (
              <button type="button" className="text-sm font-semibold text-blue-700 hover:underline" onClick={() => setHours((h) => ({ ...h, work_start: "", work_end: "" }))}>
                Clear the working hours
              </button>
            )}
          </section>

          <div className="dash-note">
            This applies to every intern of {company?.name ?? "your company"} and to all of its supervisors. A day that already started keeps the format it began
            with, so nobody is stopped halfway.
          </div>

          <div className="flex justify-end">
            <Btn variant="primary" onClick={save} disabled={!changed || saving} className="max-sm:w-full">
              {saving ? "Saving…" : "Save setting"}
            </Btn>
          </div>
        </>
      )}
    </Page>
  );
}
