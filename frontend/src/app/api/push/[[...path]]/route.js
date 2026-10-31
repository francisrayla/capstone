import { createApiProxy } from "@/lib/serverProxy";

// Everything under /api/push (including the bare path) is forwarded to the backend as-is.
const proxy = createApiProxy("push");
export const GET = proxy.GET;
export const POST = proxy.POST;
export const DELETE = proxy.DELETE;
