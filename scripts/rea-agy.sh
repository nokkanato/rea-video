#!/usr/bin/env bash
# rea-agy.sh — one-command rea-video breakdown with fallbacks (Nok, 2026-11-26)
#   1) rea-video decompose — with a VLM if a key is configured, else without one (still works, less accurate)
#   2) an agent CLI does the skill's visual + audio review and apply-review:
#        REA_REVIEWER=auto (default) tries  agy → gemini → claude → codex, moving on when one fails; or pick one / "none"
#      no agent CLI found (or REA_REVIEWER=none) → prints the steps, so the calling agent does the review itself
#   3) prints the summary; the calling session should still spot-check cut boundaries with `rea-video tiles`
#
# Usage: rea-agy.sh <clip.mp4> [outdir] [lang]     (outdir default: ./out/<clip name>, lang default: en)
#
# Keys (never put them in this file, never commit them, never print them):
#   copy .env.example to .env in the repo root and fill ONE of:
#     GEMINI_API_KEY=...                      (free: https://aistudio.google.com/apikey)
#     REA_VLM_BASE_URL / REA_VLM_API_KEY / REA_VLM_MODEL   (any OpenAI-compatible multimodal endpoint)
#   or export them in your shell, or point REA_ENV_FILE at another env file.
#
# Env knobs: REA_REVIEWER (auto tries the next CLI when one fails)  REA_REVIEW_MODEL (only with an explicit REA_REVIEWER)
#            REA_AGY_MODEL  REA_ENV_FILE  REA_REVIEW_TIMEOUT (s, default 1800; agy only — the other CLIs have no timeout flag)
set -euo pipefail

die() { echo "rea-agy: $*" >&2; exit 1; }
[ $# -ge 1 ] || die "usage: rea-agy.sh <clip.mp4> [outdir] [lang]"
[ -f "$1" ] || die "no such file: $1"
command -v rea-video >/dev/null || die "rea-video is not installed — see README (Install) or run scripts/install_skill.sh"

CLIP=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
NAME=$(basename "${CLIP%.*}")
OUT=${2:-./out/$NAME}
LANG_=${3:-en}
REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
SKILL=$REPO/skills/rea-video
TIMEOUT=${REA_REVIEW_TIMEOUT:-1800}

# ---- 1. find the env file and whether a VLM key is set (names only, values are never read out) ----
ENV_FILE=""
for f in "${REA_ENV_FILE:-}" "$REPO/.env" "${XDG_CONFIG_HOME:-$HOME/.config}/rea-video/.env"; do
  [ -n "$f" ] && [ -f "$f" ] && { ENV_FILE=$f; break; }
done
key_set() {  # key_set NAME → true if set in the shell or in ENV_FILE with a real-looking value
  local name=$1
  [ -n "${!name:-}" ] && return 0
  [ -n "$ENV_FILE" ] && grep -qE "^[[:space:]]*(export[[:space:]]+)?${name}=[\"']?[^\"'<[:space:]#]" "$ENV_FILE" \
    && ! grep -qE "^[[:space:]]*(export[[:space:]]+)?${name}=[\"']?(your|xxx|changeme|<)" "$ENV_FILE"
}
VLM=""
if key_set GEMINI_API_KEY || key_set GOOGLE_API_KEY; then VLM="gemini"
elif key_set REA_VLM_API_KEY && key_set REA_VLM_BASE_URL && key_set REA_VLM_MODEL; then VLM="openai-compatible"
fi

mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)
ENV_ARGS=(); [ -n "$ENV_FILE" ] && ENV_ARGS=(--env-file "$ENV_FILE")

echo "[1/3] decompose -> $OUT"
if [ -n "$VLM" ]; then
  echo "  VLM: $VLM (key from ${ENV_FILE:-shell env})"
  rea-video ${ENV_ARGS[@]+"${ENV_ARGS[@]}"} decompose "$CLIP" -o "$OUT" --vlm --lang "$LANG_" > "$OUT/decompose.log" 2>&1 \
    || die "decompose failed — see $OUT/decompose.log"
else
  cat >&2 <<EOF
  ! No VLM key found — running WITHOUT a VLM (shot labels will be rougher; the review step matters more).
    To add one (free): get a key at https://aistudio.google.com/apikey, then
      cp "$REPO/.env.example" "$REPO/.env"   and set GEMINI_API_KEY in it.
    Agents: do not paste the key into chat, commands or files other than that .env.
EOF
  rea-video ${ENV_ARGS[@]+"${ENV_ARGS[@]}"} decompose "$CLIP" -o "$OUT" --lang "$LANG_" > "$OUT/decompose.log" 2>&1 \
    || die "decompose failed — see $OUT/decompose.log"
fi
rea-video summary "$OUT/breakdown.json" | grep -E '^VLM' || true

# ---- 2. review: try each agent CLI in turn until one writes REPLY.md ----
WANT=${REA_REVIEWER:-auto}
if [ "$WANT" = auto ]; then
  CANDS=""; for c in agy gemini claude codex; do command -v "$c" >/dev/null && CANDS="$CANDS $c"; done
  M=""                                       # each reviewer uses its own default model in auto mode
elif [ "$WANT" = none ]; then CANDS=""; M=""
else
  command -v "$WANT" >/dev/null || die "REA_REVIEWER=$WANT but '$WANT' is not on PATH"
  CANDS=" $WANT"; M=${REA_REVIEW_MODEL:-}
fi
AGY_MODEL=${M:-${REA_AGY_MODEL:-gemini-4-neon-high}}

make_prompt() {  # make_prompt REVIEWER
  local hears="LISTEN to the stems in $OUT/stems"
  case $1 in claude|codex)
    hears="you cannot hear audio: judge the stems in $OUT/stems from rea-video's audio analysis (VIDEO.md, breakdown.json, waveforms/spectrograms it wrote) and say plainly in the reply that the audio verdict was not listened to";;
  esac
  echo "Finish a rea-video breakdown. Follow $SKILL/SKILL.md (read it first, plus references/review.md, taxonomy.md, audio.md, output-template.md). The video is $CLIP. decompose has ALREADY been run (with a VLM if the summary's VLM line says so) into $OUT — do NOT re-run decompose. Do: (1) read $OUT/VIDEO.md and 'rea-video summary $OUT/breakdown.json'. (2) Full review: rea-video review $OUT -> actually look at the images (use rea-video tiles for close checks) and $hears -> fill review_answers.json -> rea-video apply-review $OUT --by $1 --lang $LANG_. Judge independently, do not just copy the VLM. Question every shot boundary: check frames right before/after each, and look for cuts hidden inside occlusions (swirls, flashes, whip pans). Fix false-positive overlays and make sure the fix lands in the merged report. If you name a song, say how you know. (3) Write the user-facing reply (per output-template.md, language: $LANG_) to $OUT/REPLY.md. No paid generation or remake. Never print or copy API keys or the contents of any .env file. Then print a short summary: per-shot verdict + confidence, real cuts, audio verdict, unsure points."
}

run_reviewer() {  # run_reviewer NAME — output in review_<name>.log / .err
  local r=$1 p log err dir
  p=$(make_prompt "$r"); log="$OUT/review_$r.log"; err="$OUT/review_$r.err"; dir=$(dirname "$CLIP")
  case $r in
    agy)    agy -p "$p" --model "$AGY_MODEL" --dangerously-skip-permissions --add-dir "$REPO" --add-dir "$dir" \
              --output-format json --print-timeout "${TIMEOUT}s" > "$log" 2> "$err" ;;
    gemini) gemini -p "$p" ${M:+-m "$M"} --yolo --include-directories "$REPO" --include-directories "$dir" \
              -o json > "$log" 2> "$err" ;;
    claude) claude -p "$p" ${M:+--model "$M"} --dangerously-skip-permissions --add-dir "$REPO" "$dir" \
              --output-format json > "$log" 2> "$err" ;;
    codex)  codex exec ${M:+-m "$M"} --full-auto --skip-git-repo-check -C "$OUT" "$p" > "$log" 2> "$err" ;;  # unverified flags
    *)      die "unknown reviewer '$r' (use agy, gemini, claude, codex or none)" ;;
  esac
}

if [ -z "$CANDS" ]; then
  cat <<EOF
[2/3] no agent CLI to run (looked for agy, gemini, claude, codex; REA_REVIEWER=$WANT) — review it yourself:
  If you are an agent reading this: do the review in your own session now —
    1. read $SKILL/SKILL.md and references/review.md, taxonomy.md, audio.md, output-template.md
    2. read $OUT/VIDEO.md and run: rea-video summary "$OUT/breakdown.json"
    3. run: rea-video review "$OUT"   → look at every image it lists (rea-video tiles for close checks), check the stems
    4. fill $OUT/review_answers.json, then: rea-video apply-review "$OUT" --by <your-name> --lang $LANG_
    5. write the reply to $OUT/REPLY.md (output-template.md, language: $LANG_)
  To let this script do it next time, install one of: agy, gemini (npm i -g @google/gemini-cli), claude, codex.
EOF
  echo "Report so far: $OUT/report.html"
  exit 0
fi

cd "$OUT"
for f in REPLY.md review_answers.json; do   # keep the previous run's files, but don't let them steer this run
  [ -f "$OUT/$f" ] && mv "$OUT/$f" "$OUT/${f%.*}.prev.$(date +%Y%m%d-%H%M%S).${f##*.}" && echo "  (moved the earlier $f aside)"
done
cp "$OUT/breakdown.json" "$OUT/.breakdown.pre-review.json"   # each reviewer starts from the same decompose result
DONE=""; TRIED=""
for r in $CANDS; do
  echo "[2/3] review with $r — usually 5–10 min"
  if [ -n "$TRIED" ]; then   # undo the failed reviewer's half-done work so the next one judges independently
    cp "$OUT/.breakdown.pre-review.json" "$OUT/breakdown.json"; rm -f "$OUT/review_answers.json" "$OUT/REPLY.md"
  fi
  set +e; run_reviewer "$r"; RC=$?; set -e
  TRIED="$TRIED $r"
  if [ -f "$OUT/REPLY.md" ]; then DONE=$r; break; fi
  echo "  ! $r did not finish (exit $RC, no REPLY.md) — see $OUT/review_$r.err; trying the next one"
done

echo "[3/3] result"
if [ -n "$DONE" ]; then echo "  reply written by $DONE"
else cp "$OUT/.breakdown.pre-review.json" "$OUT/breakdown.json"; rm -f "$OUT/review_answers.json"   # back to the clean decompose result
     echo "  ! no reviewer finished (tried:$TRIED). Review it yourself: rea-video review \"$OUT\" (steps in $SKILL/SKILL.md)"; fi
rea-video summary "$OUT/breakdown.json" | grep -E '^(Verdict|VLM|# )' || true
echo "Reply: $OUT/REPLY.md   Report: $OUT/report.html   Reviewer logs: $OUT/review_*.log"
echo "Next: spot-check each cut with  rea-video tiles \"$CLIP\" --start <t-0.2> --end <t+0.2> --every 0.042 -o \"$OUT/cut.jpg\""
[ -n "$DONE" ]
