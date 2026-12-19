# fail_archive_failed_tests_test_run_01_run_06  —  AMBER

*fail run · 12,534 messages · 11 topics · 56 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 78%
- 🟠 `/perception/image_preprocessed` coverage 80%
- 🟠 `/planning/trajectory` coverage 77%
- 🟠 IMU 58 Hz vs 100 Hz firmware target (58% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 58.0 Hz | firmware target 100 Hz → 58% |
| control max gap | 313 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 7 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_06_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_06_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 58 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/planning/trajectory` was active for 77% of the 56 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 4,347 | 99.0 | 47375.4 | 23.1 | 102 | 309 | 1 | 0.78 |
| `/microros/imu_raw` | Imu | 3,268 | 58.0 | 17438.6 | 62.3 | 113 | 1096 | 13 | 1.00 |
| `/control/command` | ControlCommand | 2,209 | 50.0 | 504.2 | 29.8 | 126 | 313 | 1 | 0.78 |
| `/planning/local_path` | String | 806 | 17.3 | 21.6 | 122.3 | 193 | 3330 | 2 | 0.82 |
| `/planning/trajectory` | Trajectory | 673 | 15.5 | 18.6 | 51.3 | 248 | 422 | 3 | 0.77 |
| `/perception/free_space` | FreeSpace | 350 | 8.4 | 12.2 | 117.8 | 497 | 766 | 8 | 0.73 |
| `/perception/lane_geometry` | LaneGeometry | 310 | 7.0 | 7.3 | 63.9 | 323 | 396 | 0 | 0.78 |
| `/perception/image_preprocessed` | Image | 308 | 6.8 | 7.1 | 93.7 | 421 | 689 | 0 | 0.80 |
| `/perception/objects` | ObjectArray | 262 | 6.0 | 6.7 | 93.1 | 478 | 565 | 0 | 0.77 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
