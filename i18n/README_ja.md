<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

動画をショットごとに分解。実写か、AI生成か、コード製か、そしてどう作り直すかまで。

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | [中文](README_zh.md) | 日本語 | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="左：スマホで撮影された元のTikTok動画。右：商品を差し替えてAIで作り直した動画">

</div>

> これは Nok が自分用に手を入れたコピーで、[JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video)（Apache 2.0）をもとにしています。
> 中核となる成果は原作者のものです。こちらで加えた変更は[このコピーでの変更点](#このコピーでの変更点)にまとめています。

## できること

参考動画を1本渡すと、rea-video がショットに分割し、音声を分離して、ショットごとに次の点を答えます。

- 映像の作り方：実写、AI、リップシンクのアバター、3D、アニメーション、コード/テンプレート、画面録画のどれか
- 実写の場合：セットとカメラ位置の数、フレーミング、カメラの動き、照明とカラーグレーディング
- AIの場合：そう判断した根拠、ショットごとに逆算したプロンプト、使うべきモデル
- 画面上の文字：字幕1行ごとの開始と終了の時刻（SRT / ASS に書き出し可能）、ステッカー、ピクチャーインピクチャー
- 編集：カットの位置、テンポ、ビートに合っているか
- 音声：人の声かAI音声か、AI音楽かライブラリ音楽か、BPM、各効果音が映像のどの出来事に当たっているか
- 自分で用意するもの：画面録画、商品写真、スクリーンショット

マジック動画では、それぞれのトリックの種明かしの瞬間をコマ単位で見つけ、スローモーションのクリップを付けます。頼めば、どんでん返し、クライマックス、ミスの場面も抜き出します。

分解するたびに、2つの出力が得られます。

- **レポート**（`report.html` または PDF）：人が読むためのもの。分解編とリメイク編に分かれています
- **[VIDEO.md](https://videomd.github.io/videomd/)**：AIに読ませるためのもの。階層構造なので、質問に必要な部分だけを読み、トークンを節約できます

rea-video は動画をレンダリングしません。元の動画がどう作られたか、どう作り直せばよいかを教えるツールです。

## 自分たちの制作での例

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="シーズーのジェラート動画のストーリーボード"></a></td>
<td valign="top">
<b>ジェラートケースの中のシーズー</b> · 8秒 · 縦型 9:16 · 1ショット<br>
判定：100% AI生成動画、確信度 84%（ツールによる計測 + 視覚モデル + エージェントのレビュー）<br>
根拠：右下に最初から最後まで Gemini/Veo のきらめき型の透かしがある。コーンの包み紙の文字が崩れている。スクープが犬のお腹をアイスの玉としてすくい取り、それが子犬に変わるという、現実にはありえない場面がある<br>
リメイク案：最初と最後のフレームを指定して1回で生成。編集は不要で、99 BPM のライブラリ風BGMを敷く<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">レポート全文</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">元の動画</a>（@ozzutheshihtzu の作品。このリポジトリには含まれません）
</td>
</tr></table>

原作者による例（混合素材、3D、商品プロモーション、ミュージックビデオ、開封動画）は [docs/en/cases.md](../docs/en/cases.md) にあります。

## クイックスタート

ffmpeg と Python 3.10+ が必要です。

いちばん簡単なのは、エージェント（Claude Code、Codex など、コマンドを実行できるもの）にこう頼む方法です。

```text
https://github.com/nokkanato/rea-video をインストールして、この動画を分解して: /path/to/video.mp4
```

自分でインストールすることもできます。

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

インストールスクリプトは CLI を設定し、一般的なエージェントのフォルダーにスキルをリンクします。

エージェントのプラグインとして追加することもできます。

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## コマンド1つで分解

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` の既定値は `./out/<clip name>`、`lang` の既定値は `en` です
- 最初に `rea-video decompose` を実行します。キーが設定されていれば動画対応モデルを使います。なくても動きますが、ショットのラベルは粗くなります
- 次に、エージェント CLI へレビューを渡します。順番は `agy` → `gemini` → `claude` → `codex` で、失敗すると次に移ります。`REA_REVIEWER=` で指定もできます
- エージェント CLI がない場合（または `REA_REVIEWER=none` の場合）、スクリプトは decompose の後で止まり、レビューの手順を表示します
- Claude と Codex は音声を聞けないため、音声の判定は rea-video の分析に基づきます。agy と Gemini は分離済みのステムを聞けます

## キー（任意）

```bash
cp .env.example .env
```

`.env` を開き、どちらか一方を記入します。

- `GEMINI_API_KEY`：無料で取得できます https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`、`REA_VLM_API_KEY`、`REA_VLM_MODEL`：画像を受け付ける OpenAI 互換エンドポイントならどれでも使えます

`.env` は gitignore に入っています。コミットしたり、キーをチャットに貼り付けたり、コマンドラインに書いたりしないでください。

## 精度

原作者のテストセットによる数値です。作り方の判定を、ショットの長さで重み付けしています。

| | 元ファイル（holdout） | プラットフォームで再エンコードされた動画 |
|---|---|---|
| ツールのみ（オフライン、無料） | 99.6% / 98.9% | 88.6% |
| + 視覚モデル（Gemini） | 99.6% / 99.8% | 99.6% |
| + エージェントの目視レビュー | 99.6% / 99.8% | 100% |

TikTok などからダウンロードした動画は再圧縮されていて、センサーノイズという手がかりが消えています。そのため、99% 以上に戻すには目で見る確認（モデルまたはエージェント）が必要です。数値の詳細と再現方法は [eval/RESULTS.md](../eval/RESULTS.md) にあります。

## このコピーでの変更点

- [scripts/rea-agy.sh](../scripts/rea-agy.sh) を追加：分解とエージェントのレビューを1つのコマンドで実行し、エージェントが失敗したときは決まった順で次に切り替えます
- キーなしでも、Gemini や agy なしでも動きます
- [.env.example](../.env.example) を追加し、[AGENTS.md](../AGENTS.md) にキーの扱いに関するルールを加えました
- メインの README を書き直し、タイ語、英語の順にして、自分たちの制作例を載せました

`i18n/` にある他の言語の README はメインの README の翻訳で、このリポジトリを指しています。

## ドキュメント

- [docs/en/workflow.md](../docs/en/workflow.md)：インストールからリメイク案までの全手順
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md)：検出できるものの一覧
- [docs/en/replicate.md](../docs/en/replicate.md)：レポートをもとに作り直す方法
- [docs/en/cases.md](../docs/en/cases.md)：各例の詳細
- [docs/en/cli.md](../docs/en/cli.md)：CLI の使い方
- [docs/en/videomd.md](../docs/en/videomd.md)：VIDEO.md の形式

リンク先のドキュメントは英語です。ドキュメントとレポートには英語版と中国語版があり、`rea-video prefs lang en` で英語に切り替えられます。

## 正しく使うために

rea-video は、動画の構成、テンポ、技法を学び、自分が権利を持つ素材で作り直すためのものです。他人の映像、音楽、キャラクター、肖像を使い回さず、AIコンテンツの表示に関するプラットフォームのルールに従ってください。

## クレジットとライセンス

- オリジナル：[JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video)、copyright 2026 JuneYaooo、Apache 2.0。[LICENSE](../LICENSE) と [NOTICE](../NOTICE) を参照してください
- [REA (Reverse Engineer Anything)](https://github.com/morluto/rea) から着想を得ています
- 音声分離には [UVR MDX-Net](https://github.com/TRvlvr/model_repo) と [BandIt v2](https://github.com/kwatcharasupat/bandit-v2)（重みは CC BY-SA 4.0）を使っています。どちらのモデルも初回使用時にダウンロードされ、このリポジトリには含まれません
