# kekka 0120-canvas-dpr.md

2026-12-26 06:42 / machine: second

済み

# 0120 canvas を高い画素の画面でぼかさず描く決まり（調べた結果）

MDN の頁四つ、WHATWG の canvas の節、iPhone の上限について書いた外の記事二つを読みました。どの頁にも手を加えず、何も書き込んでいません。

## 1. `width`・`height` の属性と CSS の大きさの違い、devicePixelRatio を掛ける例

**答え**
- `width`・`height` の属性は、canvas の中にある絵（ビットマップ）の画素の数を決めます。何も書かなければ 300 と 150 です。WHATWG では「canvas の自然な寸法は、そのビットマップの寸法に等しい」と決めています。
- CSS の大きさは、画面に見せる大きさだけを決めます。CSS で属性と違う大きさにすると、絵は描く時に引き伸ばされたり縮められたりします。MDN は「描いた絵がゆがむことがある」と書いています。WHATWG の例では `<canvas width=200 height=200 style=width:100px;height:100px>` は、中身が 200×200 で、画面には 100×100 の CSS 画素で出ます。
- MDN の公式の例（大きさ 200px の canvas）は次の通りです。
  ```js
  canvas.style.width = `${size}px`;
  canvas.style.height = `${size}px`;
  const scale = window.devicePixelRatio;
  canvas.width = Math.floor(size * scale);
  canvas.height = Math.floor(size * scale);
  ctx.scale(scale, scale); // 後は CSS 画素の座標のまま描ける
  ```
  Optimizing canvas の頁にも似た例があります。そちらは `Math.floor` を使わず、`getBoundingClientRect()` で大きさを取ります。

**元**
- https://developer.mozilla.org/en-US/docs/Web/API/Window/devicePixelRatio
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/canvas
- https://developer.mozilla.org/en-US/docs/Web/API/Canvas_API/Tutorial/Optimizing_canvas
- https://html.spec.whatwg.org/multipage/canvas.html

## 2. `imageSmoothingEnabled = false` の決まりと、どこで初めの値に戻るか

**答え**
- 初めの値は `true` です。MDN と WHATWG の両方に書いてあります。WHATWG の型の決まりには「`imageSmoothingEnabled; // (default true)`」「`imageSmoothingQuality; // (default low)`」とあります。
- MDN には「大きくすると、初めの決まりでは点がぼける。点をくっきり残すには `false` にする」とあります。
- 大きさを変えると初めの値に戻ります。WHATWG の決まりでは、`width` か `height` を設定すると次の順で動きます。
  1. 描く道具を初めの状態に戻す
  2. 絵を新しい大きさにする

  初めの状態に戻す時は、絵を透明な黒で消し、道筋を空にし、保存していた状態の積み重ねを消し、描く状態の全部を初めの値にします。描く状態の中には `imageSmoothingEnabled` と `imageSmoothingQuality` が入っています。
- 前と同じ値を入れても戻ります。WHATWG には「属性を今と同じ値に設定した時にも、この手順は走る」とあります。例として `canvas.width = canvas.width; // clears the canvas` が載っています。
- 実際に使う時は、大きさを変えたり向きが変わって描き直したりするたびに、`ctx.scale(dpr, dpr)` と `ctx.imageSmoothingEnabled = false` をもう一度設定します。
- 道具が失われた時（context loss）も初めの状態に戻ります。WHATWG には「機械の故障や記憶の不足などで起こる」とあります。
- 「大きさを変えると戻る」ことは、WHATWG の決まりにだけ書いてあり、MDN の三つの頁には書いてありません。元は正式な決まりですが一つだけなので、**未確かめ**です。
- 画像をなめらかにする節（4.12.5.1.18）の本文は、手元では一字ずつ読めていません。初めの値は型の決まりの書き込みで確かめました。

**元**
- https://developer.mozilla.org/en-US/docs/Web/API/CanvasRenderingContext2D/imageSmoothingEnabled
- https://html.spec.whatwg.org/multipage/canvas.html

## 3. iPhone の Safari の canvas の大きさの上限と、超えた時

**答え**
- **一辺 4096 と面積 4096×4096 画素：二つの元で一致**
  - MDN には「多くは 10,000×10,000 を超えるが、iOS の機械は canvas を 4,096×4,096 画素までに抑える」とあります。
  - pqina.nl の記事には「Safari は 16,777,216 画素（＝4096×4096）を超える canvas を扱えない」とあります。
- **一辺の上限か、面積の上限か：未確かめ**
  - 同じ記事には、5120×3072（15,728,640 画素）は動いたという例があります。これは面積の上限が先に効くことを示しています。
  - MDN は一辺として書いています。どちらが正しいかは二つの元で食い違っています。
- **超えた時：一部は二つの元で一致**
  - MDN には「最大の寸法か面積を超えると canvas は使えなくなり、描く命令が効かない」とあります。
  - 記事には、画面の下の知らせ欄に `Canvas area exceeds the maximum limit (width * height > 16777216).` と出ると書かれています。
  - 「描く命令が効かない」ことは、二つの元で一致しています。
- **canvas 全部の記憶の上限：未確かめ（元は一つ）**
  - iOS 15 で約 384MB という値は、同じ所の別の記事（2022 年）にしかありません。超えると `Total canvas memory use exceeds the maximum limit.` と出て、canvas が透明（白い画面）になり、`getContext('2d')` が `null` を返すと書かれています。
  - 対策として、使い終わった canvas の大きさを 1×1 にして記憶を返す方法が載っています。
  - 今の iOS の値は、分かりません（新しい iOS の公式の記録が見つからず、試してもいない）。
- WHATWG の決まりは、大きさの上限を書いていません。`getContext` が `null` を返すのは、その種類に対応していない時と、別の種類ですでに使われている時だけです。

**元**
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/canvas
- https://pqina.nl/blog/canvas-area-exceeds-the-maximum-limit/
- https://pqina.nl/blog/total-canvas-memory-use-exceeds-the-maximum-limit/

## 4. 向きを変えた時や拡大した時に devicePixelRatio が変わるのを知る書き方

**答え**
- MDN の公式の例は、`matchMedia` で今の値の `resolution` を見張り、変わったら新しい値で見張り直します。
  ```js
  let remove = null;
  const updatePixelRatio = () => {
    remove?.();
    const mqString = `(resolution: ${window.devicePixelRatio}dppx)`;
    const media = matchMedia(mqString);
    media.addEventListener("change", updatePixelRatio);
    remove = () => {
      media.removeEventListener("change", updatePixelRatio);
    };
    // ここで canvas の大きさ・scale・imageSmoothingEnabled を設定し直す
  };
  updatePixelRatio();
  ```
- MDN には「解像度が変わるたびに、新しい解像度で新しい問い合わせと新しい MediaQueryList を作る必要がある」とあります。
- この例は `{ once: true }` を使わず、前の見張りを外してから付け直す形です。
- この書き方は MDN にしかありません。メディアクエリの正式な決まりの方は読んでいないので、**未確かめ**です。
- 向きを変えただけで iPhone の devicePixelRatio が変わるかどうかは、分かりません（この頁には書いておらず、機械で試していない）。

**元**
- https://developer.mozilla.org/en-US/docs/Web/API/Window/devicePixelRatio

## 読めなかった物
- WHATWG の canvas の節は、文字を描く所・drawImage の所と、画像をなめらかにする節から後ろを一字ずつ読めていません。そこは要約でしか見ていません。
- iOS の上限の表を載せた外の頁（canvas-size の試験結果）は、JavaScript で作られる頁なので開きませんでした。
