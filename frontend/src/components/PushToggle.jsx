"use client";

import { useEffect, useState } from "react";
import { Btn, Section } from "@/components/dash/page";
import { disablePush, enablePush, getPushState } from "@/lib/pushClient";

/** "Get alerts on this device": real-time push notifications that arrive even when the app is closed. */
export default function PushToggle() {
  const [state, setState] = useState(null);
  const [busy, setBusy] = useState(false);
  const [notice, setNotice] = useState("");

  useEffect(() => {
    let alive = true;
    getPushState().then((s) => alive && setState(s));
    return () => {
      alive = false;
    };
  }, []);

  // Nothing to offer on a browser without push or a server without keys.
  if (!state || !state.supported || !state.serverReady) return null;

  async function toggle() {
    setBusy(true);
    setNotice("");
    const result = state.subscribed ? await disablePush() : await enablePush();
    setNotice(result.message);
    setState(await getPushState());
    setBusy(false);
  }

  const blocked = state.permission === "denied";

  return (
    <Section title="Alerts on this device" help="Get a notification on your phone or computer the moment something needs you, even when Internova is closed.">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="min-w-0 text-sm text-slate-600">
          {blocked
            ? "Notifications are blocked for this site. Allow them in your browser settings to turn alerts on."
            : state.subscribed
              ? "Alerts are on for this device."
              : "Alerts are off for this device."}
        </p>
        <Btn variant={state.subscribed ? "secondary" : "primary"} onClick={toggle} disabled={busy || blocked} className="max-sm:w-full">
          {busy ? "Please wait…" : state.subscribed ? "Turn off alerts" : "Turn on alerts"}
        </Btn>
      </div>
      {notice && <p className="mt-2 text-sm text-slate-600" role="status">{notice}</p>}
    </Section>
  );
}
