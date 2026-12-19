# fail_archive_failed_tests_test_run_01_run_03  —  AMBER

*fail run · 6,843 messages · 11 topics · 31 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 72%
- 🟠 `/perception/image_preprocessed` coverage 74%
- 🟠 `/planning/trajectory` coverage 76%
- 🟠 IMU 64 Hz vs 100 Hz firmware target (64% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 64.2 Hz | firmware target 100 Hz → 64% |
| control max gap | 218 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 8 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_03_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_03_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 64 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 72% of the 31 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 2,233 | 99.4 | 49724.0 | 22.8 | 97 | 218 | 0 | 0.72 |
| `/microros/imu_raw` | Imu | 2,002 | 64.2 | 18386.1 | 50.5 | 121 | 1011 | 4 | 1.00 |
| `/control/command` | ControlCommand | 1,119 | 49.8 | 542.8 | 29.2 | 125 | 218 | 0 | 0.72 |
| `/planning/trajectory` | Trajectory | 447 | 18.8 | 22.3 | 39.0 | 189 | 242 | 0 | 0.76 |
| `/planning/local_path` | String | 435 | 18.1 | 22.2 | 45.9 | 186 | 494 | 2 | 0.77 |
| `/perception/free_space` | FreeSpace | 213 | 9.6 | 13.7 | 104.9 | 480 | 649 | 5 | 0.71 |
| `/perception/image_preprocessed` | Image | 141 | 6.1 | 6.5 | 94.6 | 461 | 527 | 0 | 0.74 |
| `/perception/lane_geometry` | LaneGeometry | 139 | 6.2 | 6.5 | 70.0 | 311 | 372 | 0 | 0.71 |
| `/perception/objects` | ObjectArray | 113 | 5.1 | 5.9 | 122.7 | 664 | 789 | 0 | 0.70 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
