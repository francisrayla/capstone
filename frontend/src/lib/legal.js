// One place for the Terms and Conditions + Privacy Notice version on the
// frontend. Keep it identical to config('internova.terms_version') in
// backend/config/internova.php: the backend stamps THIS version on the account
// when the person agrees. Bump both when the text changes in a way people
// should re-accept.
import { BACKEND_URL } from "@/lib/backendUrl";

export const TERMS_VERSION = "2026-10-15";
export const TERMS_UPDATED_LABEL = "October 15, 2026";

// Shown only if the backend cannot be reached when a legal page is rendered.
export const FALLBACK_SUPPORT_EMAIL = "support@internova.ai";

/**
 * What the public GET /api/legal says: the support email (the Super Admin's `support_email` system setting), the
 * current version, and the Super Admin's own text of each page (null = show the text that ships with the app).
 */
export async function getLegal() {
  try {
    const res = await fetch(`${BACKEND_URL}/api/legal`, {
      headers: { Accept: "application/json" },
      next: { revalidate: 60 },
      signal: AbortSignal.timeout(3000),
    });
    const data = await res.json();
    return { support_email: data.support_email || FALLBACK_SUPPORT_EMAIL, documents: data.documents ?? {} };
  } catch {
    return { support_email: FALLBACK_SUPPORT_EMAIL, documents: {} };
  }
}

/** Contact address on the legal pages. */
export async function getSupportEmail() {
  return (await getLegal()).support_email;
}
