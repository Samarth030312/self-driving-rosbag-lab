# fail_test_run_02_run_04_run_05  —  RED

*fail run · 12,974 messages · 11 topics · 87 s · camera: yes*

## Verdict

- 🔴 `/control/command` active only 25% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 26% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 26% of the run (died / mostly idle)
- 🟠 IMU 53 Hz vs 100 Hz firmware target (53% of design)
- 🟠 largest `/control/command` gap 567 ms exceeds the 500 ms deadman window (1 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 52.9 Hz | firmware target 100 Hz → 53% |
| control max gap | 567 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 0 | declared but never published |
| low-coverage topics | 9 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_04_run_05_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_04_run_05_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 53 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 25% of the 87 s recording; the stack was mostly idle or died before the end.

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 4,605 | 52.9 | 92.6 | 59.5 | 364 | 1003 | 95 | 1.00 |
| `/tf` | TFMessage | 2,136 | 99.1 | 6863.6 | 17.4 | 43 | 566 | 1 | 0.25 |
| `/perception/lane_geometry` | LaneGeometry | 1,134 | 52.7 | 442.1 | 29.1 | 90 | 634 | 1 | 0.25 |
| `/vehicle/state` | VehicleState | 1,079 | 50.0 | 50.4 | 19.9 | 57 | 567 | 1 | 0.25 |
| `/control/command` | ControlCommand | 1,078 | 50.0 | 51.4 | 19.9 | 62 | 567 | 1 | 0.25 |
| `/control/command_raw` | ControlCommand | 1,078 | 50.0 | 51.2 | 20.0 | 61 | 567 | 1 | 0.25 |
| `/perception/image_preprocessed` | Image | 588 | 25.7 | 29.6 | 32.5 | 139 | 641 | 1 | 0.26 |
| `/perception/free_space` | FreeSpace | 520 | 25.9 | 29.8 | 33.5 | 126 | 574 | 2 | 0.23 |
| `/planning/trajectory` | Trajectory | 453 | 19.8 | 20.0 | 30.1 | 113 | 574 | 1 | 0.26 |
| `/perception/objects` | ObjectArray | 302 | 14.1 | 14.9 | 41.5 | 159 | 606 | 2 | 0.24 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
