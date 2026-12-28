// grep-gate.js - PreToolUse (Grep): refuse a Grep tool call whose path is the whole home, the whole ~/.claude,
//   or ~/.claude/projects (the conversation logs). Same rule as turn-mark.js on the first machine (frame 1045),
//   cut out alone for the second machine (frame 1166), because turn-mark.js exits early when machine-role is second.
//   Naming one file, or a lower folder (for example ~/.claude/skills), passes. A Grep with no path passes.
//   If this gate itself breaks, it lets the call through (exit 0, no output).
'use strict';
const fs = require('fs');
function go(j) {
  try {
    if (String(j.tool_name || '') !== 'Grep') return;
    const ti = j.tool_input || {};
    const home = String(process.env.TM_HOME || require('os').homedir()).replace(/\\/g, '/').replace(/\/+$/, '').toLowerCase();
    const norm = p => String(p || '').replace(/\\/g, '/').replace(/^~(?=\/|$)/, home).replace(/^\/([a-z])\//i, (m, d) => d + ':/').replace(/\/+$/, '').toLowerCase();
    const p = norm(ti.path || '');
    const proj = home + '/.claude/projects';
    const inProj = p && (p === proj || p.startsWith(proj + '/')) && !(() => { try { return fs.statSync(p).isFile(); } catch (e) { return false; } })();
    if (p && (p === home + '/.claude' || p === home || inProj)) {
      const where = p === home ? 'the whole home folder' : inProj ? '~/.claude/projects' : 'the whole ~/.claude';
      process.stdout.write(JSON.stringify({ hookSpecificOutput: { hookEventName: 'PreToolUse', permissionDecision: 'deny', permissionDecisionReason: '[wide Grep, frame 1045] A Grep over ' + where + ' walks the conversation logs (projects/) and times out after about 20 seconds. Name a lower folder (for example ~/.claude/skills) or one file as path and try again.' } }));
    }
  } catch (e) { /* never block on our own error */ }
}
let buf = '', done = false;
const fin = () => { if (done) return; done = true; let j = {}; try { j = JSON.parse(buf.replace(/^\uFEFF/, '')); } catch (e) { } go(j); process.exit(0); };
const tm = setTimeout(fin, 1500);
process.stdin.on('data', d => { buf += d; });
process.stdin.on('end', () => { clearTimeout(tm); fin(); });
process.stdin.on('error', () => { clearTimeout(tm); fin(); });
