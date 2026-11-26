# rea-video：给 Agent 的说明

- 第一次使用：运行 `bash scripts/install_skill.sh`（安装 CLI 并把 skill 链接到常见 agent 目录；需要 ffmpeg、Python ≥ 3.10），再 `rea-video --help` 确认。
- 用户要拆解视频、判断制作方式、标真实素材、拆音乐音效、复刻时，**先读 `skills/rea-video/SKILL.md`**，按里面的流程做，并复核低置信镜头。
- 仓库分工：
  - `skills/rea-video/`：给 agent 用的 skill（流程 + references），只写怎么用，不放开发文档
  - `rea_video/`：CLI 和拆解逻辑；模型能力地图在 `rea_video/capabilities/`，capsule-cinema 对接脚本在 `rea_video/integrations/`
  - `docs/`：给人看的文档；`docs/dev/` 是开发文档（扩充评测集、加拍法维度）
  - `eval/`：本地评测集（只有 `eval/RESULTS.md` 进仓库）；`tests/`：本地测试；两者都在 .gitignore 里，不进仓库
- 开发约定：
  - 开发环境：`pip install -e ".[ocr,dev]"`（dev 带 pytest 和 jsonschema，测试和能力地图校验要用）
  - 规则改动后跑 `python3 -m pytest -q` 和 `rea-video eval eval/labels.yaml` / `eval/holdout*.yaml`，结果更新到 `eval/RESULTS.md`
  - 能力地图改完跑 `python3 scripts/validate_capabilities.py --matrix`
- 不要提交任何密钥；VLM 配置通过 `--env-file` 读取。

## rea-agy.sh — one-command breakdown with fallbacks (Nok's fork)
- Run: `bash scripts/rea-agy.sh <clip.mp4> [outdir] [lang]`. It decomposes, then hands the review to an agent CLI (`agy` → `gemini` → `claude` → `codex`, moving on when one fails; pick one with `REA_REVIEWER=`). Exits 1 if no reviewer finished.
- **No VLM key?** It still runs without a VLM and prints how to add one. Ask the user to put the key in `.env` themselves (`cp .env.example .env`). Never ask for the key in chat, put it in a command line, write it anywhere but `.env`, or print `.env`.
- **No agent CLI** (or `REA_REVIEWER=none`)? The script stops after decompose and prints the review steps. If you are an agent, do those steps yourself in your own session (read SKILL.md, `rea-video review`, fill `review_answers.json`, `apply-review`, write `REPLY.md`).
- Claude / Codex can't hear audio. They base the audio verdict on rea-video's analysis and must say in the reply that it wasn't listened to. agy / Gemini can listen to the stems.
