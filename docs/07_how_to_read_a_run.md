# How to read a run from first principles

You open a run. Is it good? Here is the exact reasoning the per-run reports follow, so you can do it
yourself on any recording — ours or your own future RoboRacer runs.

## The five questions, in order

### 1. Did every expected node show up? (presence)
Open the run's topic table. A topic that is **declared but has 0 messages** is a node that was
expected but never published — the loudest failure signal there is. In the dataset's failure set you
will find runs where only `/microros/imu_raw` and the raw camera are alive and the entire
`perception → planning → control` chain is zero. That is not a driving run; it is a recording of a
pipeline that never started. Always check presence before anything else.

> Related: lifecycle `*_node/transition_event` topics with 0 messages mean the managed nodes never
> went **active**. Presence failures and lifecycle failures usually travel together.

### 2. Did each topic run at the rate it should? (rate)
Compare the measured rate against the design intent:

| Topic | Expected | Source of the expectation |
|---|---|---|
| `/microros/imu_raw` | ~100 Hz | STM32 firmware reads the BNO085 at 100 Hz |
| `/control/command_raw` / `/control/command` | ~50 Hz | Brain control timer |
| perception + planning topics | ~15–24 Hz | Brain node timers, paced by the camera |
| camera color/depth | ~24 Hz | RealSense configuration |

A rate well under target that is *steady* usually means a transport limit (e.g. the micro-ROS serial
agent can't carry 100 Hz, so IMU lands at ~88). A rate that **collapses partway** means the producer
is choking — follow it upstream.

### 3. Was it steady, or did it stutter? (jitter + tails)
Low mean rate can still be fine; high jitter never is. Look at `jitter_ms` and especially `dt_p99_ms`
and `dt_max_ms`. A control loop with a clean mean but a 300 ms `p99` is a loop that occasionally
hangs — and on a moving car, occasional is what crashes it.

### 4. Did anything drop out? (gaps + coverage)
`n_gaps`, `gap_frac` and `coverage` answer this. Two readings matter most:
- **Coverage < 1 on a core topic** → the node died before the run ended.
- **A gap > 0.5 s on `/control/command`** → the STM32 **deadman fired** and the car was forced to
  neutral at that instant (see the [micro-ROS primer](02_microros_primer.md)). Cross-reference the
  timestamp with the camera and planning panels in Foxglove to see *why* the command stopped.

### 5. Could the camera actually see? (vision quality)
For camera runs, the Tier-3 report gives per-frame **brightness** (exposure), **focus** (Laplacian
variance — low = blurry), **motion**, and **freeze** counts (identical consecutive frames = a stalled
stream). A perception stack fed dark, blurry or frozen frames will "fail" in a way that looks like a
planning bug unless you check the input first. Garbage in, garbage out — verify the eyes before you
blame the brain.

## Putting it together: the one-paragraph verdict

A run is **green** when every expected topic is present, each near its target rate, with low jitter,
full coverage, no deadman-length gaps on control, and clean camera frames. It is **amber** when one
non-critical topic is gappy or slightly slow. It is **red** when a core topic is absent, coverage
collapses, or the deadman fired. Every per-run report ends with that verdict and the one or two
numbers that decided it — and now you can argue with it, because you know where every number came
from.

## The reflex that makes you good at this
> **Eyeball in Foxglove → form a hypothesis → confirm it with a number from the report.**
Never trust a single pretty plot, and never trust a single statistic without watching the moment it
describes. The truth is where the picture and the number agree.
