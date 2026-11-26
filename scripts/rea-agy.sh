#!/usr/bin/env bash
# rea-agy.sh — default rea-video pipeline (Nok, 2026-11-24):
#   1) rea-video decompose with the Gemini Flash VLM (free AI Studio key in ~/Documents/rea-video/.env)
#   2) agy (Gemini 4 Neon High) does the skill's visual + audio review and apply-review
#   3) prints the summary; the calling session should still spot-check cut boundaries with `rea-video tiles`
# Usage: rea-agy.sh <clip.mp4> [outdir] [lang]     (outdir default: ./out/<clip name>, lang default: en)
set -euo pipefail
CLIP=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
NAME=$(basename "${CLIP%.*}")
OUT=${2:-./out/$NAME}
LANG_=${3:-en}
REPO=~/Documents/rea-video
ENV=$REPO/.env
MODEL=${REA_AGY_MODEL:-gemini-4-neon-high}

mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)
echo "[1/3] decompose (+VLM) -> $OUT"
if [ -f "$ENV" ]; then
  rea-video --env-file "$ENV" decompose "$CLIP" -o "$OUT" --vlm --lang "$LANG_" > "$OUT/decompose.log" 2>&1
else
  echo "  (no $ENV: running without VLM)"
  rea-video decompose "$CLIP" -o "$OUT" --lang "$LANG_" > "$OUT/decompose.log" 2>&1
fi
rea-video summary "$OUT/breakdown.json" | grep -E '^VLM' || true

echo "[2/3] agy review ($MODEL) — takes ~7 min"
cd "$OUT"
agy -p "Finish a rea-video breakdown. Follow $REPO/skills/rea-video/SKILL.md (read it first, plus references/review.md, taxonomy.md, audio.md, output-template.md). The video is $CLIP. decompose has ALREADY been run (with a Gemini VLM if the summary's VLM line says so) into $OUT — do NOT re-run decompose. Do: (1) read $OUT/VIDEO.md and 'rea-video summary $OUT/breakdown.json'. (2) Full review: rea-video review $OUT -> actually look at the images (use rea-video tiles for close checks) and LISTEN to the stems in $OUT/stems -> fill review_answers.json -> rea-video apply-review $OUT --by agy-gemini --lang $LANG_. Judge independently, do not just copy the VLM. Question every shot boundary: check frames right before/after each, and look for cuts hidden inside occlusions (swirls, flashes, whip pans). Fix false-positive overlays and make sure the fix lands in the merged report. If you name a song, say how you know. (3) Write the user-facing reply (per output-template.md, language: $LANG_) to $OUT/REPLY.md. No paid generation or remake. Then print a short summary: per-shot verdict + confidence, real cuts, audio verdict, unsure points." \
  --model "$MODEL" --dangerously-skip-permissions --add-dir "$REPO" --add-dir "$(dirname "$CLIP")" \
  --output-format json --print-timeout 1800s > "$OUT/agy_run.json" 2> "$OUT/agy_run.err"

echo "[3/3] result"
python3 -c "import json,sys;d=json.load(open(sys.argv[1]));print(d['status'],round(d.get('duration_seconds',0)),'s',d.get('usage',{}).get('total_tokens'),'tokens')" "$OUT/agy_run.json"
rea-video summary "$OUT/breakdown.json" | grep -E '^(Verdict|VLM|# )'
echo "Reply: $OUT/REPLY.md   Report: $OUT/report.html"
echo "Next: spot-check each cut with  rea-video tiles $CLIP --start <t-0.2> --end <t+0.2> --every 0.042 -o $OUT/cut.jpg"
