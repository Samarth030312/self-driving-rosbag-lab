# fail_archive_failed_tests_test_run_01_run_08  —  AMBER

*fail run · 8,962 messages · 11 topics · 40 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 69%
- 🟠 `/perception/image_preprocessed` coverage 69%
- 🟠 `/planning/trajectory` coverage 70%
- 🟠 IMU 61 Hz vs 100 Hz firmware target (61% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 61.4 Hz | firmware target 100 Hz → 61% |
| control max gap | 209 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 8 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_08_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_08_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 61 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 69% of the 40 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 2,738 | 99.6 | 23648.5 | 14.6 | 63 | 209 | 0 | 0.69 |
| `/microros/imu_raw` | Imu | 2,450 | 61.4 | 78.5 | 52.6 | 77 | 998 | 7 | 0.99 |
| `/control/command` | ControlCommand | 1,374 | 49.8 | 52.3 | 16.6 | 84 | 209 | 0 | 0.69 |
| `/perception/free_space` | FreeSpace | 584 | 21.2 | 28.4 | 49.1 | 208 | 779 | 3 | 0.69 |
| `/planning/local_path` | String | 550 | 19.5 | 20.0 | 26.6 | 135 | 312 | 2 | 0.70 |
| `/planning/trajectory` | Trajectory | 415 | 14.7 | 18.7 | 37.8 | 184 | 301 | 0 | 0.70 |
| `/perception/image_preprocessed` | Image | 397 | 14.3 | 18.8 | 51.8 | 286 | 476 | 4 | 0.69 |
| `/perception/lane_geometry` | LaneGeometry | 260 | 9.5 | 10.1 | 38.2 | 240 | 275 | 0 | 0.68 |
| `/perception/objects` | ObjectArray | 193 | 7.1 | 8.3 | 100.5 | 471 | 735 | 1 | 0.68 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
