#!/usr/bin/env bash
# Exercise both pipelines without touching a user's results or config.local.sh.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
export VESTA_ROOT="$(cd -- "${VESTA_ROOT:-$root/../vesta}" && pwd -P)"
fixture="$VESTA_ROOT/Test_Subs/fixtures/detour/detour_clip_90s"
for tool in cargo mono mcs ffmpeg ffprobe python3; do
  command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
if [[ -x "$root/.venv/bin/python3" ]]; then export PATH="$root/.venv/bin:$PATH"; fi
python3 -c 'import matplotlib'
mkdir -p "$root/../vesta-benchmark-results"
out="$(mktemp -d "$root/../vesta-benchmark-results/smoke.XXXXXXXX")"
echo "Smoke test output: $out"
export BENCH_MEDIA_DIR="$out/media"
mkdir "$BENCH_MEDIA_DIR"
cp "$fixture.mp4" "$BENCH_MEDIA_DIR/Detour.mp4"
for lang in en it; do
  awk 'BEGIN{RS="";ORS="\n\n"} NR<=4' "${fixture}_$lang.srt" > "$BENCH_MEDIA_DIR/Detour-$lang.srt"
done
suite=benchmarking_against_subs2srs
mkdir -p "$out/$suite/subs2srs-headless" "$out/docs"
cp -R "$root/$suite/"{lib,report,subs2srs_source_code,config.sh,[1-4]_*.sh} "$out/$suite/"
cp "$root/$suite/subs2srs-headless/"*.cs "$out/$suite/subs2srs-headless/"
cd "$out"
"./$suite/1_compile_subs2srs.sh"
"./$suite/2_compile_vesta.sh"
python3 "$root/benchmarking/snapshot_batch/verify_native.py" --input "$BENCH_MEDIA_DIR" \
  --output "$out/native" --profiles default --sizes all --sparse 0 --repetitions 1 --jobs 2
echo 'vesta_JOBS=2' > "$suite/config.local.sh"
REPEATS=1 "./$suite/3_run_benchmarks.sh"
python3 - "$suite/results/results.csv" <<'PY'
import csv, sys
with open(sys.argv[1]) as f:
    rows = list(csv.DictReader(f))
expected = {("subs2srs","tsv"), ("single","tsv"), ("single","apkg"), ("max","tsv"), ("max","apkg")}
if len(rows) != 5 or {(r["variant"], r["format"]) for r in rows} != expected:
    raise SystemExit("Missing benchmark rows")
for r in rows:
    if any(int(r[k]) != 4 for k in ("audio", "snapshots", "video")):
        raise SystemExit(f"Missing media in {r}")
PY
test -s "$suite/results/summary.md"
echo "Passed. See $out/native/summary.md and $out/$suite/results/results.csv"
