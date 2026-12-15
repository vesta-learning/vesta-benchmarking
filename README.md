# Vesta Benchmarking

Reproduce the native snapshot batching A/B test and compare Vesta with subs2srs. Start with [Vesta](https://github.com/vesta-learning/vesta) and this repository checked out side by side.

```bash
git clone https://github.com/vesta-learning/vesta.git
git clone https://github.com/vesta-learning/vesta-benchmarking.git
cd vesta-benchmarking
./benchmarking/snapshot_batch/run-benchmark.sh --dry-run
```

Set `VESTA_ROOT` to an absolute checkout path for a different directory layout. Provide your own media under `$VESTA_ROOT/Test_Subs/FILM`. Neither the media nor private configuration is distributed here.

- [Setup and measurement protocol](docs/BENCHMARK_STEPS.md)
- [Native A/B runner](benchmarking/snapshot_batch/README.md)
- [Full pipeline comparison](benchmarking_against_subs2srs/README.md) and [recorded results](benchmarking_against_subs2srs/results/summary.md)

## Contributing

Include the exact Vesta revision, hardware, input characteristics, run counts and output checks with results. Keep private media and local paths out of commits.

## LLM disclosure

OpenAI Codex assisted with the migration, scripts and documentation.

## License

Vesta benchmark code is distributed under [GPL v3](LICENSE). The [original subs2srs sources](benchmarking_against_subs2srs/subs2srs_source_code) retain their authors’ notices and [GPL license](benchmarking_against_subs2srs/subs2srs_source_code/gpl.txt).
