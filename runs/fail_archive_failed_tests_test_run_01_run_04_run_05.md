# fail_archive_failed_tests_test_run_01_run_04_run_05  —  AMBER

*fail run · 18,041 messages · 11 topics · 73 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 90%
- 🟠 `/perception/image_preprocessed` coverage 89%
- 🟠 IMU 53 Hz vs 100 Hz firmware target (53% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 53.5 Hz | firmware target 100 Hz → 53% |
| control max gap | 400 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_04_run_05_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_04_run_05_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 53 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 89% of the 73 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 6,525 | 99.2 | 51918.4 | 21.8 | 91 | 400 | 1 | 0.90 |
| `/microros/imu_raw` | Imu | 3,919 | 53.5 | 14404.5 | 71.7 | 109 | 1167 | 19 | 1.00 |
| `/control/command` | ControlCommand | 3,283 | 49.9 | 265.7 | 27.9 | 107 | 400 | 1 | 0.90 |
| `/planning/trajectory` | Trajectory | 1,244 | 18.7 | 21.4 | 38.2 | 178 | 396 | 2 | 0.90 |
| `/planning/local_path` | String | 1,213 | 18.2 | 20.7 | 49.4 | 188 | 1045 | 5 | 0.91 |
| `/perception/free_space` | FreeSpace | 608 | 9.3 | 13.6 | 108.3 | 470 | 777 | 19 | 0.89 |
| `/perception/image_preprocessed` | Image | 443 | 6.8 | 7.4 | 98.3 | 454 | 546 | 0 | 0.89 |
| `/perception/lane_geometry` | LaneGeometry | 441 | 6.8 | 6.9 | 66.5 | 340 | 402 | 0 | 0.88 |
| `/perception/objects` | ObjectArray | 364 | 5.6 | 6.5 | 105.2 | 510 | 762 | 0 | 0.88 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
