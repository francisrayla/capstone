"use client";

import { useAttention } from "@/lib/useAttention";
import AttentionQueue from "@/components/AttentionQueue";

/**
 * The "To do" list at the top of every role's dashboard: what needs the signed-in person's action, worked out
 * live by the server (GET /api/notifications/attention). It is not part of the notification bell any more.
 */
export default function DashboardTodo() {
  const { items, loading } = useAttention();

  return <AttentionQueue title="To do" items={items} loading={loading} />;
}
