### Setup sched-ext

```
paru -S scx-scheds scx-tools
```

usage:

```
# just run one of these with sudo
# [11:08] starfish | scx_rusty --help
# scx_beerland  (command)  scx_cosmos  (command)  scx_forge    (command)  scx_mavd     (command)  scx_panda        (command)
# scx_bpfland   (command)  scx_eevdf   (command)  scx_lavd     (command)  scx_mlfq     (command)  scx_pandemonium  (command)
# scx_cake      (command)  scx_flash   (command)  scx_layered  (command)  scx_nitosis  (command)  scx_rusty        (command)
# scx_chaos     (command)  scx_flow    (command)  scx_loader   (command)  scx_p2dq     (command)  scx_tickless     (command)

sudo scx_rusty
```

| Scheduler      | Scheduling policy                                 | Best for                                                   | Key trait                                                                                                                                                                                                                         |
| -------------- | ------------------------------------------------- | ---------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `scx_lavd`     | Virtual deadline based on **latency criticality** | Gaming, handhelds, latency-critical interactive apps       | Measures how latency-sensitive each task is from its wake/block patterns; critical tasks get shorter deadlines. Built by Igalia for Valve/Steam Deck. Supports `--performance`, `--autopower`, core compaction.                   |
| `scx_bpfland`  | **Vruntime** + interactivity bonus                | General desktop, mixed workloads                           | Classifies tasks as interactive (many voluntary context switches) vs. regular; prioritizes interactive ones with a starvation guard. L2/L3-cache-aware placement. Power profile management. Simpler and lower overhead than LAVD. |
| `scx_rusty`    | Load-weighted **domain** balancing                | Many-core servers, NUMA boxes, throughput                  | Partitions CPUs by LLC/NUMA domain, keeps threads in their domain for cache locality. No latency tuning — maximizes aggregate throughput.                                                                                         |
| `scx_rustland` | User-space policy (ring-buffer dispatch)          | Experimentation, custom policies                           | The BPF layer is a thin dispatcher; all policy lives in a Rust daemon. Higher per-event overhead but easy to modify.                                                                                                              |
| `scx_flash`    | Fairness + predictable performance                | Workloads where you want stable, predictable per-task time | Aims for fairness and tail-latency predictability rather than raw interactivity.                                                                                                                                                  |
| `scx_p2dq`     | Priority + dual-queue                             | General purpose, balanced                                  | Simpler than LAVD; separates high-priority from regular tasks with two queues.                                                                                                                                                    |
| `scx_layered`  | Per-layer (cgroup) policy                         | Containers, per-group CPU budgets                          | You assign cgroups to "layers" and each layer gets its own scheduling policy.                                                                                                                                                     |
| `scx_cake`     | Cake (fair share)                                 | General desktop/gaming                                     | A newer entrant; fair-share with interactive boost.                                                                                                                                                                               |

| Workload                                  | Best pick                 | Why                                                                                                                                                                                |
| ----------------------------------------- | ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Gaming (CPU-bound, frame-time spikes)** | `scx_lavd`                | Minimises 1% low FPS and frame-time variance; Meta now uses it in production data centres for the same reason (tail latency matters)                                               |
| **Desktop / interactive UI**              | `scx_bpfland`             | Lighter weight, cache-aware placement, good interactivity without gaming-specific tuning; supports `--partial` hybrid mode                                                         |
| **Server / compile / throughput**         | `scx_rusty` or just EEVDF | In a June 2026 independent benchmark, EEVDF was tied for fastest on compile/stress workloads while `scx_lavd` was ~8% slower. `scx_rusty` excels on many-core / multi-socket boxes |
| **Multi-tenant / cgroup isolation**       | `scx_layered`             | TOML-declared layers with guaranteed CPU per tenant                                                                                                                                |
| **Audio / XR soft-real-time**             | `scx_cosmos`              | Deadline-based, locality-optimised                                                                                                                                                 |

misc:

```
# show sched-ext run
cat /sys/kernel/sched_ext/state
# what type sched-ext run
cat /sys/kernel/sched_ext/root/ops
```
