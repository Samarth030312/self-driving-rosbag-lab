# fail_archive_failed_tests_test_run_02_run_02_run_02  —  RED

*fail run · 2,687 messages · 8 topics · 26 s · camera: yes*

## Verdict

- 🔴 `/perception/image_preprocessed` active only 22% of the run (died / mostly idle)
- 🟠 IMU 70 Hz vs 100 Hz firmware target (70% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 69.8 Hz | firmware target 100 Hz → 70% |
| zero topics | 1 | declared but never published |
| low-coverage topics | 5 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_02_run_02_run_02_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_02_run_02_run_02_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/control/command` never published — a node that was expected did not start.
- **IMU transport:** 70 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 22% of the 26 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 1,764 | 69.8 | 78.2 | 33.7 | 42 | 1004 | 2 | 0.98 |
| `/tf` | TFMessage | 508 | 99.8 | 12215.2 | 11.4 | 37 | 55 | 0 | 0.20 |
| `/planning/local_path` | String | 125 | 19.5 | 20.1 | 13.6 | 100 | 126 | 0 | 0.25 |
| `/planning/behavior_state` | String | 101 | 20.0 | 20.0 | 8.3 | 68 | 76 | 0 | 0.20 |
| `/planning/target_speed` | Float32 | 101 | 20.0 | 19.8 | 8.7 | 75 | 76 | 0 | 0.20 |
| `/perception/image_preprocessed` | Image | 87 | 15.2 | 21.1 | 57.8 | 310 | 369 | 2 | 0.22 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
