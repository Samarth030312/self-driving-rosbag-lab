# fail_archive_failed_tests_test_run_01_run_09  —  RED

*fail run · 13,604 messages · 11 topics · 81 s · camera: yes*

## Verdict

- 🔴 `/control/command` active only 42% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 34% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 44% of the run (died / mostly idle)
- 🟠 IMU 68 Hz vs 100 Hz firmware target (68% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 68.0 Hz | firmware target 100 Hz → 68% |
| control max gap | 92 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 8 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_09_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_09_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 68 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 34% of the 81 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 5,509 | 68.0 | 78.1 | 36.1 | 36 | 1008 | 9 | 1.00 |
| `/tf` | TFMessage | 3,390 | 100.0 | 9367.4 | 11.9 | 41 | 91 | 0 | 0.42 |
| `/control/command` | ControlCommand | 1,683 | 49.7 | 50.5 | 10.8 | 55 | 92 | 0 | 0.42 |
| `/planning/trajectory` | Trajectory | 706 | 19.6 | 20.0 | 12.2 | 100 | 170 | 0 | 0.45 |
| `/planning/local_path` | String | 701 | 19.5 | 20.0 | 15.9 | 108 | 157 | 0 | 0.44 |
| `/perception/free_space` | FreeSpace | 600 | 17.7 | 26.7 | 54.3 | 292 | 502 | 7 | 0.42 |
| `/perception/image_preprocessed` | Image | 473 | 16.9 | 19.3 | 30.9 | 159 | 282 | 0 | 0.34 |
| `/perception/lane_geometry` | LaneGeometry | 288 | 8.5 | 9.1 | 47.0 | 246 | 597 | 1 | 0.42 |
| `/perception/objects` | ObjectArray | 253 | 7.5 | 9.4 | 101.0 | 512 | 805 | 3 | 0.41 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
