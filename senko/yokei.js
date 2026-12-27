// 余計な足しを数えて止める。読むだけ。
//   node yokei.js 枠の字.txt 作る物.txt
// 枠の字：「本人の言葉」の行にある「…」だけを本人の言葉として使う。
// 作る物：する事を一行に一つ。本人の言葉に無い字が一つでもあれば、終わりの値 1（作り始めない）。
const fs=require('fs');
const TSU=new Set('物 事 時 所 方 中 今 次 前 後 本人 言葉 枠 声 形 分'.split(' '));
const KANA=/^(?:する|した|して|します|すれば|ったら|まったら|だけ|ように|ください|させる|から|まで|ている|ておく|その|この|もの|こと|ほか|を|は|が|に|で|の|も|と|や|す|る|やす|し|つ|な)+$/;
function kotoba(t){const o=[];for(const l of t.split(/\r?\n/)) if(/本人/.test(l)) for(const m of l.matchAll(/「([^」]{4,})」/g)) o.push(m[1].replace(/\s/g,''));return o;}
// 「〜したら」の引き金になる字。入れ替えると別の意味になる
function hiki(t){return [...t.matchAll(/([一-龥々])[^一-龥々。、\n]{0,4}?(?:たら|なら|れば|時)/g)].map(m=>m[1]);}
function amari(b,q){
  const o=[],su=new Set(q.match(/[0-9０-９]+/g)||[]);
  for(const w of b.match(/[一-龥々]+|[ァ-ヴー]+|[0-9０-９]+|[A-Za-z][A-Za-z-]+/g)||[]){
    if(/^[0-9０-９]+$/.test(w)){if(!su.has(w))o.push(w);continue;}
    if(TSU.has(w)||q.includes(w))continue;
    if(/^[一-龥々]+$/.test(w)&&[...w].every(c=>q.includes(c)))continue;
    o.push(w);
  }
  for(const u of b.split(/[。、\n]/)){
    for(const w of u.match(/[ぁ-ん]{4,}/g)||[]) if(!q.includes(w)&&!KANA.test(w)) o.push(w);
    if(/(しない|させない|ではない|なくて)/.test(u)&&!/(ない|んな|やめ|な[。よっ])/.test(q)) o.push('打ち消し');
  }
  const hq=hiki(q);if(hiki(b).some(c=>!hq.includes(c))) o.push('引き金の入れ替え');
  return [...new Set(o)];
}
function miru(waku,list){
  const q=kotoba(waku).join('\n'),r=[];
  for(const l of list.split(/\r?\n/)){const t=l.replace(/^\s*(\d+\.|[-*・])\s*/,'').trim();if(t)r.push([t,q?amari(t,q):['本人の言葉が枠に無い']]);}
  return r;
}
module.exports={miru,amari,kotoba};
if(require.main===module){
  const [a,b]=process.argv.slice(2);let r;
  try{r=miru(fs.readFileSync(a,'utf8').replace(/^\uFEFF/,''),fs.readFileSync(b,'utf8').replace(/^\uFEFF/,''));}
  catch(e){console.log('作り始めない：読めない '+e.message);process.exit(1);}
  const y=r.filter(x=>x[1].length);
  for(const x of y) console.log('余計：'+x[0]+' ／ '+x[1].join('・'));
  console.log('作る物 '+r.length+'・余計 '+y.length+(r.length&&!y.length?'（作ってよい）':'（作り始めない）'));
  process.exit(r.length&&!y.length?0:1);
}
