# Overall findings — what 32 runs tell us

These conclusions come from the automated analysis of **32 recordings** (8 on-track runs + 24
earlier/failure tests), ~96 GB, processed on an HPC cluster. Every number below is reproducible from
the per-run CSVs in [runs/](../runs/). Three systemic problems dominate — and all three are about the
**recording and transport plumbing**, not the autonomy algorithms. That is the most important lesson
here: *before you tune a planner, make sure the data feeding and recording it is sound.*

## Finding 1 — The IMU never reaches its rate (systemic, ~40% short)

The STM32 firmware reads the BNO085 and publishes at **100 Hz**. Across the eight on-track runs the
recorded `/microros/imu_raw` rate was:

| | run06 | run07 | run08 | run09 | run10 | run11 | run13 | avg |
|---|---|---|---|---|---|---|---|---|
| IMU Hz (target 100) | ~61–68 | ~58 | ~63 | ~66–68 | ~59 | ~68 | ~60 | **~60 Hz** |

A steady shortfall this large is not the sensor — the sensor is fine at 100 Hz on the board. It is
the **micro-ROS serial-agent link or the recorder** failing to carry/commit every sample. The fusion
and control loops are therefore running on ~60% of the IMU data they were designed for.

> **Action for RoboRacer:** profile the micro-ROS agent transport (baud / USB-CDC throughput, agent
> history depth), and record IMU rate as a pre-drive health gate. If 100 Hz can't be sustained to the
> recorder, it may not be sustained to fusion either.

## Finding 2 — Synchronized stalls: the recorder is hurting the data (and maybe the car)

In run after run, **~1.2–2.1 s gaps appear on control, planning, perception and vehicle-state at the
*same instants*** — e.g. run06 has exactly 27 gaps on each of those unrelated topics. Independent
nodes do not fail in lockstep; one shared resource does. The signature points to the **Jetson
stalling on disk I/O or CPU while writing the bag** (full camera + perception streams to storage).

```mermaid
flowchart LR
  A["heavy recording: camera + perception to disk"] --> B["Jetson disk/CPU saturates"]
  B --> C["all publishers/recorder block for ~1-2 s"]
  C --> D["synchronized gaps across every topic"]
  C --> E["gap > 500 ms on /control/command"]
  E --> F["exceeds STM32 deadman -> car forced to neutral (if real)"]
```

**14 of 32 runs** have at least one `/control/command` gap longer than the firmware's **500 ms
deadman window**. If those gaps reflect real command loss (not just a recorder hiccup), the car was
forced to neutral mid-run — exactly the kind of intermittent lurch that looks like a "planning bug"
but isn't. This cannot be settled from the bag alone; it needs the on-board control log. Either way:

> **Action for RoboRacer:** record to the NVMe SSD, not the SD card; record a *reduced* topic set
> (drop raw depth/duplicate image streams) during real drives; and keep the recorder off the
> control-critical core. Re-check these gaps after that change — if they vanish, they were recorder
> artefacts; if they remain, there is a real compute-saturation problem to fix before speed goes up.

## Finding 3 — Coverage varies: some "runs" are mostly setup time

Control-loop **coverage** (fraction of the recording the topic was actually alive) ranged from
**0.44 (run07) and 0.52 (run08)** up to **0.99 (run09, run10)**. The low-coverage runs are long
recordings (run07 = 381 s, run08 = 274 s) that are mostly the car sitting idle during setup, with
short bursts of autonomy. When you benchmark, trim to the active window — otherwise averages are
diluted by dead time. The per-run activity-timeline charts show this at a glance.

## Finding 4 — The camera was fine; this rules out a whole class of causes

A per-frame computer-vision pass over the seven on-track MCAP runs (600+ sampled frames each) found
the image stream **healthy**: brightness ~107–109 (mid-exposed, not washed out or dark), **dark-frame
fraction ≈0**, **zero frozen/duplicate frames**, and blur low everywhere (worst was run07 at ~5% —
and run07 is the longest, lowest-coverage run, so some blur is expected). This matters because it
**eliminates "bad vision" as the explanation** for the stalls and coverage gaps: the sensor and image
path were delivering usable frames. The problem is downstream — in *moving and recording* the data on
time, not in *capturing* it. When you debug, don't chase the camera; chase the transport and the
recorder.

## The failure set is mostly subtle, not catastrophic

Of the 24 earlier/failure-test bags, only **2 produced no planning output at all** (the lifecycle
nodes never went active — a true "pipeline never started"; see any run whose `*_node/transition_event`
topics are all zero). The rest *did* run the stack and failed for narrower reasons — perfect teaching
cases for distinguishing "nothing started" from "it ran but mis-behaved".

## The rate ceiling you cannot buy your way out of

The camera and everything derived from it run at ~24 Hz, so the whole sense→act pipeline updates at
best ~24 times a second, and worst-case reaction latency is bounded by the sum of stage periods
(≈160 ms; see the [rate math](04_rate_and_frequency_math.md)). You raise autonomy headroom by lifting
the **slowest** stage (the camera/perception path), not the already-fast control loop.

## One-line summary for the team

> The autonomy stack is recorded at ~60% IMU rate with periodic 1–2 s system-wide stalls that breach
> the 500 ms deadman in nearly half the runs. **Fix the storage/transport path first** (fast disk,
> trimmed topics, profiled micro-ROS link); only then are planner/perception metrics trustworthy.

*Every claim here links back to a measured number in [runs/](../runs/). Disagree? Open the CSV.*
