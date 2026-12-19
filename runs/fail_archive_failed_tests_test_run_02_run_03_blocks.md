# fail_archive_failed_tests_test_run_02_run_03_blocks  —  RED

*fail run · 5,021 messages · 8 topics · 58 s · camera: yes*

## Verdict

- 🔴 `/perception/image_preprocessed` active only 8% of the run (died / mostly idle)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 74.1 Hz | firmware target 100 Hz → 74% |
| zero topics | 1 | declared but never published |
| low-coverage topics | 5 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_02_run_03_blocks_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_02_run_03_blocks_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/control/command` never published — a node that was expected did not start.
- **IMU transport:** 74 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 8% of the 58 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 4,208 | 74.1 | 78.2 | 17.1 | 39 | 995 | 3 | 0.98 |
| `/tf` | TFMessage | 446 | 100.2 | 7640.9 | 11.2 | 34 | 60 | 0 | 0.08 |
| `/planning/local_path` | String | 131 | 20.0 | 20.0 | 15.0 | 84 | 159 | 0 | 0.11 |
| `/planning/behavior_state` | String | 89 | 20.0 | 19.9 | 10.5 | 80 | 86 | 0 | 0.08 |
| `/planning/target_speed` | Float32 | 89 | 20.0 | 19.9 | 10.1 | 75 | 79 | 0 | 0.08 |
| `/perception/image_preprocessed` | Image | 57 | 11.4 | 20.1 | 114.8 | 537 | 737 | 3 | 0.09 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
