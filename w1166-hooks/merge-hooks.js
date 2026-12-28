// merge-hooks.js - frame 1166: add hook entries from a fragment into settings.json. Adds only; never removes or edits.
//   usage: node merge-hooks.js <settings.json> <hooks-fragment.json> <home>
//   Only the "hooks" key is touched. permissions, auto mode, skillOverrides and every other key are written back as read.
//   A hook counts as already there when an entry under the same event and the same matcher has the same command and args.
//   exit 0 = done (added or nothing to add) / 3 = settings.json could not be read as JSON (nothing written) / 4 = bad fragment
'use strict';
const fs = require('fs');
const [settingsPath, fragPath, homeArg] = process.argv.slice(2);
if (!settingsPath || !fragPath || !homeArg) { console.error('usage: node merge-hooks.js <settings.json> <hooks-fragment.json> <home>'); process.exit(4); }
const home = String(homeArg).replace(/\\/g, '/').replace(/\/+$/, '');
let frag;
try { frag = JSON.parse(fs.readFileSync(fragPath, 'utf8').replace(/^\uFEFF/, '').split('{{HOME}}').join(home)); } catch (e) { console.error('fragment unreadable: ' + e.message); process.exit(4); }
let j = {}, had = false;
if (fs.existsSync(settingsPath)) {
  had = true;
  try { j = JSON.parse(fs.readFileSync(settingsPath, 'utf8').replace(/^\uFEFF/, '')); } catch (e) { console.error('settings.json is not valid JSON, nothing written: ' + e.message); process.exit(3); }
  if (!j || typeof j !== 'object' || Array.isArray(j)) { console.error('settings.json top is not an object, nothing written'); process.exit(3); }
}
const before = JSON.stringify(j);
if (!j.hooks || typeof j.hooks !== 'object' || Array.isArray(j.hooks)) { if (j.hooks !== undefined) { console.error('settings.json "hooks" is not an object, nothing written'); process.exit(3); } j.hooks = {}; }
const sig = h => JSON.stringify([String(h.command || ''), Array.isArray(h.args) ? h.args.map(String) : []]);
const added = [];
for (const ev of Object.keys(frag)) {
  if (!Array.isArray(j.hooks[ev])) { if (j.hooks[ev] !== undefined) { console.error('settings.json hooks.' + ev + ' is not a list, skipped'); continue; } j.hooks[ev] = []; }
  for (const g of frag[ev]) {
    const m = g.matcher === undefined ? undefined : String(g.matcher);
    const same = j.hooks[ev].filter(x => x && (x.matcher === undefined ? undefined : String(x.matcher)) === m);
    for (const h of g.hooks || []) {
      const have = same.some(x => Array.isArray(x.hooks) && x.hooks.some(y => y && sig(y) === sig(h)));
      if (have) { console.log('kept (already there): ' + ev + ' [' + (m || '*') + '] ' + sig(h)); continue; }
      let tgt = same.find(x => Array.isArray(x.hooks));
      if (!tgt) { tgt = m === undefined ? { hooks: [] } : { matcher: m, hooks: [] }; j.hooks[ev].push(tgt); same.push(tgt); }
      tgt.hooks.push(h);
      added.push(ev + ' [' + (m || '*') + '] ' + sig(h));
    }
  }
}
if (JSON.stringify(j) === before) { console.log('added: 0 (nothing new; settings.json not rewritten)'); process.exit(0); }
fs.writeFileSync(settingsPath, JSON.stringify(j, null, 2) + '\n');
console.log((had ? '' : '(settings.json was missing; created) ') + 'added: ' + added.length);
added.forEach(a => console.log('  + ' + a));
process.exit(0);
