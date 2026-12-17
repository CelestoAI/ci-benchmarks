# Runner comparison

Updated 2026-12-17. All runners: 4 vCPU, x64. Values are p50 (medians).

The summary shows p50 times across successful jobs, in minutes and seconds. Lower is faster. Cache time includes save and restore. Workload times exclude queue time and runner overhead. Queue shows the wait from job creation to runner start for a burst of 15 jobs. Price / min is each provider’s published USD rate per running minute for a 4 vCPU x64 runner, not the cost of a job; Namespace is its overage rate.

RunsOn’s [public dashboard](https://runs-on.com/benchmarks/runners/) lets readers choose build-step, whole-job, or wait-plus-job timing. These build columns use workload phases only; they exclude queue time and runner overhead.

- **Celesto:** this repository's [runner suites](../../docs/suites.md), the [December 14 runs](../2026-12-14/README.md) (one job per suite; queue from one 15-job burst).
- **RunsOn:** its suggested 4 vCPU x64 default, m8a.xlarge on EBS gp3, from [public benchmark data](https://github.com/runs-on-demo/benchmark-public/tree/7439f1b29b86bd25c4170f62755e7285c5c524f3/results), November 18 – December 17, 2026.
- **Other providers:** [runs-on.com public benchmark data](https://github.com/runs-on-demo/benchmark-public/tree/7439f1b29b86bd25c4170f62755e7285c5c524f3/results), November 18 – December 17, 2026. Same workloads and settings, measured by runs-on.com on their accounts.

![p50 workload and queue times by provider; lower is faster](summary-light.svg#gh-light-mode-only)
![p50 workload and queue times by provider; lower is faster](summary-dark.svg#gh-dark-mode-only)

## Cost per run

Estimated cost of one run: the provider’s published price per running minute times its p50 workload time. Lower is cheaper. Billing rounding, queue time and runner overhead are not included, so real invoices differ. *Namespace is its overage rate. RunsOn is its on-demand rate; its benchmark jobs mostly run on cheaper spot instances.

| Provider | Price / min | Rust | Node | Docker | Cache |
| --- | ---: | ---: | ---: | ---: | ---: |
| **Celesto** | $0.0013 | $0.0020 | $0.0010 | $0.0072 | $0.0004 |
| GitHub | $0.0120 | $0.0476 | $0.0230 | $0.1477 | $0.0122 |
| Blacksmith | $0.0080 | $0.0158 | $0.0069 | $0.0435 | $0.0021 |
| Namespace | $0.0120* | $0.0187 | $0.0086 | $0.0544 | $0.0058 |
| RunsOn m8a.xlarge | $0.0044 | $0.0082 | $0.0044 | $0.0385 | $0.0023 |
| Ubicloud | $0.0025 | $0.0076 | $0.0040 | $0.0259 | $0.0051 |
| WarpBuild | $0.0080 | $0.0183 | $0.0097 | $0.0595 | $0.0052 |

## Rust

Build and test spotify-player.

![Rust: build and test spotify-player](rust-light.svg#gh-light-mode-only)
![Rust: build and test spotify-player](rust-dark.svg#gh-dark-mode-only)

Jobs: Celesto 1, GitHub 9, RunsOn m8a.xlarge 10, Blacksmith 10, Namespace 10, WarpBuild 10, Ubicloud 10. Latest Celesto run: 2026-12-14.

## Node

Install and typecheck opencode.

![Node: install and typecheck opencode](node-light.svg#gh-light-mode-only)
![Node: install and typecheck opencode](node-dark.svg#gh-dark-mode-only)

Jobs: Celesto 1, GitHub 10, RunsOn m8a.xlarge 10, Blacksmith 10, Namespace 10, WarpBuild 10, Ubicloud 10. Latest Celesto run: 2026-12-14.

## Docker

Build the PostHog image.

![Docker: build the PostHog image](docker-light.svg#gh-light-mode-only)
![Docker: build the PostHog image](docker-dark.svg#gh-dark-mode-only)

Jobs: Celesto 1, GitHub 10, RunsOn m8a.xlarge 10, Blacksmith 10, Namespace 9, WarpBuild 10, Ubicloud 10. Latest Celesto run: 2026-12-14.

## Cache

Save and restore 4 GiB.

![Cache: save and restore 4 GiB](cache-light.svg#gh-light-mode-only)
![Cache: save and restore 4 GiB](cache-dark.svg#gh-dark-mode-only)

Jobs: Celesto 1, GitHub 10, RunsOn m8a.xlarge 10, Blacksmith 10, Namespace 10, WarpBuild 10, Ubicloud 10. Latest Celesto run: 2026-12-14.

## Hardware

Higher is better, except `docker pull`. ↑ / ↓: better / worse than GitHub by more than 10 %.

| | **Celesto** | GitHub | RunsOn m8a.xlarge | Blacksmith | Namespace | WarpBuild | Ubicloud |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| CPU single-thread (PassMark) | – | 2,398 | 3,805 ↑ | 3,880 ↑ | 4,592 ↑ | 4,171 ↑ | 3,628 ↑ |
| CPU all cores (PassMark CPU Mark) | – | 6,163 | 13,509 ↑ | 13,750 ↑ | 15,493 ↑ | 11,015 ↑ | 9,403 ↑ |
| CPU all cores (sysbench, events/s) | **24,996 ↑** | 8,152 | 20,213 ↑ | 22,897 ↑ | 26,587 ↑ | 13,081 ↑ | 12,247 ↑ |
| Memory read | **40,866 MiB/s ↑** | 21,140 MiB/s | 37,332 MiB/s ↑ | 38,087 MiB/s ↑ | 44,386 MiB/s ↑ | 35,860 MiB/s ↑ | 33,003 MiB/s ↑ |
| Disk sequential read | **17,686 MiB/s ↑** | 391 MiB/s | 401 MiB/s | 7,281 MiB/s ↑ | 4,695 MiB/s ↑ | 4,356 MiB/s ↑ | 2,761 MiB/s ↑ |
| Disk random write, 4 KiB | **541,274 IOPS ↑** | 8,764 IOPS | 2,992 IOPS ↓ | 206,213 IOPS ↑ | 574,614 IOPS ↑ | 99,587 IOPS ↑ | 42,923 IOPS ↑ |
| Disk write + fsync, 4 KiB | **19,639 IOPS ↑** | 3,617 IOPS | 540 IOPS ↓ | 19,632 IOPS ↑ | 26,191 IOPS ↑ | 4,065 IOPS ↑ | 5,377 IOPS ↑ |
| docker pull | **5 s ↑** | 17 s | 5 s ↑ | 7 s ↑ | 3 s ↑ | 11 s ↑ | 13 s ↑ |
| PostgreSQL read-write (pgbench) | **8,915 TPS ↑** | 2,943 TPS | 16,943 TPS ↑ | 13,499 TPS ↑ | 13,609 TPS ↑ | 4,498 TPS ↑ | 2,467 TPS ↓ |

Jobs: Celesto 1, GitHub 11, RunsOn m8a.xlarge 11, Blacksmith 11, Namespace 11, WarpBuild 11, Ubicloud 11. Latest Celesto run: 2026-12-14.
