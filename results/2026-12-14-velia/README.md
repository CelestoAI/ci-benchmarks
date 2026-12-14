# December 14 Celesto runs on a Velia host

Run date: **December 14, 2026**. We ran the [runner suites](../../docs/suites.md) once each on Celesto Large (4 vCPU, 16 GB, x64), with every job placed on one Velia New York host (AMD Ryzen 9 9950X). While the suites ran, the host took no jobs from other customers. These are single runs on an otherwise empty host, so they show what the hardware can do, not what a busy production host will give.

The runs went one at a time from `main` at `64e5f59`. Burst was not run: its 15 jobs need 60 vCPUs, more than one host holds.

## Workload results

Workload seconds, excluding queue time and runner overhead. Lower is faster. The November 14 column is Celesto's entry in the [November 14 comparison](../2026-11-14-latest-run/README.md).

| Suite | Dec 14, Velia | Nov 14, Celesto | Queue | Run |
|---|---:|---:|---:|---|
| Rust | 1m 32s | 2m 54s | 7s | [49288630515](https://github.com/CelestoAI/ci-benchmarks/actions/runs/49288630515) |
| Node | 43s | 1m 19s | 6s | [49289046863](https://github.com/CelestoAI/ci-benchmarks/actions/runs/49289046863) |
| Docker | 5m 22s | 9m 14s | 7s | [49289391185](https://github.com/CelestoAI/ci-benchmarks/actions/runs/49289391185) |
| Cache save + restore | 17s | 41s | 7s | [49290568547](https://github.com/CelestoAI/ci-benchmarks/actions/runs/49290568547) |

Phases: Rust `cargo test` 54s and the two `cargo clippy` passes 23s and 6s; Node `bun install` 8s and typecheck 32s; Docker build 4m 59s; cache save 9s and restore 8s.

## Hardware

From run [49290810297](https://github.com/CelestoAI/ci-benchmarks/actions/runs/49290810297).

| Measurement | Dec 14, Velia | Nov 14, Celesto |
|---|---:|---:|
| CPU all-core (sysbench) | 24,996 events/s | 11,804 events/s |
| CPU single-thread (sysbench) | 6,290 events/s | — |
| Memory read | 40,866 MiB/s | 22,642 MiB/s |
| Disk sequential read | 17,686 MiB/s | 1,918 MiB/s |
| Disk random write 4 KiB | 541,274 IOPS | 446 IOPS |
| Disk write + fsync 4 KiB | 19,639 IOPS | 5,822 IOPS |
| Docker image pull | 5 s | 8 s |
| PostgreSQL read/write | 8,915 TPS | 7,223 TPS |

The PassMark group returned no score in this run. Disk metrics are measured inside the runner VM.

## Data

[`snapshot.json`](snapshot.json) holds each run's `results.json` artifact unchanged.
