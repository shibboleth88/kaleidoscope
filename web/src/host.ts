/**
 * Where the editor is, when another site holds it (a GRAFT: the tetrahedron, `docs/GRAFTS.md` there). On its own the
 * editor has no host and nothing here does anything. Framed by a page that says `hello` (protocol `graft/1`), Escape
 * at the top — out of every place and back at the split — steps out to the host (`leave`).
 *
 * The same seam as quest's `web/host.ts` and unravel's `atlas/src/host.ts`, the same messages.
 */
const PROTOCOL = 'graft/1';
const framed = window.parent !== window;
let hosted = false;

const post = (m: Record<string, unknown>) => window.parent.postMessage({ protocol: PROTOCOL, ...m }, '*');

/** True once a host has said hello. */
export const embedded = () => hosted;

/** Out of the editor, upward: only a host has somewhere to go. */
export const leave = () => void (hosted && post({ type: 'leave' }));

/** Follow a link out, to a host place (`path`) or a page (`url`). */
export const travel = (to: { path: string } | { url: string }) => void (hosted && post({ type: 'travel', ...to }));

if (framed) {
  addEventListener('message', (e: MessageEvent) => {
    if (e.source !== window.parent) return;
    const m = e.data;
    if (m && typeof m === 'object' && m.type === 'hello' && m.protocol === PROTOCOL) hosted = true;
  });
  post({ type: 'ready' });
}
