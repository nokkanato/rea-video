<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../docs/brand/logo-light.svg">
  <img src="../docs/brand/logo-dark.svg" width="360" alt="rea-video">
</picture>

逐镜头拆解一条视频：是实拍、AI 生成还是代码制作，以及怎么复刻。

[ภาษาไทย](../README.md#ภาษาไทย) | [English](../README.md#english) | 中文 | [日本語](README_ja.md) | [한국어](README_ko.md) | [Tiếng Việt](README_vi.md) | [Español](README_es.md) | [Português](README_pt.md) | [Français](README_fr.md) | [Deutsch](README_de.md) | [Русский](README_ru.md) | [Türkçe](README_tr.md) | [বাংলা](README_bn.md)

<img src="../docs/cases/demo.gif" width="440" alt="左：用手机拍摄的 TikTok 原片；右：换了产品、用 AI 复刻的版本">

</div>

> 这是 Nok 自己使用的版本，基于 [JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video)（Apache 2.0）。
> 核心工作归原作者所有。我们的改动见[这个版本改了什么](#这个版本改了什么)。

## 它能做什么

给它一条参考视频，rea-video 会切分镜头、分离音轨，然后逐镜头回答：

- 画面是怎么做的：实拍、AI、对口型数字人、3D、动画、代码/模板，还是录屏
- 如果是实拍：用了几个场景和机位，景别、运镜、布光和调色如何
- 如果是 AI：判断依据、每个镜头反推出的提示词，以及该用哪个模型
- 屏幕文字：每句字幕及其起止时间（可导出为 SRT / ASS）、贴纸、画中画
- 剪辑：在哪里切、节奏多快、是否卡点
- 声音：真人声还是 AI 声，AI 音乐还是曲库音乐，BPM，以及每个音效落在哪个画面事件上
- 需要你自己准备的素材：录屏、产品图、截图

如果是魔术视频，它会逐帧找出每个戏法的揭秘瞬间，并附上慢放片段；你提出要求时，也可以找出反转、高潮和穿帮。

每次拆解有两份输出：

- **报告**（`report.html` 或 PDF）：给人看，分为拆解和复刻两部分
- **[VIDEO.md](https://videomd.github.io/videomd/)**：给你的 AI 看，按层级组织，AI 只读问题需要的部分，更省 token

rea-video 不渲染视频。它告诉你原片是怎么做的，以及该怎么复刻。

## 我们自己的一个实例

<table><tr>
<td width="150" valign="top"><a href="../docs/cases/gelato_shihtzu/report_en.md"><img src="../docs/cases/gelato_shihtzu/storyboard.jpg" width="130" alt="西施犬冰淇淋短片的分镜图"></a></td>
<td valign="top">
<b>冰淇淋柜里的西施犬</b> · 8 秒 · 竖屏 9:16 · 1 个镜头<br>
结论：100% AI 生成视频，置信度 84%（工具测量 + 视觉模型 + agent 复核）<br>
依据：右下角全程有 Gemini/Veo 的星形水印；蛋筒包装纸上的文字是乱码；冰淇淋勺把狗肚子挖成一个冰淇淋球，球又变成了小狗，现实中不可能发生<br>
复刻方案：用首帧和尾帧一次生成，无需剪辑，配 99 BPM 的曲库风格背景音乐<br>
<a href="../docs/cases/gelato_shihtzu/report_en.md">完整报告</a> · <a href="https://www.instagram.com/reel/DeBKg82yj_s/">原片</a>（作者 @ozzutheshihtzu，未收录在本仓库中）
</td>
</tr></table>

原作者的示例（混合素材、3D、产品宣传、音乐视频、开箱）见 [docs/en/cases.md](../docs/en/cases.md)。

## 快速开始

需要 ffmpeg 和 Python 3.10+。

最简单的方法是直接告诉 agent（Claude Code、Codex，或任何能运行命令的 agent）：

```text
安装 https://github.com/nokkanato/rea-video ，然后拆解这个视频：/path/to/video.mp4
```

也可以自己安装：

```bash
git clone https://github.com/nokkanato/rea-video.git
```

```bash
cd rea-video && bash scripts/install_skill.sh
```

```bash
rea-video --help
```

安装脚本会装好 CLI，并把 skill 链接到常用的 agent 目录。

也可以作为 agent 插件安装：

```bash
claude plugin marketplace add nokkanato/rea-video && claude plugin install rea-video@rea-video
```

```bash
codex plugin marketplace add nokkanato/rea-video && codex plugin add rea-video@rea-video
```

## 一条命令完成拆解

```bash
bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]
```

- `outdir` 默认为 `./out/<clip name>`，`lang` 默认为 `en`
- 第一步运行 `rea-video decompose`。如果设置了 key，就会调用能看视频的模型；没有 key 也能运行，只是镜头标签会粗略一些
- 第二步把复核交给 agent CLI，顺序为 `agy` → `gemini` → `claude` → `codex`，一个失败就换下一个。可以用 `REA_REVIEWER=` 指定
- 如果没有 agent CLI（或设置了 `REA_REVIEWER=none`），脚本会在 decompose 之后停止，并打印复核步骤
- Claude 和 Codex 听不了音频，所以它们的声音结论来自 rea-video 的分析。agy 和 Gemini 可以听分离后的音轨

## Key（可选）

```bash
cp .env.example .env
```

打开 `.env`，任选一种填写：

- `GEMINI_API_KEY`，免费申请： https://aistudio.google.com/apikey
- `REA_VLM_BASE_URL`、`REA_VLM_API_KEY`、`REA_VLM_MODEL`，适用于任何支持图片输入的 OpenAI 兼容接口

`.env` 已加入 gitignore。不要提交它，不要把 key 粘贴到聊天里，也不要把 key 写在命令行中。

## 准确率

数据来自原作者的测试集，衡量的是对制作方式的判断，按镜头时长加权：

| | 原始文件（holdout） | 平台下载的二次编码视频 |
|---|---|---|
| 仅用工具（离线、免费） | 99.6% / 98.9% | 88.6% |
| + 视觉模型（Gemini） | 99.6% / 99.8% | 99.6% |
| + agent 目视复核 | 99.6% / 99.8% | 100% |

从 TikTok 等平台下载的视频经过二次压缩，传感器噪声这一证据会被抹掉，所以需要目视检查（模型或 agent）才能回到 99% 以上。详细数据和复现方法见 [eval/RESULTS.md](../eval/RESULTS.md)。

## 这个版本改了什么

- 新增 [scripts/rea-agy.sh](../scripts/rea-agy.sh)：一条命令完成拆解和 agent 复核，某个 agent 失败时按顺序换用下一个
- 没有任何 key、没有 Gemini 或 agy 也能运行
- 新增 [.env.example](../.env.example)，并在 [AGENTS.md](../AGENTS.md) 中加入 key 的使用规则
- 主 README 已重写，先泰语后英语，并加入了我们自己的实例

`i18n/` 中的其他语言 README 都译自主 README，并指向本仓库。

## 文档

- [docs/en/workflow.md](../docs/en/workflow.md)：从安装到复刻方案的完整流程
- [docs/en/what-it-detects.md](../docs/en/what-it-detects.md)：所有可检测的内容
- [docs/en/replicate.md](../docs/en/replicate.md)：如何根据报告复刻
- [docs/en/cases.md](../docs/en/cases.md)：各个示例的详情
- [docs/en/cli.md](../docs/en/cli.md)：CLI 用法
- [docs/en/videomd.md](../docs/en/videomd.md)：VIDEO.md 格式

以上链接的文档均为英文。文档和报告有英文和中文两种语言，用 `rea-video prefs lang en` 可切换为英文。

## 正确使用

rea-video 用来学习视频的结构、节奏和技巧，再用你有权使用的素材重新制作。不要盗用他人的画面、音乐、角色或肖像，并遵守平台关于标注 AI 内容的规定。

## 致谢与许可证

- 原项目：[JuneYaooo/rea-video](https://github.com/JuneYaooo/rea-video)，版权所有 2026 JuneYaooo，Apache 2.0。见 [LICENSE](../LICENSE) 和 [NOTICE](../NOTICE)
- 灵感来自 [REA (Reverse Engineer Anything)](https://github.com/morluto/rea)
- 声音分离使用 [UVR MDX-Net](https://github.com/TRvlvr/model_repo) 和 [BandIt v2](https://github.com/kwatcharasupat/bandit-v2)（权重采用 CC BY-SA 4.0）。两个模型都在首次使用时下载，不包含在本仓库中
