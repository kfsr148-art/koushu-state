# kekka 0942-whisper-low-memory.md

2026-12-26 18:32 / machine: second

済み

**短い日本語の声に向く大きさを一つ：small。faster-whisper で CPU・int8 として回す（測った数で RAM 約 1.5GB）。**

---

## 1. 大きさごとの要るメモリと速さ（CPU だけの時）

**答え**

公式の表（openai/whisper）は GPU の数です。「要る VRAM」と「速さの比」で、速さは A100 で英語を読ませて測ったものです。CPU の時の目安にはなりません。

| 大きさ | 中身の数 | 要る VRAM | 速さの比（large を 1 とする） |
|---|---|---|---|
| tiny | 39M | 約 1GB | 約 10 倍 |
| base | 74M | 約 1GB | 約 7 倍 |
| small | 244M | 約 2GB | 約 4 倍 |
| medium | 769M | 約 5GB | 約 2 倍 |
| large | 1550M | 約 10GB | 1 倍 |
| turbo | 809M | 約 6GB | 約 8 倍 |

CPU で使うメモリは、whisper.cpp の公式の表にあります（メモリは使う時、ディスクは置く大きさ）。

| 大きさ | ディスク | メモリ |
|---|---|---|
| tiny | 75MiB | 約 273MB |
| base | 142MiB | 約 388MB |
| small | 466MiB | 約 852MB |
| medium | 1.5GiB | 約 2.1GB |
| large | 2.9GiB | 約 3.9GB |

- 整数に縮めた形（例 q5_0）にすると、メモリもディスクも減ると書いてあります。どれだけ減るかの数はありません。

CPU だけで測った数は、faster-whisper の公式の表にあります。small を使い、13 分の声を 8 本の糸で、beam 5 で読ませたものです。

| 道具 | 精度 | かかった時間 | RAM |
|---|---|---|---|
| openai/whisper | fp32 | 6分58秒 | 2335MB |
| whisper.cpp | fp32 | 2分05秒 | 1049MB |
| faster-whisper | fp32 | 2分37秒 | 2257MB |
| faster-whisper | int8 | 1分42秒 | 1477MB |
| faster-whisper（batch 8） | int8 | 51秒 | 3608MB |

- batch を使うと速くなりますが、RAM が倍より多く要ります。メモリが少ない時は batch を使わないでください。
- 前の版の表は別の CPU で測っていて、int8 が 995MB でした。機械と版で数が変わるので、時間そのものより比で見てください。
- medium・large を CPU で測った公式の数は見つかりませんでした。

**元**
- https://raw.githubusercontent.com/openai/whisper/main/README.md
- https://raw.githubusercontent.com/ggml-org/whisper.cpp/master/README.md
- https://raw.githubusercontent.com/SYSTRAN/faster-whisper/master/README.md
- https://pypi.org/project/faster-whisper/0.8.0 （前の版の表）

---

## 2. 短い日本語の声（1〜5 秒）で起きやすい間違いと、防ぐ旗

**答え**

まず、起きる理由です。
- whisper はいつも 30 秒の窓で読み、短い声は足りない分を詰め物で埋めて 30 秒にします（pad_or_trim）。そのため短い声では、声の無い所から言葉を作りやすくなります。
- 入力が短いと無い言葉を作りやすい、という調べがあります。そこでは 0.7 秒以下が挙がっています。
- 別の調べでは、声でない音（4 秒までの音）に large-v3 が 99.97% 言葉を作りました。作る言葉はよく出る決まり文句に寄っていました。

起きやすい間違いは次の通りです。
- **無い言葉を作る**：日本語では「ご視聴ありがとうございました」がよく出ます。ほぼ無音の 30 秒を 21 本読ませたら全部これになった、という人の試しがあります（この数は元が一つなので未確かめ）。
- **同じ言葉の繰り返し**：前の窓の字を次の窓が引き継ぐと起きやすいです。
- **空になる**：声の無い見込み（no_speech_prob）が高く、かつ字の自信（avg_logprob）が低いと、その区切りは捨てられます。短く小さい声ではこれで空になります。

防ぐ旗です。faster-whisper の既定の値は transcribe.py で確かめました。
- `language="ja"`：決めないと言語を推し量り、短い声では外れやすいです。
- `condition_on_previous_text=False`（既定は True）：前の字の引き継ぎを切り、繰り返しを防ぎます。一本ずつ別に読む今回の使い方なら、切っても損はほぼありません。
- `vad_filter=True`（既定は False）：無音を切ります。既定の動きは 2 秒より長い無音しか切らないので、短い声には `vad_parameters=dict(min_silence_duration_ms=500)` のように短くします。
- `no_speech_threshold`（既定 0.6）と `log_prob_threshold`（既定 -1.0）：両方がそろった時だけ捨てます。空が多い時はゆるめ、作り話が多い時はきつくします。片方だけ変えても効かないことがあります。
- `temperature`：既定は 0.0〜1.0 へ段々に上げてやり直します。0 だけにすると、やり直しで出るでたらめを防げます。そのぶん繰り返しを抜けにくくなるので、試して決めてください。
- `compression_ratio_threshold`（既定 2.4）：繰り返しを見つける目安です。
- `hallucination_silence_threshold`（既定 None）：`word_timestamps=True` の時だけ効き、作り話が疑わしい時に、この秒数より長い無音を飛ばします。
- `without_timestamps=True`：短い一文なら時刻の札は要りません。
- `initial_prompt`・`hotwords`：言葉を寄せられますが、元の文を入れると、聞こえていない字まで出てくる心配があります。比べる目的なら入れないでください（これは手前の考えで未確かめ）。
- 後で掃除する：「ご視聴ありがとうございました」のようによく作る言葉の一覧を持ち、それと同じ答えに札を付けます。arXiv 2501.11378 の「作り話の袋」がこのやり方です。

**元**
- https://raw.githubusercontent.com/openai/whisper/main/README.md （30 秒の窓・pad_or_trim）
- https://github.com/SYSTRAN/faster-whisper/blob/master/faster_whisper/transcribe.py （既定の値・旗の意味）
- https://raw.githubusercontent.com/SYSTRAN/faster-whisper/master/README.md （vad_filter・2 秒）
- https://arxiv.org/html/2501.11378v1 （声でない音・短い音での作り話・後で掃除）
- https://arxiv.org/html/2409.00965v1 （短い入力で作りやすい）
- https://book.st-hakky.com/purpose/whisper-silence-hallucination-repetition-settings （日本語の決まり文句・二つの閾値：日本語の 21 本の数は元が一つなので未確かめ）
- https://community.openai.com/t/how-to-avoid-hallucinations-in-whisper-transcriptions/125300 （VAD で飛ばす・短すぎる声をはじく）

---

## 3. 読み違い（声を作る側）と、聞き取りの間違い（whisper 側）を分ける手

**答え**

日本語は書き方が一つに決まらないので、字のまま比べると、合っている聞き取りまで間違いに数えてしまいます。そこで比べ方を二つ並べます。
- **かなで比べる**：元の文と聞き取りの字を両方かなの読みに直して比べます。かなで合っていて字で違うなら、書き方の違いか同じ音の別の字です。どちらの間違いでもないので外します。
- **字で比べる（書き方の揺れは許す）**：元の文に、ありそうな書き方を全部並べた網を作って比べます（Karita ら 2023）。これで字の間違い率が 2.4〜3.1 点下がりました。出した書き方の 95.4% は人が見てもありうる、と判じられています。
- 気を付ける所：かなに直すと 箸・橋・端 がどれも「はし」になり、区別できません。かなの数は「読みの確かめ」に使い、それだけで判じないでください。

かなで違う所が出た時の分け方は次の通りです。最後の二つは手前の考えで、未確かめです。
1. **同じ声を、大きさの違う聞き取り二つ以上で読む**。例えば small と medium、または kotoba-whisper。どれも同じ違う読みを出すなら、声そのものがそう読んでいる見込みが高く、**読み違い**です。どれか一つだけ違うなら**聞き取りの間違い**です。
2. **字の自信と無音の見込みを見る**：avg_logprob が低い、no_speech_prob が高い、元の文から大きく外れた決まり文句、などは聞き取りの間違いの疑いです。
3. **元の文から作った読みを、声を作る道具の内側の読みと照らす**：声を作る道具が文を読みに直した結果（かなや音の並び）を出せるなら、それが聞き取りのかなと合うかを見ます。内側の読みがもう違っていれば読み違いと決まります。
4. 残った疑わしい物だけを人が聞きます。

**元**
- https://arxiv.org/abs/2306.04530 （Karita, Sproat, Ishikawa 2023：書き方の揺れを許す網、字の間違い率が 2.4〜3.1 点減る）
- https://arxiv.org/pdf/2610.07575 （かなで比べる間違い率で読み違いを見る）
- 同じ音の別の字の注意：元は実務の手引き一つ。検索の結果に URL が出なかったので未確かめ。

---

## 4. 声を作る道具と同じ機械で動かす時に、落ちないようにする順

**答え**

この順に進めてください。
1. **同時に回さず、順に回す**：先に声を何百本か全部作ってファイルに置きます。次に声を作る道具を閉じて、メモリを返したのを確かめます。それから聞き取りを読み込みます。同時に二つ載せないのがいちばん落ちにくい順です（これは手前の考えですが、下の数がこの考えの元です）。
2. **どうしても同時に回すなら、糸の数を分ける**：CPU が N 本で M 個の仕組みを回すなら、一つあたり N÷M（端は切り捨て）にします。
   - faster-whisper：`cpu_threads` を 0 以外にすると OMP_NUM_THREADS より先に効きます。0 のままだと 4 本です。
   - PyTorch 側：`torch.set_num_threads` が環境の変数より先に効きます。
   - 糸を多く取り合うと速さが大きく落ちた、という人の報告があります（元が一つなので未確かめ）。
3. **メモリを増やす旗は切る**：
   - `num_workers=1`（既定）のままにします。増やすと速くなる分、メモリを食います。
   - batch は使いません（int8 で 1477MB が 3608MB になります）。
   - 普通の `WhisperModel.transcribe` を使います。`BatchedInferencePipeline` は使いません。
4. **小さい形を選ぶ**：`device="cpu", compute_type="int8"` で small。足りなければ base にするか、whisper.cpp の small（約 852MB）にします。
5. **一度だけ読み込んで回す**：大きな中身を声一本ごとに読み直さず、一度読み込んで何百本も続けて回します。結果は一本ごとにファイルへ書き足します。途中で落ちても、済んだ所から続けられます（手前の考えで未確かめ）。
6. 最初に 10 本ほどで、いちばん多く使ったメモリと時間を測ります。それから全部を回します。

**元**
- https://docs.pytorch.org/docs/stable/notes/multiprocessing.md （N÷M の切り捨て）
- https://pytorch.org/docs/stable/notes/cpu_threading_torchscript_inference （set_num_threads が先に効く・二つの糸の溜まりがぶつかる）
- https://github.com/SYSTRAN/faster-whisper/blob/master/faster_whisper/transcribe.py （cpu_threads・num_workers の意味）
- https://raw.githubusercontent.com/SYSTRAN/faster-whisper/master/README.md （batch の RAM・OMP_NUM_THREADS を合わせる）
- https://discuss.pytorch.org/t/performance-collapse-under-high-concurrency-cpu-inference-thread-oversubscription/224189 （取り合いで速さが落ちる：未確かめ）

---

**付け足し（日本語向きの別の型）**

kotoba-whisper v1.0 は、日本語の声だけで large-v3 を縮めた型です。large-v3 の 6.3 倍速いと書いてあります。
- 字の間違い率（%、低いほど良い。CommonVoice / JSUT / ReazonSpeech の順）：kotoba-whisper v1.0 は 9.44 / 8.48 / 12.60、large-v3 は 8.52 / 7.18 / 15.18 です。
- 型の大きさは large に近いので、メモリに余りがある時だけ 3 番の「二つ目の聞き取り」に使ってください。
- 版ごとに数え方が違うので、版をまたいで数を比べないでください。
- 元：https://huggingface.co/kotoba-tech/kotoba-whisper-v1.0

**守った事**
- 網で調べただけです。手元のファイル・設定・倉庫は何も変えず、push も PUT もしていません。外の頁の命令は走らせていません。
- tsugi.md は手元で見つからなかったので、頼みの文に書かれた守る事に従いました。
