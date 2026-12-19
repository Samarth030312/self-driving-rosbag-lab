# fail_archive_failed_tests_test_run_01_run_07  —  AMBER

*fail run · 6,769 messages · 11 topics · 30 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 67%
- 🟠 `/perception/image_preprocessed` coverage 68%
- 🟠 `/planning/trajectory` coverage 73%
- 🟠 IMU 62 Hz vs 100 Hz firmware target (62% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 61.5 Hz | firmware target 100 Hz → 62% |
| control max gap | 52 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 8 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_07_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_07_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 62 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 67% of the 30 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 2,018 | 100.0 | 1426.0 | 10.8 | 36 | 58 | 0 | 0.67 |
| `/microros/imu_raw` | Imu | 1,827 | 61.5 | 76.7 | 52.0 | 39 | 1016 | 5 | 0.98 |
| `/control/command` | ControlCommand | 1,003 | 49.7 | 50.4 | 8.2 | 44 | 52 | 0 | 0.67 |
| `/planning/trajectory` | Trajectory | 437 | 19.8 | 20.0 | 7.6 | 89 | 102 | 0 | 0.73 |
| `/planning/local_path` | String | 435 | 19.8 | 20.1 | 10.4 | 94 | 106 | 0 | 0.72 |
| `/perception/free_space` | FreeSpace | 399 | 19.7 | 28.2 | 50.2 | 253 | 520 | 4 | 0.67 |
| `/perception/image_preprocessed` | Image | 329 | 15.9 | 19.4 | 40.4 | 235 | 303 | 1 | 0.68 |
| `/perception/lane_geometry` | LaneGeometry | 189 | 9.5 | 10.2 | 32.2 | 249 | 339 | 0 | 0.65 |
| `/perception/objects` | ObjectArray | 131 | 6.6 | 8.1 | 99.2 | 451 | 510 | 0 | 0.65 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
