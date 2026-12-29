#!/usr/bin/env node
// kakari.js — 枠 1163・1164：一代目と二代目が一つの列から枠を取り、書き物に札を掛ける（下書き・写しの中だけ）。
//   振り分けの係（seesaw-kou.js）は置かない。空いた機械が列の一番上を取って印を付ける。印の付いた枠は、もう一つの機械は決して取らない（先に来た方が取る・ほかの決めは無い）。
//   列の並び：二段。見出しが「印：速さ」で始まる枠（仕組みの枠）が上、ほかは下。段の中は着いた順。
//   書き物の札：直す前に札を掛ける。もう一つの機械の生きた札がある書き物は待つ。札は期限（既定 40 分）で切れる。働いている間は伸ばす。
//   二つとも koushu-state の枝 nidaime の narabi/ に置く（narabi.json＝列・kakari.json＝書き物の札）。
//   書く時は必ず中身の sha を添える（contents API の sha の前提）。ほかの機械が先に書いていれば断られ（409/422）、読み直して次へ進む。
//   列には枠の番号・見出しが仕組みかどうか・着いた順・印だけを書く（見出しや本文の字は書かない＝秘密が載らない）。
//   枠 1173（本人の四つの決まり・印：優先）：
//     ① 印を付けて持つのは今動かしている物だけ（動かしていない物は kaesu で印なしに戻す）。
//     ② toru・toru-na が新しく取るのは、この機械の空きメモリが 1.5GB 以上の時だけ（幾つでも取れる）。未満なら取らず、取りかけの続きを返す。
//     ③ 生きている印＝narabi.json の iki[台].at（toru・toru-na・ima・nobasu のたびにこの台の刻を今に）。
//        取る直前と ima で、もう一台の生きている刻が 一代目 60 分／二代目 30 分 より古ければ、その台の印を外して列に戻す（sha の前提・kiroku と kakari.log に一行）。
//     ④ oseru：押す前に、押す commit の枠に自分の印がまだ付いているかを列で見る。外れていれば終了 5（押さずに捨てて列に戻る）。
//
//   使い方（ME は machine-role.txt から：second→nidaime・ほか→ichidai。KAKARI_ME で上書き）
//     node kakari.js ireru <枠番号> [--sys]        … 列に足す（同じ番号は二度足さない）。--sys＝見出しが「印：速さ」で始まる
//     node kakari.js ireru <枠番号> [--sys|--yuusen|--saiyuusen] … 段を名指しして足す
//     node kakari.js ireru-midashi <枠番号>        … 見出しを標準入力で受け、「印：最優先」「印：優先」「印：速さ」で段を決める（ほかはふつう）
//     node kakari.js ima                           … 回りが一手ごとに呼ぶ：{tomare, tetsudau, aki, jibun, tometa} か {tomare:false, tsuzuki}
//     node kakari.js saisaki <枠番号>              … 最優先の旗を立てる（列にある枠を最優先へ上げる）
//     node kakari.js bubun <枠番号> <部の名…>       … 最優先の枠の下に部を足す
//     node kakari.js toru-bubun <枠番号>           … 部を一つ取る（自分の取りかけがあればそれ）
//     node kakari.js bubun-sumi <枠番号> <部の名>   … 自分の部を済みに
//     node kakari.js saisaki-owari <枠番号>        … 最優先を済みにして旗を下ろす（止めた枠へ戻れる）
//     node kakari.js saiyusen-file                 … 旗を読み、この機械の ~/.claude/saiyusen.txt を揃える（立っていれば番号・下りていれば空）（枠 1166 足し 2）
//     node kakari.js toru                          … 列の一番上を取る（枠 1173：空きメモリ 1.5GB 以上なら取りかけがあっても取る・未満なら取らず取りかけを返す）。出力 JSON（mochi＝自分の取りかけ全部）
//     node kakari.js toru-na <枠番号>              … その枠だけを名指しで取る（二代目が紙を取る時）
//     node kakari.js kaesu <枠番号>                … 自分の取りかけの印を外して列に返す
//     node kakari.js jun                           … 済んでいない枠の番号を並びの順に JSON で出す
//     node kakari.js sumi <枠番号> [--commits a,b] [--answer-file f] [--since 秒] [--repo 道] … 自分の取った枠を済みに（枠 1168 錠ア：押した commit が main に無ければ終了 4 で断る）
//     node kakari.js oshita <枠番号> [同じ引数]     … 錠アだけを見る（列に触らない・断れば終了 4）
//     node kakari.js narabi                        … 列を並びの順に出す
//     node kakari.js fuda <枠番号> <道…>           … 書き物の札を掛ける（全部か無しか）。他の機械の生きた札があれば {matsu} で終了 3
//     node kakari.js fuda-matsu <秒> <枠番号> <道…> … 札が掛かるまで待つ（上限の秒。取れなければ終了 3）
//     node kakari.js nobasu                        … 自分の札の期限を伸ばす
//     node kakari.js hanasu [<道…>]                … 自分の札を外す（道を省けば全部）
//     node kakari.js dare <道…>                    … 札の持ち主を出す
//     node kakari.js mieru <repo>                  … 押す前の関門：押す commit で変わる書き物のうち、もう一つの機械の生きた札がある物（あれば終了 1）
//     node kakari.js oseru [<repo>] [--waku N…]    … 枠 1173 ④：押す枠（--waku・KAKARI_WAKU・押す commit の題の「枠 N」「wN」）に自分の印がまだあるか。外れていれば終了 5
//   試しの作り値：KAKARI_STORE=<置き場の道> で GitHub の代わりに手元の置き場（sha の前提つき）を使う。KAKARI_NOW=<秒> で今の刻。
//     KAKARI_FREE_MB=<MB> で空きメモリ（無ければ os.freemem()）。KAKARI_IKI_MAI_S=<秒> で自分の生きている刻を書き直す最短の間（既定 60）。
'use strict';
const fs = require('fs'), path = require('path'), os = require('os'), cp = require('child_process'), crypto = require('crypto');

const REPO = 'kfsr148-art/koushu-state', BRANCH = 'nidaime';
const P_NARABI = 'narabi/narabi.json', P_KAKARI = 'narabi/kakari.json';
const TTL_MIN = Number(process.env.KAKARI_TTL_MIN) || 40;
const SYS_HEAD = /^\s*印：速さ/;
const nowS = () => Number(process.env.KAKARI_NOW) || Math.floor(Date.now() / 1000);
const sleepMs = ms => { try { Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, ms); } catch (e) { const t = Date.now() + ms; while (Date.now() < t) { } } };

function me() {
  if (process.env.KAKARI_ME) return process.env.KAKARI_ME;
  try { const w = fs.readFileSync(path.join(__dirname, 'machine-role.txt'), 'utf8').trim().split(/\s+/)[0].toLowerCase(); return w === 'second' ? 'nidaime' : 'ichidai'; } catch (e) { return 'ichidai'; }
}

// ---- 置き場：get(p) → {text, sha} | null／put(p, text, sha) → 'ok' | 'butsukatta' | 'dame' ----
function ghStore() {
  const gh = (args, input) => cp.spawnSync('gh', args, { encoding: 'utf8', timeout: 25000, windowsHide: true, input });
  return {
    get(p) {
      const r = gh(['api', 'repos/' + REPO + '/contents/' + p + '?ref=' + BRANCH]);
      if (r.status !== 0) { if (/Not Found|HTTP 404/.test(r.stderr || '')) return null; throw new Error('gh get ' + p + ' 落ちた'); }
      const j = JSON.parse(r.stdout); return { text: Buffer.from(j.content.replace(/\s/g, ''), 'base64').toString('utf8'), sha: j.sha };
    },
    put(p, text, sha) {
      const body = { message: 'narabi ' + p + ' (' + me() + ')', branch: BRANCH, content: Buffer.from(text, 'utf8').toString('base64') };
      if (sha) body.sha = sha;
      const r = gh(['api', '-X', 'PUT', 'repos/' + REPO + '/contents/' + p, '--input', '-'], JSON.stringify(body));
      if (r.status === 0) return 'ok';
      if (/\b409\b|\b422\b|does not match|sha.*wasn't supplied|is at [0-9a-f]+ but expected/i.test((r.stderr || '') + (r.stdout || ''))) return 'butsukatta';
      return 'dame';
    },
  };
}
// 手元の置き場（試し）：書き物ごとに中身の sha を取り、書く時は錠（mkdir）の中で sha を比べる＝contents API と同じ前提
function dirStore(root) {
  const f = p => path.join(root, p), sha = t => crypto.createHash('sha1').update(t).digest('hex');
  const lock = (p, fn) => {
    const l = f(p) + '.lock', end = Date.now() + 10000;
    fs.mkdirSync(path.dirname(l), { recursive: true });
    for (;;) { try { fs.mkdirSync(l); break; } catch (e) { if (Date.now() > end) return 'dame'; sleepMs(5); } }
    try { return fn(); } finally { try { fs.rmdirSync(l); } catch (e) { } }
  };
  return {
    get(p) { try { const t = fs.readFileSync(f(p), 'utf8'); return { text: t, sha: sha(t) }; } catch (e) { return null; } },
    put(p, text, s) {
      return lock(p, () => {
        let cur = null; try { cur = fs.readFileSync(f(p), 'utf8'); } catch (e) { cur = null; }
        if (cur == null ? !!s : sha(cur) !== s) return 'butsukatta';
        if (process.env.KAKARI_SLOW_MS) sleepMs(Number(process.env.KAKARI_SLOW_MS));
        fs.writeFileSync(f(p), text); return 'ok';
      });
    },
  };
}
const store = () => process.env.KAKARI_STORE ? dirStore(process.env.KAKARI_STORE) : ghStore();

// 枠 1166 足し 2：最優先の錠の写し。旗（narabi.json の saisaki）を見るたびに、この機械の ~/.claude/saiyusen.txt を旗に揃える
//   （立っていれば一行目に枠の番号・下りていれば中身を空に。ファイルは消さない）。turn-mark.js（下請けを起こす門）がこれを読み、枠 N の名指しの無い下請けを断る。
//   断った物は saiyusen.log に「HH:mm:ss refused <枠> while 最優先 N」。作り値：KAKARI_SAIYUSEN_DIR（無ければ ~/.claude）。
const SAIYU_DIR = () => process.env.KAKARI_SAIYUSEN_DIR || path.join(os.homedir(), '.claude');
const hataOf = d => (d && d.saisaki && d.saisaki.waku != null) ? String(d.saisaki.waku) : null;   // ima と toru は同じこれだけで旗を見る
function hataUtsusu(d) {
  try {
    const f = path.join(SAIYU_DIR(), 'saiyusen.txt'), want = hataOf(d) ? hataOf(d) + '\n' : '';
    let cur = null; try { cur = fs.readFileSync(f, 'utf8'); } catch (e) { cur = null; }
    if (cur === want || (cur === null && want === '')) return;   // 同じなら書かない・無い所へ空は書かない
    fs.writeFileSync(f, want);
  } catch (e) { /* 写せなくても列の仕事は止めない */ }
}
function kotowariKaku(waku, n) {
  try { const d0 = new Date(), z = x => String(x).padStart(2, '0'); fs.appendFileSync(path.join(SAIYU_DIR(), 'saiyusen.log'), z(d0.getHours()) + ':' + z(d0.getMinutes()) + ':' + z(d0.getSeconds()) + ' refused ' + (waku || '-') + ' while 最優先 ' + n + '\n'); } catch (e) { }
}

// 読む→直す→sha を添えて書く。ぶつかったら読み直して直し直す（上限 12 回・間を少しずらす）。
function kawaru(st, p, empty, fn) {
  for (let i = 0; i < 12; i++) {
    const g = st.get(p), doc = g ? JSON.parse(g.text) : JSON.parse(JSON.stringify(empty));
    const res = fn(doc);
    if (!res || res.kakanai) { if (p === P_NARABI && !(res && res.dame)) hataUtsusu(doc); return res || {}; }
    const w = st.put(p, JSON.stringify(doc, null, 1) + '\n', g ? g.sha : null);
    if (w === 'ok') { if (p === P_NARABI) hataUtsusu(doc); return res; }
    if (w === 'dame') return { dame: true };
    sleepMs(50 + Math.floor(Math.random() * 300));
  }
  return { dame: true, why: '12 回ぶつかった' };
}

// ---- 列 ----
// 枠 1167：段は四つ。3＝最優先（印：最優先）＞ 2＝優先（印：優先）＞ 1＝仕組み（印：速さ）＞ 0＝ほか。段の中は着いた順。
//   優先：一番上に並ぶだけで、誰も止めない（空いた機械が次に取る）。
//   最優先：narabi.json の saisaki に番が立つ。両方の機械は今の一手が済んで commit か下書きで残した所（安全な所）で手を止め、
//     最優先の枠の部（bubun）を toru-bubun で一つずつ取って手分けする（同じ書き物は書き物の札で分ける）。
//     最優先の枠そのものはどちらの機械の印にもしない（toru では取らない）。saisaki-owari で済みにし、両方とも止めた枠（自分の取りかけ）へ戻る。
const EMPTY_N = { v: 1, seq: 0, saisaki: null, items: [] };
const tierOf = x => (x.tier != null ? Number(x.tier) : (x.sys ? 1 : 0));
const TIER_NA = ['ふつう', '仕組み', '優先', '最優先'];
const tierOfHead = h => /^\s*印：最優先/.test(h) ? 3 : /^\s*印：優先/.test(h) ? 2 : SYS_HEAD.test(h) ? 1 : 0;
const juni = items => items.slice().sort((a, b) => (tierOf(b) - tierOf(a)) || (a.seq - b.seq));
const tsugiSaisaki = d => { const x = juni(d.items).find(y => tierOf(y) === 3 && !y.sumi); return x ? { waku: x.waku, at: nowS() } : null; };
function ireru(st, waku, tier) {
  const t = tier === true ? 1 : (Number(tier) || 0);
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    if (d.items.some(x => x.waku === String(waku))) return { kakanai: true, ari: true };
    d.seq += 1; d.items.push({ waku: String(waku), tier: t, sys: t === 1 ? 1 : 0, seq: d.seq, at: nowS(), taken: null, sumi: null, bubun: [] });
    if (t === 3 && !d.saisaki) d.saisaki = { waku: String(waku), at: nowS() };   // 最優先は着いた時に旗も立てる（もう立っていれば済んだ後に次として立つ）
    return { ireta: String(waku), tier: t, dan: TIER_NA[t], sys: t === 1 };
  });
}
// ---- 枠 1173：空きメモリ（②）・生きている印（③）・記録 ----
const MEM_MIN = 1.5 * 1024 * 1024 * 1024;   // ② 1.5GB（job-sync.js の MEM_MIN と同じ値）
const freeB = () => (process.env.KAKARI_FREE_MB !== undefined && process.env.KAKARI_FREE_MB !== '') ? Number(process.env.KAKARI_FREE_MB) * 1048576 : os.freemem();
const memOf = () => { const b = freeB(); return { ok: b >= MEM_MIN, akiMB: Math.round(b / 1048576), yukaMB: 1536 }; };
const IKI_KIRE = { ichidai: 60 * 60, nidaime: 30 * 60 };   // ③ 一代目 60 分・二代目 30 分
const IKI_MAI_S = () => (process.env.KAKARI_IKI_MAI_S !== undefined && process.env.KAKARI_IKI_MAI_S !== '') ? Number(process.env.KAKARI_IKI_MAI_S) : 60;
const KIROKU_MAX = 200;
const hokaOf = who => who === 'ichidai' ? 'nidaime' : who === 'nidaime' ? 'ichidai' : null;
const mochiOf = (d, who) => juni(d.items).filter(x => x.taken && x.taken.by === who && !x.sumi && tierOf(x) < 3);
// 自分の生きている刻を今に（前に書いてから IKI_MAI_S 秒より短ければ書き直さない＝一手ごとに commit を積まない）。書き直したら true
function ikiTsukeru(d, who, tsuyoku) {
  d.iki = d.iki || {}; const t = nowS(), c = d.iki[who];
  if (!tsuyoku && c && t - Number(c.at) >= 0 && t - Number(c.at) < IKI_MAI_S()) return false;
  d.iki[who] = { at: t }; return true;
}
// その台の生きている刻：iki[台].at。前の kakari.js の台は iki を書かないので、その台の印の taken.at（取った刻）の新しい方も見る
function ikiOf(d, o) {
  let a = d.iki && d.iki[o] ? Number(d.iki[o].at) || 0 : 0;
  for (const x of d.items) if (x.taken && x.taken.by === o && Number(x.taken.at) > a) a = Number(x.taken.at);
  return a;
}
function kirokuKaku(d, x) {
  d.kiroku = d.kiroku || []; d.kiroku.push(Object.assign({ at: nowS() }, x));
  if (d.kiroku.length > KIROKU_MAX) d.kiroku.splice(0, d.kiroku.length - KIROKU_MAX);
}
// ③ もう一台の生きている刻が切れていれば、その台の印（済んでいない・最優先の段でない枠）を外して列に戻す。外した枠には hazushi を残す（④ がこれを見る）
function hazusu(d, who) {
  const o = hokaOf(who); if (!o) return [];
  const t = nowS(), its = d.items.filter(x => x.taken && x.taken.by === o && !x.sumi && tierOf(x) < 3);
  if (!its.length) return [];
  const last = ikiOf(d, o);
  if (t - last <= IKI_KIRE[o]) return [];
  const out = [];
  for (const x of its) {
    x.hazushi = { kara: o, by: who, at: t, iki: last }; x.taken = null;
    kirokuKaku(d, { ji: 'hazushita', waku: x.waku, kara: o, by: who, iki: last });
    out.push({ waku: x.waku, kara: o, ikiMae: Math.floor((t - last) / 60) });
  }
  return out;
}
// 外した事を手元の記録にも一行（書けた後だけ呼ぶ）。置き場は saiyusen.txt と同じ所の kakari.log
function hazushiLog(who, hz) {
  if (!hz || !hz.length) return;
  try {
    const d0 = new Date(nowS() * 1000), z = x => String(x).padStart(2, '0');
    const ts = d0.getFullYear() + '-' + z(d0.getMonth() + 1) + '-' + z(d0.getDate()) + ' ' + z(d0.getHours()) + ':' + z(d0.getMinutes()) + ':' + z(d0.getSeconds());
    fs.appendFileSync(path.join(SAIYU_DIR(), 'kakari.log'), hz.map(h => ts + ' hazushita ' + h.waku + ' kara ' + h.kara + ' by ' + who + '（生きている印は ' + h.ikiMae + ' 分前）\n').join(''));
  } catch (e) { }
}
function toru(st, who) {
  // 最優先の旗が立っている間は新しい枠を取らず、止まれと返す。
  // 枠 1173 ②：空きメモリが 1.5GB 以上なら、取りかけがあっても一番上の印の無い枠に印を付ける（幾つでも）。未満なら取らず、自分の取りかけ（一番上）を続きとして返す。
  // 枠 1173 ③：取る直前に自分の生きている刻を今にし、もう一台の切れた印を外す（同じ書き込みの中＝sha の前提）。
  const mem = memOf();
  const r = kawaru(st, P_NARABI, EMPTY_N, d => {
    let kaku = ikiTsukeru(d, who);
    const hz = hazusu(d, who); if (hz.length) kaku = true;
    const base = { hazushita: hz.length ? hz : undefined, akiMB: mem.akiMB };
    // 枠 1166 足し 2：旗の間は取りかけも新しい枠も渡さない。渡すはずだった枠（取りかけ・一番上）を断りとして控える。
    const hata = hataOf(d);
    if (hata) {
      const would = mochiOf(d, who)[0] || juni(d.items).find(x => !x.taken && !x.sumi && tierOf(x) < 3);
      if (would) kotowariKaku(would.waku, hata);
      return Object.assign({ kakanai: !kaku, tomare: true, saisaki: hata }, base);
    }
    const mochi = mochiOf(d, who), mine = mochi[0];
    if (!mem.ok) {
      if (mine) return Object.assign({ kakanai: !kaku, waku: mine.waku, tier: tierOf(mine), sys: tierOf(mine) === 1, tsuzuki: true, memTarinai: true, mochi: mochi.map(x => x.waku) }, base);
      return Object.assign({ kakanai: !kaku, nashi: true, memTarinai: true, mochi: [] }, base);
    }
    const top = juni(d.items).find(x => !x.taken && !x.sumi && tierOf(x) < 3);
    if (!top) return Object.assign({ kakanai: !kaku, nashi: true, mochi: mochi.map(x => x.waku) }, base);
    top.taken = { by: who, at: nowS() };
    kirokuKaku(d, { ji: 'toru', waku: top.waku, by: who });
    return Object.assign({ waku: top.waku, tier: tierOf(top), sys: tierOf(top) === 1, at: top.taken.at, mochi: mochi.map(x => x.waku).concat([top.waku]) }, base);
  });
  if (!r.dame) hazushiLog(who, r.hazushita);
  return r;
}
// ima：回りが一手ごとに呼ぶ。最優先の旗があれば tomare と手伝う番・空いている部の数・自分の止めた枠を返す。無ければ続ける枠（取りかけ）を返す。
//   枠 1173 ③：自分の生きている刻を今にし、もう一台の切れた印を外す（どちらも要る時だけ書く）。出力に mochi（自分の取りかけ全部）。
function ima(st, who) {
  const r = kawaru(st, P_NARABI, EMPTY_N, d => {
    let kaku = ikiTsukeru(d, who);
    const hz = hazusu(d, who); if (hz.length) kaku = true;
    const mochi = mochiOf(d, who), mine = mochi[0];
    const hata = hataOf(d);   // 枠 1166 足し 2：kawaru が錠の写しを旗に揃える（もう一つの機械が立てた・下ろした旗もここで追う）
    const base = { kakanai: !kaku, hazushita: hz.length ? hz : undefined, mochi: mochi.map(x => x.waku) };
    if (hata) {
      const x = d.items.find(y => y.waku === hata) || { bubun: [] };
      const bb = x.bubun || [];
      return Object.assign({ tomare: true, tetsudau: hata, aki: bb.filter(b => !b.taken && !b.sumi).length, jibun: bb.filter(b => b.taken && b.taken.by === who && !b.sumi).map(b => b.id), tometa: mine ? mine.waku : null }, base);
    }
    return Object.assign({ tomare: false, tsuzuki: mine ? mine.waku : null }, base);
  });
  if (!r.dame) hazushiLog(who, r.hazushita);
  if (r.dame) return r;
  delete r.kakanai; return r;
}
function saisaki(st, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x) return { kakanai: true, dame: true, why: '列に無い番' };
    if (x.sumi) return { kakanai: true, dame: true, why: '済んだ枠' };
    if (d.saisaki && d.saisaki.waku === x.waku) return { kakanai: true, saisaki: x.waku, ari: true };
    x.tier = 3; x.sys = 0; x.bubun = x.bubun || [];
    if (x.taken) { x.motoTaken = x.taken; x.taken = null; }   // 片方の印だった枠を最優先にした時は、印を外して二人の物にする（元の印は残す）
    if (!d.saisaki) d.saisaki = { waku: x.waku, at: nowS() };
    return { saisaki: d.saisaki.waku, matsu: d.saisaki.waku !== x.waku ? d.saisaki.waku : undefined };
  });
}
// 部を足す（最優先の枠の下の小分け。名は英小文字・数字・-）
function bubunIreru(st, waku, ids) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x) return { kakanai: true, dame: true, why: '列に無い番' };
    x.bubun = x.bubun || []; const nw = ids.map(String).filter(i => /^[a-z0-9]+(-[a-z0-9]+)*$/.test(i) && !x.bubun.some(b => b.id === i));
    if (!nw.length) return { kakanai: true, ireta: [] };
    for (const i of nw) x.bubun.push({ id: i, taken: null, sumi: null });
    return { ireta: nw };
  });
}
// 部を取る：自分の取りかけの部があればそれ。無ければ一番上の空いた部に印（sha の前提で、二台が同時でも別の部になる）。
function toruBubun(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x) return { kakanai: true, dame: true, why: '列に無い番' };
    // 枠 1166 足し 2：部は旗の立っている枠の物だけ渡す（ほかの枠の部は、旗の間も旗の無い時も渡さない）
    const hata = hataOf(d);
    if (hata !== String(waku)) { if (hata) kotowariKaku(String(waku), hata); return { kakanai: true, dame: true, tomare: !!hata, saisaki: hata, why: hata ? '最優先は ' + hata : '旗の立っている枠ではない' }; }
    const bb = x.bubun || [], mine = bb.find(b => b.taken && b.taken.by === who && !b.sumi);
    if (mine) return { kakanai: true, bubun: mine.id, tsuzuki: true };
    const b = bb.find(y => !y.taken && !y.sumi);
    if (!b) return { kakanai: true, nashi: true };
    b.taken = { by: who, at: nowS() };
    return { bubun: b.id };
  });
}
function bubunSumi(st, who, waku, id) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku)), b = x && (x.bubun || []).find(y => y.id === String(id));
    if (!b || !b.taken || b.taken.by !== who) return { kakanai: true, dame: true, why: '自分の取った部ではない' };
    if (b.sumi) return { kakanai: true, sumi: true };
    b.sumi = { at: nowS() }; return { sumi: true, nokori: x.bubun.filter(y => !y.sumi).length };
  });
}
// 最優先を閉じる：枠を済みにして旗を下ろす（次の最優先があればそれが立つ）。止めていた機械は toru で自分の取りかけへ戻る。
function saisakiOwari(st, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    if (!d.saisaki || d.saisaki.waku !== String(waku)) return { kakanai: true, dame: true, why: '旗の立っている番ではない' };
    const x = d.items.find(y => y.waku === String(waku));
    if (x) x.sumi = { at: nowS() };
    d.saisaki = tsugiSaisaki(d);
    return { owari: String(waku), tsugi: d.saisaki ? d.saisaki.waku : null };
  });
}
// 枠 1166（ichi2）：名指しで取る。二代目の紙（shigoto/w<枠>-….md）の枠だけに印を付ける。中身の無い印が残らないように、列の一番上を黙って取る形はやめた。
//   枠 1173：取る直前に生きている刻を今にし、もう一台の切れた印を外す（③）。新しく印を付けるのは空きメモリが 1.5GB 以上の時だけ（②・未満なら tarinai）。
function toruNa(st, who, waku) {
  const mem = memOf();
  const r = kawaru(st, P_NARABI, EMPTY_N, d => {
    let kaku = ikiTsukeru(d, who);
    const hz = hazusu(d, who); if (hz.length) kaku = true;
    const base = { kakanai: !kaku, hazushita: hz.length ? hz : undefined, akiMB: mem.akiMB };
    const hata = hataOf(d);
    if (hata) { kotowariKaku(String(waku), hata); return Object.assign({ tomare: true, saisaki: hata }, base); }
    const x = d.items.find(y => y.waku === String(waku));
    if (!x) return Object.assign({ nashi: true }, base);
    if (x.sumi) return Object.assign({ sunda: true }, base);
    if (x.taken && x.taken.by !== who) return Object.assign({ hoka: x.taken.by }, base);
    if (x.taken) return Object.assign({ waku: x.waku, tsuzuki: true }, base);
    if (!mem.ok) return Object.assign({ tarinai: true, memTarinai: true }, base);
    x.taken = { by: who, at: nowS() };
    kirokuKaku(d, { ji: 'toru', waku: x.waku, by: who });
    return Object.assign({}, base, { kakanai: false, waku: x.waku });
  });
  if (!r.dame) hazushiLog(who, r.hazushita);
  return r;
}
// 仕上がらなかった枠の印を外して、列に返す（自分の印だけ）
function kaesu(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x || x.sumi || !x.taken || x.taken.by !== who) return { kakanai: true, dame: true, why: '自分の取りかけではない' };
    x.taken = null; kirokuKaku(d, { ji: 'kaesu', waku: x.waku, by: who }); return { kaeshita: x.waku };
  });
}
function sumi(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x || !x.taken || x.taken.by !== who) return { kakanai: true, dame: true, why: '自分の取った枠ではない' };
    if (x.sumi) return { kakanai: true, sumi: true };
    x.sumi = { at: nowS() }; kirokuKaku(d, { ji: 'sumi', waku: x.waku, by: who }); return { sumi: true };
  });
}

// ---- 書き物の札 ----
const EMPTY_K = { v: 1, files: {} };
const norm = p => String(p).replace(/\\/g, '/').replace(/^\.\//, '');
const ikiru = (h, t) => h && Number(h.until) > t;
function fuda(st, who, waku, files) {
  const fs2 = files.map(norm), t = nowS();
  return kawaru(st, P_KAKARI, EMPTY_K, d => {
    const matsu = fs2.filter(p => ikiru(d.files[p], t) && d.files[p].by !== who).map(p => ({ p, by: d.files[p].by, until: d.files[p].until }));
    if (matsu.length) return { kakanai: true, matsu };   // 全部か無し：一つでも人の生きた札があれば何も掛けない
    const furui = fs2.filter(p => d.files[p] && !ikiru(d.files[p], t) && d.files[p].by !== who);
    for (const p of fs2) d.files[p] = { by: who, waku: String(waku), at: t, until: t + TTL_MIN * 60 };
    return { kaketa: fs2, kireta: furui };
  });
}
function nobasu(st, who) {
  const t = nowS();
  const r = kawaru(st, P_KAKARI, EMPTY_K, d => {
    const ps = Object.keys(d.files).filter(p => d.files[p].by === who && ikiru(d.files[p], t));
    if (!ps.length) return { kakanai: true, nobashita: [] };
    for (const p of ps) d.files[p].until = t + TTL_MIN * 60;
    return { nobashita: ps };
  });
  // 枠 1173 ③：nobasu のたびに列の生きている刻も今に（二代目の回りが仕事中に一定の間隔で呼ぶ＝仕事中に黙らない）
  const k = kawaru(st, P_NARABI, EMPTY_N, d => ({ kakanai: !ikiTsukeru(d, who), iki: d.iki[who].at }));
  return Object.assign({}, r, { kakanai: undefined, iki: k.dame ? null : k.iki });
}
function hanasu(st, who, files) {
  const want = files && files.length ? new Set(files.map(norm)) : null;
  return kawaru(st, P_KAKARI, EMPTY_K, d => {
    // 札は消さず、期限を今にして「外した」を残す（誰がいつ外したかが読める）
    const ps = Object.keys(d.files).filter(p => d.files[p].by === who && (!want || want.has(p)) && !d.files[p].hanashita);
    if (!ps.length) return { kakanai: true, hanashita: [] };
    const t = nowS(); for (const p of ps) { d.files[p].until = t; d.files[p].hanashita = t; }
    return { hanashita: ps };
  });
}
function dare(st, files) {
  const g = st.get(P_KAKARI), d = g ? JSON.parse(g.text) : EMPTY_K, t = nowS();
  return files.map(norm).map(p => ({ p, by: ikiru(d.files[p], t) ? d.files[p].by : null }));
}
// 押す前の関門：押す commit（HEAD --not --remotes）で変わる書き物に、もう一つの機械の生きた札があるか
function mieru(st, who, repo) {
  const r = cp.spawnSync('git', ['-C', repo, 'log', '--name-only', '--format=', 'HEAD', '--not', '--remotes'], { encoding: 'utf8', timeout: 25000 });
  if (r.status !== 0) return { dame: true, why: 'git log 落ちた' };
  const ch = [...new Set(r.stdout.split(/\r?\n/).map(s => s.trim()).filter(Boolean))];
  const hito = dare(st, ch).filter(x => x.by && x.by !== who);
  return { kawaru: ch.length, hito };
}
// 枠 1173 ④：押す前に列で自分の印を見る。見る枠＝--waku の番号・KAKARI_WAKU（二代目の回りが claude を起こす前に置く）・押す commit（HEAD --not --remotes）の題の「枠 N」「wN」。
//   列に無い枠は列の外の仕事なので見ない。印が自分なら通す。名指し（--waku・KAKARI_WAKU）の枠は、もう一台の印・もう一台が済ませた・自分の印が外された（hazushi.kara＝自分）の時に断る（終了 5）。
//   題から拾っただけの枠は、自分の印が外された跡がある時だけ断る。
//   印の無い枠で外された跡も無い物（取らずにした仕事）は通す（mita に shirushiNashi）。
const wakuOfText = s => { const o = []; const re = /(?:枠\s*|\bw)([0-9]{3,5})(?![0-9])/g; let m; while ((m = re.exec(String(s || '')))) o.push(m[1]); return o; };
function oseru(st, who, repo, na) {
  let ws = (na || []).map(String).filter(s => /^[0-9]{3,5}$/.test(s));
  if (process.env.KAKARI_WAKU && /^[0-9]{3,5}$/.test(process.env.KAKARI_WAKU)) ws.push(process.env.KAKARI_WAKU);
  if (repo) {
    const r = cp.spawnSync('git', ['-C', repo, 'log', '--format=%s', 'HEAD', '--not', '--remotes'], { encoding: 'utf8', timeout: 25000, windowsHide: true });
    if (r.status !== 0) return { dame: true, yomenai: true, why: 'git log 落ちた' };
    ws = ws.concat(wakuOfText(r.stdout).map(w => '~' + w));
  }
  // 題から拾っただけの枠（頭に ~）は、自分の印が外された跡（hazushi.kara＝自分）がある時だけ断る（題に別の台の枠の番号が出る commit＝控え・札を止めない）
  const meiji = new Set(ws.filter(w => w[0] !== '~'));
  ws = [...new Set(ws.map(w => w.replace(/^~/, '')))];
  const g = st.get(P_NARABI), d = g ? JSON.parse(g.text) : EMPTY_N;
  const tooru = [], kotowari = [];
  for (const w of ws) {
    const x = d.items.find(y => y.waku === w);
    if (!x || tierOf(x) >= 3) continue;
    if (x.taken && x.taken.by === who) { tooru.push({ waku: w }); continue; }
    if (!meiji.has(w) && !(x.hazushi && x.hazushi.kara === who)) { tooru.push({ waku: w, daiDake: true }); continue; }
    if (x.taken && x.sumi) { kotowari.push({ waku: w, why: x.taken.by + ' が済ませた' }); continue; }
    if (x.taken) { kotowari.push({ waku: w, why: '印は ' + x.taken.by }); continue; }
    if (x.hazushi && x.hazushi.kara === who) { kotowari.push({ waku: w, why: '自分の印は ' + x.hazushi.by + ' が外した（生きている印が切れた）' }); continue; }
    tooru.push({ waku: w, shirushiNashi: true });
  }
  if (!kotowari.length) return { ok: true, mita: ws, tooru };
  const kotoba = '押す前の関門（枠 1173 ④）：枠 ' + kotowari.map(k => k.waku + '（' + k.why + '）').join('・') + ' に自分の印が無い。押さずに捨てて列に戻る（kakari.js toru で取り直す）';
  return { ok: false, oseru: false, mita: ws, tooru, kotowari, kotoba };
}

// 枠 1168 ア（12-28・29 の過ち：押した物を見ずに「済み」「OWARI」と書いた）：押した commit が main に無ければ済みにしない。
//   見る物：①名を挙げた commit（答えに出た 7〜40 字の16進のうち、倉で commit と読める物）が origin/main に入っているか
//           ②--since <秒> があれば、その刻より後に作った commit で origin/main に無い物（押していない commit）が手元の HEAD に無いか
//   倉は既定で ~/Desktop/mahjong/koushu-handan（KAKARI_REPO・--repo で替える）。先に git fetch origin main（25 秒で切る・KAKARI_NOFETCH=1 で飛ばす）。
//   止めたら jou.js の錠 a に一件（鍵＝枠）。二件で外れ、外れた後は見ずに通す（掛け直らない）。jou.js が無い時は止めるが数えない。
function jouMod() { try { return require(path.join(__dirname, 'jou.js')); } catch (e) { return null; } }
function oshitaMiru(opt) {
  const repo = opt.repo || process.env.KAKARI_REPO || path.join(os.homedir(), 'Desktop', 'mahjong', 'koushu-handan');
  const g = a => cp.spawnSync('git', ['-C', repo].concat(a), { encoding: 'utf8', timeout: 25000, windowsHide: true });
  let fetched = true;
  if (process.env.KAKARI_NOFETCH !== '1') { const f = g(['fetch', '-q', 'origin', 'main']); fetched = f.status === 0; }
  const om = g(['rev-parse', '--verify', '-q', 'origin/main']);
  if (om.status !== 0) return { yomenai: true, why: 'origin/main が読めない', fetched };
  const nai = [], mioshi = [];
  for (const c0 of [...new Set((opt.commits || []).map(s => String(s).toLowerCase()).filter(s => /^[0-9a-f]{7,40}$/.test(s)))]) {
    if (g(['cat-file', '-e', c0 + '^{commit}']).status !== 0) continue;          // 倉の commit でない16進（版の印・sha256 の頭など）は見ない
    const r = g(['merge-base', '--is-ancestor', c0, 'origin/main']);
    if (r.status === 1) nai.push(c0);
  }
  if (opt.since > 0) {
    const r = g(['log', '--format=%H %ct', 'origin/main..HEAD']);
    if (r.status === 0) for (const ln of r.stdout.split(/\r?\n/)) { const m = /^([0-9a-f]{40}) ([0-9]+)$/.exec(ln.trim()); if (m && Number(m[2]) >= opt.since) mioshi.push(m[1].slice(0, 10)); }
  }
  return { nai, mioshi, fetched };
}
function jouA(waku, opt) {
  const J = jouMod();
  if (J && !J.isOn('a')) return { ok: true, jouOff: true };
  const m = oshitaMiru(opt);
  if (m.yomenai) return { ok: true, yomenai: m.why };                               // 見られない時は今まで通り通す（記録だけ）
  if (!m.nai.length && !m.mioshi.length) return { ok: true, fetched: m.fetched };
  const why = (m.nai.length ? '名を挙げた commit が origin/main に無い：' + m.nai.map(s => s.slice(0, 10)).join(' ') : '') + (m.nai.length && m.mioshi.length ? '／' : '') + (m.mioshi.length ? '押していない commit が手元に在る：' + m.mioshi.join(' ') : '') + (m.fetched ? '' : '（fetch が落ちたので前に取った origin/main で見た）');
  const r = J ? J.tomete('a', 'waku' + waku, why) : null;
  const kotoba = '錠ア（枠 1168）：押した commit が main に無いので、枠 ' + waku + ' を済みにしない。' + why + '。push-mine.ps1 で押して origin/main に入ったのを見てから済みにする' + (J ? J.shiri('a', r) : '（jou.js が無いので数えていない）');
  return { dame: true, jou: 'a', kotoba, nai: m.nai, mioshi: m.mioshi };
}
const optOf = a => {
  const o = { commits: [], since: 0, repo: '' };
  for (let i = 0; i < a.length; i++) {
    if (a[i] === '--since') o.since = Number(a[++i]) || 0;
    else if (a[i] === '--repo') o.repo = a[++i] || '';
    else if (a[i] === '--commits') o.commits = o.commits.concat(String(a[++i] || '').split(/[,\s]+/).filter(Boolean));
    else if (a[i] === '--answer-file') { try { o.commits = o.commits.concat(fs.readFileSync(a[++i], 'utf8').match(/\b[0-9a-f]{7,40}\b/gi) || []); } catch (e) { } }
  }
  return o;
};

module.exports = { jouA, oshitaMiru, ireru, toru, toruNa, kaesu, sumi, ima, saisaki, bubunIreru, toruBubun, bubunSumi, saisakiOwari, tierOfHead, fuda, nobasu, hanasu, dare, mieru, oseru, wakuOfText, juni, dirStore, ghStore, SYS_HEAD, MEM_MIN, IKI_KIRE };

if (require.main === module) {
  const a = process.argv.slice(2), st = store(), who = me(), out = o => console.log(JSON.stringify(o));
  try {
    if (a[0] === 'ireru') out(ireru(st, a[1], a.includes('--saiyuusen') ? 3 : a.includes('--yuusen') ? 2 : a.includes('--sys') ? 1 : 0));
    else if (a[0] === 'ireru-midashi') { let h = ''; try { h = fs.readFileSync(0, 'utf8'); } catch (e) { } out(ireru(st, a[1], tierOfHead(h))); }
    else if (a[0] === 'toru') { const r = toru(st, who); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'toru-na') { const r = toruNa(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'kaesu') { const r = kaesu(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'jun') { const g = st.get(P_NARABI); out({ jun: juni(g ? JSON.parse(g.text).items : []).filter(x => !x.sumi).map(x => x.waku) }); }
    // 枠 1168 ア：sumi は先に錠アを見る（--commits a,b／--answer-file <答え>／--since <秒>／--repo <道>）。止めたら印は外さず済みにもしない（呼び手が kaesu する）
    else if (a[0] === 'sumi') { const ja = jouA(a[1], optOf(a.slice(2))); if (ja.dame) { out(ja); process.exitCode = 4; } else { const r = sumi(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; } }
    else if (a[0] === 'oshita') { const ja = jouA(a[1], optOf(a.slice(2))); out(ja); if (ja.dame) process.exitCode = 4; }   // 枠 1168 ア：見るだけ（列に触らない）
    else if (a[0] === 'ima') out(ima(st, who));
    else if (a[0] === 'saiyusen-file') { const g = st.get(P_NARABI), d = g ? JSON.parse(g.text) : EMPTY_N; hataUtsusu(d); out({ saiyusen: hataOf(d) }); }
    else if (a[0] === 'saisaki') { const r = saisaki(st, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'bubun') { const r = bubunIreru(st, a[1], a.slice(2)); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'toru-bubun') { const r = toruBubun(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'bubun-sumi') { const r = bubunSumi(st, who, a[1], a[2]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'saisaki-owari') { const r = saisakiOwari(st, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'narabi') { const g = st.get(P_NARABI); for (const x of juni(g ? JSON.parse(g.text).items : [])) console.log([x.waku, TIER_NA[tierOf(x)], x.seq, x.taken ? x.taken.by : '-', x.sumi ? '済み' : ''].join('\t')); }
    else if (a[0] === 'fuda') { const r = fuda(st, who, a[1], a.slice(2)); out(r); if (r.matsu) process.exitCode = 3; else if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'fuda-matsu') {
      const end = Date.now() + Number(a[1]) * 1000; let r;
      for (;;) { r = fuda(st, who, a[2], a.slice(3)); if (!r.matsu || Date.now() > end) break; sleepMs(Math.min(Number(process.env.KAKARI_POLL_MS) || 15000, Math.max(200, end - Date.now()))); }
      out(r); if (r.matsu) process.exitCode = 3; else if (r.dame) process.exitCode = 2;
    }
    else if (a[0] === 'nobasu') out(nobasu(st, who));
    else if (a[0] === 'hanasu') out(hanasu(st, who, a.slice(1)));
    else if (a[0] === 'dare') out(dare(st, a.slice(1)));
    else if (a[0] === 'mieru') { const r = mieru(st, who, a[1] || process.cwd()); out(r); if (r.dame) process.exitCode = 2; else if (r.hito.length) process.exitCode = 1; }
    // 枠 1173 ④：oseru [<repo>] [--waku N]…。断れば終了 5 と「押さずに捨てて列に戻る」（標準エラーにも一行）。見られない時は終了 2
    else if (a[0] === 'oseru') {
      const na = [], rest = a.slice(1); let repo = '';
      for (let i = 0; i < rest.length; i++) { if (rest[i] === '--waku') na.push(...String(rest[++i] || '').split(/[,\s]+/).filter(Boolean)); else if (!repo) repo = rest[i]; }
      const r = oseru(st, who, repo, na); out(r);
      if (r.dame) process.exitCode = 2; else if (!r.ok) { console.error(r.kotoba); process.exitCode = 5; }
    }
    else { console.error('使い方は頭の注釈'); process.exitCode = 2; }
  } catch (e) { console.error('kakari: ' + String(e && e.message || e).split('\n')[0]); process.exitCode = 2; }
}
