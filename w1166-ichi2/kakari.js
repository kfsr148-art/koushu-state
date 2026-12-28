#!/usr/bin/env node
// kakari.js — 枠 1163・1164：一代目と二代目が一つの列から枠を取り、書き物に札を掛ける（下書き・写しの中だけ）。
//   振り分けの係（seesaw-kou.js）は置かない。空いた機械が列の一番上を取って印を付ける。印の付いた枠は、もう一つの機械は決して取らない（先に来た方が取る・ほかの決めは無い）。
//   列の並び：二段。見出しが「印：速さ」で始まる枠（仕組みの枠）が上、ほかは下。段の中は着いた順。
//   書き物の札：直す前に札を掛ける。もう一つの機械の生きた札がある書き物は待つ。札は期限（既定 40 分）で切れる。働いている間は伸ばす。
//   二つとも koushu-state の枝 nidaime の narabi/ に置く（narabi.json＝列・kakari.json＝書き物の札）。
//   書く時は必ず中身の sha を添える（contents API の sha の前提）。ほかの機械が先に書いていれば断られ（409/422）、読み直して次へ進む。
//   列には枠の番号・見出しが仕組みかどうか・着いた順・印だけを書く（見出しや本文の字は書かない＝秘密が載らない）。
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
//     node kakari.js toru                          … 列の一番上を取る（自分の取りかけがあればそれを返す）。出力 JSON
//     node kakari.js toru-na <枠番号>              … その枠だけを名指しで取る（二代目が紙を取る時）
//     node kakari.js kaesu <枠番号>                … 自分の取りかけの印を外して列に返す
//     node kakari.js jun                           … 済んでいない枠の番号を並びの順に JSON で出す
//     node kakari.js sumi <枠番号>                 … 自分の取った枠を済みに
//     node kakari.js narabi                        … 列を並びの順に出す
//     node kakari.js fuda <枠番号> <道…>           … 書き物の札を掛ける（全部か無しか）。他の機械の生きた札があれば {matsu} で終了 3
//     node kakari.js fuda-matsu <秒> <枠番号> <道…> … 札が掛かるまで待つ（上限の秒。取れなければ終了 3）
//     node kakari.js nobasu                        … 自分の札の期限を伸ばす
//     node kakari.js hanasu [<道…>]                … 自分の札を外す（道を省けば全部）
//     node kakari.js dare <道…>                    … 札の持ち主を出す
//     node kakari.js mieru <repo>                  … 押す前の関門：押す commit で変わる書き物のうち、もう一つの機械の生きた札がある物（あれば終了 1）
//   試しの作り値：KAKARI_STORE=<置き場の道> で GitHub の代わりに手元の置き場（sha の前提つき）を使う。KAKARI_NOW=<秒> で今の刻。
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
function toru(st, who) {
  // 最優先の旗が立っている間は新しい枠を取らず、止まれと返す。
  // 自分の取りかけ（取ったが済んでいない）があればそれを返す（止まって起こし直された時・最優先が済んだ時に続きから）。無ければ一番上の印の無い枠に印を付ける。
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    // 枠 1166 足し 2：旗の間は取りかけも新しい枠も渡さない。渡すはずだった枠（取りかけ・一番上）を断りとして控える。
    const hata = hataOf(d);
    if (hata) {
      const would = juni(d.items).find(x => x.taken && x.taken.by === who && !x.sumi && tierOf(x) < 3) || juni(d.items).find(x => !x.taken && !x.sumi && tierOf(x) < 3);
      if (would) kotowariKaku(would.waku, hata);
      return { kakanai: true, tomare: true, saisaki: hata };
    }
    const mine = juni(d.items).find(x => x.taken && x.taken.by === who && !x.sumi && tierOf(x) < 3);   // ima の tometa・tsuzuki と同じ決め（最優先の段は印にしない）
    if (mine) return { kakanai: true, waku: mine.waku, tier: tierOf(mine), sys: tierOf(mine) === 1, tsuzuki: true };
    const top = juni(d.items).find(x => !x.taken && !x.sumi && tierOf(x) < 3);
    if (!top) return { kakanai: true, nashi: true };
    top.taken = { by: who, at: nowS() };
    return { waku: top.waku, tier: tierOf(top), sys: tierOf(top) === 1, at: top.taken.at };
  });
}
// ima：回りが一手ごとに呼ぶ。最優先の旗があれば tomare と手伝う番・空いている部の数・自分の止めた枠を返す。無ければ続ける枠（取りかけ）を返す。書かない。
function ima(st, who) {
  const g = st.get(P_NARABI), d = g ? JSON.parse(g.text) : EMPTY_N;
  const mine = juni(d.items).find(x => x.taken && x.taken.by === who && !x.sumi && tierOf(x) < 3);
  hataUtsusu(d);   // 枠 1166 足し 2：一手ごとに錠の写しを旗に揃える（もう一つの機械が立てた・下ろした旗もここで追う）
  const hata = hataOf(d);
  if (hata) {
    const x = d.items.find(y => y.waku === hata) || { bubun: [] };
    const bb = x.bubun || [];
    return { tomare: true, tetsudau: hata, aki: bb.filter(b => !b.taken && !b.sumi).length, jibun: bb.filter(b => b.taken && b.taken.by === who && !b.sumi).map(b => b.id), tometa: mine ? mine.waku : null };
  }
  return { tomare: false, tsuzuki: mine ? mine.waku : null };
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
function toruNa(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const hata = hataOf(d);
    if (hata) { kotowariKaku(String(waku), hata); return { kakanai: true, tomare: true, saisaki: hata }; }
    const x = d.items.find(y => y.waku === String(waku));
    if (!x) return { kakanai: true, nashi: true };
    if (x.sumi) return { kakanai: true, sunda: true };
    if (x.taken && x.taken.by !== who) return { kakanai: true, hoka: x.taken.by };
    if (x.taken) return { kakanai: true, waku: x.waku, tsuzuki: true };
    x.taken = { by: who, at: nowS() };
    return { waku: x.waku };
  });
}
// 仕上がらなかった枠の印を外して、列に返す（自分の印だけ）
function kaesu(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x || x.sumi || !x.taken || x.taken.by !== who) return { kakanai: true, dame: true, why: '自分の取りかけではない' };
    x.taken = null; return { kaeshita: x.waku };
  });
}
function sumi(st, who, waku) {
  return kawaru(st, P_NARABI, EMPTY_N, d => {
    const x = d.items.find(y => y.waku === String(waku));
    if (!x || !x.taken || x.taken.by !== who) return { kakanai: true, dame: true, why: '自分の取った枠ではない' };
    if (x.sumi) return { kakanai: true, sumi: true };
    x.sumi = { at: nowS() }; return { sumi: true };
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
  return kawaru(st, P_KAKARI, EMPTY_K, d => {
    const ps = Object.keys(d.files).filter(p => d.files[p].by === who && ikiru(d.files[p], t));
    if (!ps.length) return { kakanai: true, nobashita: [] };
    for (const p of ps) d.files[p].until = t + TTL_MIN * 60;
    return { nobashita: ps };
  });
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

module.exports = { ireru, toru, toruNa, kaesu, sumi, ima, saisaki, bubunIreru, toruBubun, bubunSumi, saisakiOwari, tierOfHead, fuda, nobasu, hanasu, dare, mieru, juni, dirStore, ghStore, SYS_HEAD };

if (require.main === module) {
  const a = process.argv.slice(2), st = store(), who = me(), out = o => console.log(JSON.stringify(o));
  try {
    if (a[0] === 'ireru') out(ireru(st, a[1], a.includes('--saiyuusen') ? 3 : a.includes('--yuusen') ? 2 : a.includes('--sys') ? 1 : 0));
    else if (a[0] === 'ireru-midashi') { let h = ''; try { h = fs.readFileSync(0, 'utf8'); } catch (e) { } out(ireru(st, a[1], tierOfHead(h))); }
    else if (a[0] === 'toru') { const r = toru(st, who); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'toru-na') { const r = toruNa(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'kaesu') { const r = kaesu(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
    else if (a[0] === 'jun') { const g = st.get(P_NARABI); out({ jun: juni(g ? JSON.parse(g.text).items : []).filter(x => !x.sumi).map(x => x.waku) }); }
    else if (a[0] === 'sumi') { const r = sumi(st, who, a[1]); out(r); if (r.dame) process.exitCode = 2; }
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
    else { console.error('使い方は頭の注釈'); process.exitCode = 2; }
  } catch (e) { console.error('kakari: ' + String(e && e.message || e).split('\n')[0]); process.exitCode = 2; }
}
