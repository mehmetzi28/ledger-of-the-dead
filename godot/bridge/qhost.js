// The rules host for QuickJS: the same job as host.js, without Node. It sets up the same small fake browser as
// tests/load-game.js (keep the two in step), runs the game's script and inside.js in the global scope, and answers one
// JSON command per line on stdin with one JSON line on stdout.
//
//   qjs --std godot/bridge/qhost.js index.html godot/bridge/inside.js     (while developing)
//   lotd-rules                                                           (packed by qpack.js: everything built in)
//
// Timers: the page's setTimeout callbacks run before the next command once they are due, as Node's would have by then.
import * as std from 'std';
import * as os from 'os';

const g = globalThis;
const err = (...a) => { std.err.puts(a.join(' ') + '\n'); std.err.flush(); };
g.console = { log: err, info: err, warn: err, error: err, debug: err };

// ---------- the fake browser (tests/load-game.js)
const store = new Map(), classes = new Set(), listeners = {};
const T0 = Date.now();
g.performance = { now: () => Date.now() - T0 };
let timerId = 0; const timers = new Map();
g.setTimeout = (f, ms, ...a) => { const id = ++timerId; timers.set(id, { at: Date.now() + (+ms || 0), f, a }); return id; };
g.clearTimeout = id => { timers.delete(id); };
function runTimers() {   // due callbacks, oldest first; a callback may add more
  for (let guard = 0; guard < 1000; guard++) {
    let best = null;
    for (const [id, t] of timers) if (t.at <= Date.now() && (!best || t.at < best[1].at)) best = [id, t];
    if (!best) return;
    timers.delete(best[0]);
    try { best[1].f(...best[1].a); } catch (e) { err('timer: ' + e); }
  }
}
const B64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
g.btoa = s => { s = String(s); let o = ''; for (let i = 0; i < s.length; i += 3) {
  const a = s.charCodeAt(i), b = s.charCodeAt(i + 1), c = s.charCodeAt(i + 2);
  if (a > 255 || b > 255 || c > 255) throw new Error('btoa: not Latin-1');
  const n = (a << 16) | ((b || 0) << 8) | (c || 0);
  o += B64[n >> 18 & 63] + B64[n >> 12 & 63] + (i + 1 < s.length ? B64[n >> 6 & 63] : '=') + (i + 2 < s.length ? B64[n & 63] : '='); } return o; };
g.atob = s => { s = String(s).replace(/[\s=]/g, ''); let o = '', bits = 0, n = 0;
  for (const ch of s) { const v = B64.indexOf(ch); if (v < 0) throw new Error('atob: bad character'); n = (n << 6) | v; bits += 6;
    if (bits >= 8) { bits -= 8; o += String.fromCharCode((n >> bits) & 255); } } return o; };
g.navigator = {};
// Node formats numbers and dates the en-US way (it has ICU); QuickJS has no Intl, so do the same here by hand.
Number.prototype.toLocaleString = function () {
  const v = Number(this); if (!isFinite(v)) return isNaN(v) ? 'NaN' : (v < 0 ? '-∞' : '∞');
  const r = Math.round(Math.abs(v) * 1000) / 1000, [i, f] = String(r).split('.');
  return (v < 0 && r ? '-' : '') + i.replace(/\B(?=(\d{3})+(?!\d))/g, ',') + (f ? '.' + f : ''); };
const MON = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
Date.prototype.toLocaleString = function () {   // as Node prints {month:'short',day:'numeric',hour:'2-digit',minute:'2-digit'}
  const h = this.getHours(), p = (n) => String(n).padStart(2, '0');
  return MON[this.getMonth()] + ' ' + this.getDate() + ', ' + p(h % 12 || 12) + ':' + p(this.getMinutes()) + ' ' + (h < 12 ? 'AM' : 'PM'); };
const fold = s => String(s).normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
String.prototype.localeCompare = function (b) {   // close to ICU's default order: letters before case, case before code
  const a = String(this); b = String(b); const x = fold(a), y = fold(b);
  if (x !== y) return x < y ? -1 : 1;
  if (a === b) return 0;
  return a.toLowerCase() === a ? -1 : 1; };
g.localStorage = { getItem: k => store.has(k) ? store.get(k) : null, setItem: (k, v) => { store.set(k, String(v)); }, removeItem: k => { store.delete(k); },
  clear: () => store.clear(), key: i => [...store.keys()][i] ?? null, get length() { return store.size; } };
g.requestAnimationFrame = () => 0; g.matchMedia = () => ({ matches: true });
g.innerWidth = 1200; g.innerHeight = 800; g.devicePixelRatio = 1;
g.addEventListener = (t, f) => { (listeners['w:' + t] = listeners['w:' + t] || []).push(f); };
const app = { innerHTML: '', querySelector: () => null, querySelectorAll: () => [] };
g.document = {
  body: { classList: { toggle: (c, v) => { (v === undefined ? !classes.has(c) : v) ? classes.add(c) : classes.delete(c); }, contains: c => classes.has(c), add: c => classes.add(c), remove: c => classes.delete(c) }, insertAdjacentHTML: () => {} },
  activeElement: null,
  getElementById: id => id === 'app' ? app : id === 'embers' ? {} : null,
  addEventListener: (t, f) => { (listeners[t] = listeners[t] || []).push(f); },
  execCommand: () => false,
};
g.__listeners = listeners;
g.window = g;

// ---------- the game and the bridge
const out = s => { std.out.puts(s + '\n'); std.out.flush(); };
try {
  const E = g.__LOTD_EMBED;   // set by the packed program: the game's script and inside.js, built in
  let game, inside;
  if (E) { game = E.game; inside = E.inside; g.__css = E.css || ''; }
  else {
    const html = std.loadFile(scriptArgs[1] || 'index.html'); if (html == null) throw new Error('index.html not found: ' + scriptArgs[1]);
    const m = html.match(/<script>([\s\S]*)<\/script>/); if (!m) throw new Error('No inline <script> found in index.html');
    g.__css = (html.match(/<style>([\s\S]*?)<\/style>/) || [])[1] || '';
    game = m[1]; inside = std.loadFile(scriptArgs[2] || 'godot/bridge/inside.js');
  }
  std.evalScript(game);
  std.evalScript(inside);
} catch (e) { out(JSON.stringify({ id: 0, ok: false, error: 'The game failed to load: ' + (e && e.stack || e) })); std.exit(1); }
out(JSON.stringify({ id: 0, ok: true, ready: true }));
for (;;) {
  const line = std.in.getline();
  if (line == null) break;
  if (!line.trim()) continue;
  runTimers();
  let cmd, res;
  try { cmd = JSON.parse(line); } catch (e) { out(JSON.stringify({ id: null, ok: false, error: 'Bad JSON' })); continue; }
  if (cmd.cmd === 'quit') { out(JSON.stringify({ id: cmd.id, ok: true })); break; }
  try { res = g.__bridge.handle(cmd); } catch (e) { res = { ok: false, error: String(e && e.stack || e) }; }
  res.id = cmd.id; out(JSON.stringify(res));
}
std.exit(0);
