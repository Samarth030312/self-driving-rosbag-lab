# fail_archive_failed_tests_test_run_01_run_04  —  AMBER

*fail run · 6,281 messages · 11 topics · 35 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 52%
- 🟠 `/perception/image_preprocessed` coverage 50%
- 🟠 `/planning/trajectory` coverage 56%
- 🟠 IMU 65 Hz vs 100 Hz firmware target (65% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 64.9 Hz | firmware target 100 Hz → 65% |
| control max gap | 209 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 8 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_04_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_04_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 65 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 50% of the 35 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 2,305 | 64.9 | 4035.6 | 45.5 | 108 | 1041 | 5 | 1.00 |
| `/tf` | TFMessage | 1,825 | 99.1 | 43811.6 | 22.2 | 96 | 247 | 0 | 0.52 |
| `/control/command` | ControlCommand | 921 | 49.9 | 457.6 | 28.9 | 111 | 209 | 0 | 0.52 |
| `/planning/local_path` | String | 376 | 19.1 | 21.0 | 35.3 | 167 | 267 | 0 | 0.55 |
| `/planning/trajectory` | Trajectory | 345 | 17.4 | 20.8 | 46.2 | 189 | 460 | 2 | 0.56 |
| `/perception/free_space` | FreeSpace | 163 | 9.0 | 12.5 | 111.2 | 538 | 636 | 3 | 0.51 |
| `/perception/image_preprocessed` | Image | 121 | 6.7 | 6.8 | 65.0 | 281 | 466 | 0 | 0.50 |
| `/perception/lane_geometry` | LaneGeometry | 121 | 6.7 | 6.9 | 53.6 | 291 | 341 | 0 | 0.51 |
| `/perception/objects` | ObjectArray | 103 | 5.8 | 6.5 | 72.5 | 387 | 408 | 0 | 0.49 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
