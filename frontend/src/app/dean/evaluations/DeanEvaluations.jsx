"use client";

import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import { fetchApiData } from "@/lib/apiFetch";
import EvaluationView from "@/components/EvaluationView";
import Pagination from "@/components/Pagination";
import { EmptyState, ErrorNote, SkeletonList } from "@/components/ui";
import { FilterBar, Page, PageHeader, SearchField, Section } from "@/components/dash/page";
import { inputProps } from "@/lib/inputRules";

/** The completed evaluations of the school's interns, read-only. The supervisors write them; the Dean only reads. */
export default function DeanEvaluations() {
  const [evaluations, setEvaluations] = useState([]);
  const [meta, setMeta] = useState({ total: 0, last_page: 1 });
  const [page, setPage] = useState(1);
  const [search, setSearch] = useState("");
  const [debouncedSearch, setDebouncedSearch] = useState("");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const requestRef = useRef(0);

  useEffect(() => {
    const t = setTimeout(() => {
      setDebouncedSearch(search.trim());
      setPage(1);
      setLoading(true);
    }, 300);
    return () => clearTimeout(t);
  }, [search]);

  function load(nextPage = page) {
    const params = new URLSearchParams({ page: String(nextPage) });
    if (debouncedSearch) params.set("search", debouncedSearch);
    const request = ++requestRef.current; // a slower, older answer must not replace a newer one
    fetchApiData("dean", `evaluations?${params}`)
      .then((r) => {
        if (request !== requestRef.current) return;
        setEvaluations(r.evaluations ?? []);
        setMeta({ total: r.total ?? 0, last_page: r.last_page ?? 1 });
        setError("");
        setLoading(false);
      })
      .catch((e) => {
        if (request !== requestRef.current) return;
        setError(e.message);
        setLoading(false);
      });
  }

  useEffect(() => {
    load(page);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [page, debouncedSearch]);

  return (
    <Page>
      <PageHeader title="Evaluations" sentence="The completed evaluations of your school's interns. They are written by the supervisors; you can read them here." />

      {(meta.total > 0 || debouncedSearch) && (
        <FilterBar>
          <SearchField
            {...inputProps("search")}
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search by intern name…"
            aria-label="Search evaluations by intern name"
          />
        </FilterBar>
      )}

      {error && <ErrorNote onRetry={() => load(page)}>{error}</ErrorNote>}

      {loading && evaluations.length === 0 ? (
        <section className="dash-card"><SkeletonList rows={2} height="h-20" /></section>
      ) : evaluations.length === 0 && !debouncedSearch ? (
        <section className="dash-card"><EmptyState icon="evaluations" title="No evaluations yet." text="They appear here once a supervisor submits an intern's evaluation." /></section>
      ) : evaluations.length === 0 ? (
        <section className="dash-card"><p className="py-6 text-center text-sm text-slate-500">No evaluations match your search.</p></section>
      ) : (
        <div className="space-y-4">
          {evaluations.map((e) => (
            <Section
              key={e.id}
              title={e.intern_name}
              action={e.deployment_id ? <Link href={`/dean/interns/${e.deployment_id}?tab=evaluations`} className="text-sm font-semibold text-blue-700 hover:underline">Open intern</Link> : null}
            >
              <EvaluationView evaluation={e} />
            </Section>
          ))}
          <Pagination page={page} totalPages={meta.last_page} total={meta.total} loading={loading} onPageChange={(next) => { setLoading(true); setPage(next); }} />
        </div>
      )}
    </Page>
  );
}
