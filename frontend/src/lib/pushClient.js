// Turning push alerts on or off for the device in use. The server holds the keys (backend WebPush); the browser only
// needs the public one. Every function answers quietly (never throws) so a screen can just show the state.
import { apiFetch } from "@/lib/apiFetch";

export function pushSupported() {
  return typeof window !== "undefined" && "serviceWorker" in navigator && "PushManager" in window && "Notification" in window;
}

function keyToUint8(base64Url) {
  const padded = base64Url + "=".repeat((4 - (base64Url.length % 4)) % 4);
  const raw = atob(padded.replace(/-/g, "+").replace(/_/g, "/"));
  return Uint8Array.from(raw, (c) => c.charCodeAt(0));
}

async function registration() {
  return navigator.serviceWorker.ready;
}

/** { supported, serverReady, permission, subscribed } for the buttons and texts. */
export async function getPushState() {
  if (!pushSupported()) return { supported: false, serverReady: false, permission: "unsupported", subscribed: false };
  let serverReady = false;
  try {
    const res = await apiFetch("/api/push");
    serverReady = res.ok && (await res.json()).enabled === true;
  } catch {
    serverReady = false;
  }
  let subscribed = false;
  try {
    subscribed = Boolean(await (await registration()).pushManager.getSubscription());
  } catch {
    subscribed = false;
  }
  return { supported: true, serverReady, permission: Notification.permission, subscribed };
}

/** Ask the browser's permission, subscribe, and tell the server. Returns { ok, message }. */
export async function enablePush() {
  if (!pushSupported()) return { ok: false, message: "This browser cannot show alerts." };
  const permission = Notification.permission === "granted" ? "granted" : await Notification.requestPermission();
  if (permission !== "granted") return { ok: false, message: "Alerts are blocked. Allow notifications for this site in your browser settings, then try again." };
  try {
    const info = await (await apiFetch("/api/push")).json();
    if (!info.enabled || !info.public_key) return { ok: false, message: "Alerts are not set up on the server yet." };
    const reg = await registration();
    const sub =
      (await reg.pushManager.getSubscription()) ??
      (await reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: keyToUint8(info.public_key) }));
    const res = await apiFetch("/api/push/subscribe", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(sub.toJSON()),
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) return { ok: false, message: data.message || "Could not turn on alerts. Please try again." };
    return { ok: true, message: "Alerts are on for this device." };
  } catch {
    return { ok: false, message: "Could not turn on alerts. Please try again." };
  }
}

export async function disablePush() {
  try {
    const sub = await (await registration()).pushManager.getSubscription();
    if (sub) {
      await apiFetch("/api/push/subscribe", {
        method: "DELETE",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ endpoint: sub.endpoint }),
      }).catch(() => {});
      await sub.unsubscribe();
    }
    return { ok: true, message: "Alerts are off for this device." };
  } catch {
    return { ok: false, message: "Could not turn off alerts. Please try again." };
  }
}
