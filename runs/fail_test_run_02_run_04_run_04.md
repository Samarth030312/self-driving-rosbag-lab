# fail_test_run_02_run_04_run_04  —  RED

*fail run · 24,679 messages · 11 topics · 171 s · camera: yes*

## Verdict

- 🔴 core topic `/perception/image_preprocessed` never published (node not active)
- 🔴 `/control/command` active only 36% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 24% of the run (died / mostly idle)
- 🟠 IMU 47 Hz vs 100 Hz firmware target (47% of design)
- 🟠 largest `/control/command` gap 687 ms exceeds the 500 ms deadman window (2 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 47.2 Hz | firmware target 100 Hz → 47% |
| control max gap | 687 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 3 | declared but never published |
| low-coverage topics | 6 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_04_run_04_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_04_run_04_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/perception/image_preprocessed` never published — a node that was expected did not start.
- **IMU transport:** 47 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/planning/trajectory` was active for 24% of the 171 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/perception/image_preprocessed`
- `/perception/lane_geometry`
- `/perception/objects`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 8,040 | 47.2 | 11140.9 | 73.7 | 367 | 1347 | 178 | 1.00 |
| `/tf` | TFMessage | 6,170 | 97.5 | 13577.4 | 29.4 | 122 | 1064 | 2 | 0.37 |
| `/vehicle/state` | VehicleState | 3,235 | 49.9 | 5406.7 | 34.6 | 141 | 726 | 1 | 0.38 |
| `/control/command` | ControlCommand | 3,104 | 49.9 | 6149.2 | 34.9 | 144 | 687 | 2 | 0.36 |
| `/control/command_raw` | ControlCommand | 3,095 | 49.8 | 5847.1 | 34.6 | 142 | 687 | 2 | 0.36 |
| `/perception/free_space` | FreeSpace | 649 | 10.7 | 27.9 | 539.8 | 503 | 13034 | 25 | 0.36 |
| `/planning/trajectory` | Trajectory | 385 | 9.2 | 20.8 | 695.2 | 348 | 13073 | 6 | 0.24 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
