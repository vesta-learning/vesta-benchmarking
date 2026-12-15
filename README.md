# Vesta Benchmarking

[![Checks](https://github.com/vesta-learning/vesta-benchmarking/actions/workflows/quality.yml/badge.svg?branch=main)](https://github.com/vesta-learning/vesta-benchmarking/actions/workflows/quality.yml) [![Vesta](https://img.shields.io/github/v/release/vesta-learning/vesta?label=Vesta)](https://github.com/vesta-learning/vesta/releases/latest) [![License](https://img.shields.io/badge/license-GPLv3-blue)](LICENSE) [![subs2srs](https://img.shields.io/badge/subs2srs-C%23-7952b3)](benchmarking_against_subs2srs/subs2srs_source_code)

[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-%E2%9D%A4-ea4aaa?logo=github&style=flat)](https://github.com/sponsors/pierspad) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-Donate-yellow?logo=buymeacoffee)](https://buymeacoffee.com/pierspad) [![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-ff5e5b?logo=ko-fi)](https://ko-fi.com/pierspad)

| Question | What runs | Where to look |
|---|---|---|
| Does batching snapshots change Vesta’s output or speed? | One Vesta Rust binary with batching off and on. Python checks note fields and MP3/WebP bytes before comparing times. | [Native A/B runner](benchmarking/snapshot_batch/README.md) |
| How does Vesta compare with subs2srs? | Vesta and the original C# generation code driven by a [headless harness](benchmarking_against_subs2srs/subs2srs-headless). Their encoding defaults differ. | [Original subs2srs source](benchmarking_against_subs2srs/subs2srs_source_code/subs2srs) · [Results](benchmarking_against_subs2srs/results/summary.md) |

## Quick start

On Linux, install Git, Bash, stable Rust with Cargo, a C/C++ toolchain, pkg-config, OpenSSL development headers, FFmpeg with FFprobe, Mono with `mcs` and `mono`, and Python 3 with venv. The first build downloads Rust dependencies. The subs2srs sources are included.

```bash
git clone --branch v1.5.1 --depth 1 https://github.com/vesta-learning/vesta.git
git clone https://github.com/vesta-learning/vesta-benchmarking.git
cd vesta-benchmarking
python3 -m venv .venv
.venv/bin/python -m pip install matplotlib
./smoke.sh
```

The smoke test uses four subtitle cues from Vesta’s included Detour clip. Expect one verified native pair and five comparison rows, each with four audio clips, snapshots and videos. The script prints the result paths under `../vesta-benchmark-results/`. These tiny samples check correctness. Use repeated runs on longer media for speed measurements.

## Published results

[![Total generation time across eight films: Vesta saves about 95 minutes compared with subs2srs](https://raw.githubusercontent.com/vesta-learning/vesta/v1.5.1/docs/benchmark_totals.svg)](https://github.com/vesta-learning/vesta/blob/v1.5.1/docs/BENCHMARK_REPORT.md)

**Eight films, 12,859 input subtitles, audio + snapshots + video clips.** On an AMD Ryzen 7 5800X at 16 workers, deck generation finished in **30 minutes** instead of **2 hours 6 minutes** with subs2srs — about **95 minutes saved (76%)**. A worker bounds concurrent media jobs rather than pinning CPU cores.

subs2srs and Vesta use different encoding defaults and produce different card counts, so treat this as a practical runtime comparison rather than an equal-quality test. Separately, **480 native A/B runs** verified Rust WebP snapshot batching: **15.3% less total runtime** for audio + snapshots + `.apkg` with identical media and note fields.

[Full report](https://github.com/vesta-learning/vesta/blob/v1.5.1/docs/BENCHMARK_REPORT.md) · [Native A/B measurements](https://github.com/vesta-learning/vesta/blob/v1.5.1/docs/BENCHMARK_NATIVE.md)

## Full measurements

Set `VESTA_ROOT` to an absolute Vesta checkout path if the repositories are not siblings. Put matching video and subtitle files in Vesta’s `Test_Subs/FILM/`, for example `Film.mp4`, `Film-en.srt` and `Film-it.srt`. Run `./benchmarking/snapshot_batch/run-benchmark.sh --dry-run` to inspect the native matrix. Follow the [measurement protocol](docs/BENCHMARK_STEPS.md) and [subs2srs guide](benchmarking_against_subs2srs/README.md) for full runs. The full comparison rewrites the tracked results, so use a clean checkout.

## Contributing

Include the exact Vesta revision, hardware, input characteristics, run counts and output checks with results. Keep private media and local paths out of commits.

## LLM Disclosure

OpenAI Codex assisted with the migration, scripts and documentation.

## License

Vesta benchmark code is distributed under [GPL v3](LICENSE). The [original subs2srs sources](benchmarking_against_subs2srs/subs2srs_source_code) retain their authors’ notices and [GPL license](benchmarking_against_subs2srs/subs2srs_source_code/gpl.txt).
