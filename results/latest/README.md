# Runner comparison

Updated 2026-12-14. All runners: 4 vCPU, x64. Values are p50 (medians).

The summary shows p50 times across successful jobs, in minutes and seconds. Lower is faster. Cache time includes save and restore. Workload times exclude queue time and runner overhead. Queue shows the wait from job creation to runner start for a burst of 15 jobs. Price / min is each provider’s published USD rate per running minute for a 4 vCPU x64 runner, not the cost of a job; Namespace is its overage rate.

RunsOn’s [public dashboard](https://runs-on.com/benchmarks/runners/) lets readers choose build-step, whole-job, or wait-plus-job timing. These build columns use workload phases only; they exclude queue time and runner overhead.

- **Celesto:** this repository's [runner suites](../../docs/suites.md), the [December 14 runs](../2026-12-14/README.md) (one job per suite). No burst run, so no queue time.
- **RunsOn:** its suggested 4 vCPU x64 default, m8a.xlarge on EBS gp3, from [public benchmark data](https://github.com/runs-on-demo/benchmark-public), last 30 days.
- **Other providers:** [runs-on.com public benchmark data](https://github.com/runs-on-demo/benchmark-public), last 30 days. Same workloads and settings, measured by runs-on.com on their accounts.

![p50 workload and queue times by provider; lower is faster](summary-light.svg#gh-light-mode-only)
![p50 workload and queue times by provider; lower is faster](summary-dark.svg#gh-dark-mode-only)

## Cost per run

Estimated cost of one run: the provider’s published price per running minute times its p50 workload time. Lower is cheaper. Billing rounding, queue time and runner overhead are not included, so real invoices differ. *Namespace is its overage rate. RunsOn is its on-demand rate; its benchmark jobs mostly run on cheaper spot instances.

| Provider | Price / min | Rust | Node | Docker | Cache |
| --- | ---: | ---: | ---: | ---: | ---: |
| GitHub | $0.0120 | $0.0482 | $0.0228 | $0.1477 | $0.0117 |
| **Celesto** | $0.0013 | $0.0020 | $0.0010 | $0.0072 | $0.0004 |
| Blacksmith | $0.0080 | $0.0151 | $0.0065 | $0.0417 | $0.0021 |
| Namespace | $0.0120* | $0.0188 | $0.0086 | $0.0544 | $0.0058 |
| RunsOn m8a.xlarge | $0.0044 | $0.0082 | $0.0044 | $0.0385 | $0.0023 |
| Ubicloud | $0.0025 | $0.0074 | $0.0040 | $0.0253 | $0.0049 |
| WarpBuild | $0.0080 | $0.0185 | $0.0099 | $0.0587 | $0.0053 |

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
| CPU single-thread (PassMark) | – | 2,386 | 3,807 ↑ | 3,876 ↑ | 4,595 ↑ | 4,228 ↑ | 3,274 ↑ |
| CPU all cores (PassMark CPU Mark) | – | 6,091 | 13,478 ↑ | 13,749 ↑ | 15,585 ↑ | 11,182 ↑ | 8,506 ↑ |
| CPU all cores (sysbench, events/s) | **24,996 ↑** | 7,177 | 20,218 ↑ | 23,265 ↑ | 26,782 ↑ | 13,204 ↑ | 12,217 ↑ |
| Memory read | **40,866 MiB/s ↑** | 20,499 MiB/s | 37,358 MiB/s ↑ | 31,243 MiB/s ↑ | 44,483 MiB/s ↑ | 36,094 MiB/s ↑ | 30,095 MiB/s ↑ |
| Disk sequential read | **17,686 MiB/s ↑** | 388 MiB/s | 401 MiB/s | 6,459 MiB/s ↑ | 4,979 MiB/s ↑ | 4,066 MiB/s ↑ | 2,678 MiB/s ↑ |
| Disk random write, 4 KiB | **541,274 IOPS ↑** | 9,173 IOPS | 2,992 IOPS ↓ | 212,172 IOPS ↑ | 577,732 IOPS ↑ | 60,937 IOPS ↑ | 40,762 IOPS ↑ |
| Disk write + fsync, 4 KiB | **19,639 IOPS ↑** | 3,696 IOPS | 540 IOPS ↓ | 16,730 IOPS ↑ | 28,052 IOPS ↑ | 3,034 IOPS ↓ | 3,667 IOPS |
| docker pull | **5 s ↑** | 16 s | 5 s ↑ | 7 s ↑ | 3 s ↑ | 11 s ↑ | 14 s ↑ |
| PostgreSQL read-write (pgbench) | **8,915 TPS ↑** | 3,457 TPS | 11,407 TPS ↑ | 11,472 TPS ↑ | 13,733 TPS ↑ | 4,699 TPS ↑ | 2,432 TPS ↓ |

Jobs: Celesto 1, GitHub 10, RunsOn m8a.xlarge 10, Blacksmith 10, Namespace 10, WarpBuild 10, Ubicloud 10. Latest Celesto run: 2026-12-14.
