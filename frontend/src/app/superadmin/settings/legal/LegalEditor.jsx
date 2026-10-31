"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { fetchSuperadminData } from "@/lib/superadminApi";
import { apiFetch } from "@/lib/apiFetch";
import { Banner } from "@/components/ui";
import ConfirmDialog from "@/components/ui/ConfirmDialog";
import { Btn, FormField, Page, PageHeader, Section, SkeletonList, Textarea } from "@/components/dash/page";

const EXAMPLE = `# 1. About these terms

Write what the page is about in a short paragraph. Leave a blank line between paragraphs.

# 2. Your account

- Keep your password private.
- Tell us right away if someone else used your account.

# 3. Contact

Questions? Write to the support email shown on this page.
`;

/** The Super Admin writes the Terms and Conditions and the Privacy Notice that /terms and /privacy show. */
export default function LegalEditor() {
  const [docs, setDocs] = useState([]);
  const [slug, setSlug] = useState("terms");
  const [drafts, setDrafts] = useState({});
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [resetOpen, setResetOpen] = useState(false);
  const [error, setError] = useState("");
  const [notice, setNotice] = useState("");

  function load() {
    return fetchSuperadminData("legal")
      .then((r) => {
        const list = r.documents ?? [];
        setDocs(list);
        setDrafts(Object.fromEntries(list.map((d) => [d.slug, d.custom?.content ?? ""])));
      })
      .catch((e) => setError(e.message));
  }

  useEffect(() => {
    load().finally(() => setLoading(false));
  }, []);

  const doc = docs.find((d) => d.slug === slug);
  const draft = drafts[slug] ?? "";
  const saved = doc?.custom?.content ?? "";
  const changed = draft.trim() !== saved.trim();

  async function save() {
    setSaving(true);
    setError("");
    setNotice("");
    try {
      const res = await apiFetch(`/api/superadmin/legal/${slug}`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ content: draft }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok || !data.success) throw new Error((data.errors ? Object.values(data.errors).flat()[0] : null) || data.message || "Could not save the text.");
      setNotice(data.message);
      await load();
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  }

  async function resetToBuiltIn() {
    setResetOpen(false);
    setSaving(true);
    setError("");
    setNotice("");
    try {
      const res = await apiFetch(`/api/superadmin/legal/${slug}`, { method: "DELETE" });
      const data = await res.json().catch(() => ({}));
      if (!res.ok || !data.success) throw new Error(data.message || "Could not go back to the built-in text.");
      setNotice(data.message);
      await load();
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <Page>
      <PageHeader
        title="Terms and Privacy"
        sentence="Write the Terms and Conditions and the Privacy Notice that people agree to when they register or accept an invitation."
      >
        <Btn href={`/${slug}`} target="_blank" sm>Open the public page</Btn>
      </PageHeader>

      {error && <Banner tone="red">{error}</Banner>}
      {notice && <Banner tone="green">{notice}</Banner>}

      {loading ? (
        <section className="dash-card"><SkeletonList rows={3} height="h-16" /></section>
      ) : (
        <>
          <div role="tablist" aria-label="Which page" className="flex gap-2">
            {docs.map((d) => (
              <button
                key={d.slug}
                type="button"
                role="tab"
                aria-selected={slug === d.slug}
                onClick={() => { setSlug(d.slug); setError(""); setNotice(""); }}
                className={`rounded-full border px-4 py-1.5 text-sm font-semibold max-sm:min-h-[44px] ${slug === d.slug ? "border-blue-500 bg-blue-50 text-blue-700" : "border-slate-200 bg-white text-slate-600 hover:border-slate-300"}`}
              >
                {d.title}
              </button>
            ))}
          </div>

          <Section title={doc?.title}>
            <p className="mb-3 text-sm text-slate-600">
              {doc?.custom
                ? <>Your text is live. Version <strong className="font-semibold">{doc.custom.version}</strong>, saved {doc.custom.updated_label}{doc.custom.updated_by ? ` by ${doc.custom.updated_by}` : ""}.</>
                : "Nothing saved yet, so the public page shows the built-in draft that ships with Internova. Write your own below to replace it."}
            </p>
            <FormField label="Text" hint="Start each section with a line like “# 1. Title”. Use a blank line between paragraphs, “- ” for a bullet and **bold** for bold.">
              <Textarea
                value={draft}
                onChange={(e) => setDrafts((d) => ({ ...d, [slug]: e.target.value }))}
                rows={18}
                maxLength={60000}
                className="font-mono text-[0.8125rem]"
                placeholder={EXAMPLE}
              />
            </FormField>
            <div className="mt-3 flex flex-wrap items-center justify-between gap-2">
              <div className="flex flex-wrap gap-2">
                {draft.trim() === "" && <Btn sm onClick={() => setDrafts((d) => ({ ...d, [slug]: EXAMPLE }))}>Insert an example</Btn>}
                {doc?.custom && <Btn sm onClick={() => setResetOpen(true)} disabled={saving}>Use the built-in text again</Btn>}
              </div>
              <Btn variant="primary" onClick={save} disabled={saving || !changed || draft.trim() === ""} className="max-sm:w-full">
                {saving ? "Saving…" : "Save and publish"}
              </Btn>
            </div>
          </Section>

          <div className="dash-note">
            Saving makes a new version number. People who sign up or accept an invitation from then on agree to that version; accounts that already agreed keep the
            version they agreed to. Have the school or a lawyer review the text before you publish it. See the public pages: <Link href="/terms" target="_blank" className="font-semibold text-blue-700 hover:underline">Terms</Link>, <Link href="/privacy" target="_blank" className="font-semibold text-blue-700 hover:underline">Privacy</Link>.
          </div>
        </>
      )}

      <ConfirmDialog
        open={resetOpen}
        title="Use the built-in text again?"
        confirmLabel="Use built-in text"
        onConfirm={resetToBuiltIn}
        onCancel={() => setResetOpen(false)}
      >
        <p>Your saved text is removed and the public page goes back to the draft that ships with Internova.</p>
      </ConfirmDialog>
    </Page>
  );
}
