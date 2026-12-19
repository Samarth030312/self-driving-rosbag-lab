# fail_archive_failed_tests_test_run_01_run_02  —  AMBER

*fail run · 25,394 messages · 11 topics · 101 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 82%
- 🟠 `/perception/image_preprocessed` coverage 81%
- 🟠 `/planning/trajectory` coverage 82%
- 🟠 IMU 59 Hz vs 100 Hz firmware target (59% of design)
- 🟠 largest `/control/command` gap 642 ms exceeds the 500 ms deadman window (2 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 59.4 Hz | firmware target 100 Hz → 59% |
| control max gap | 642 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_run_01_run_02_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_run_01_run_02_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 59 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 81% of the 101 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 8,202 | 99.8 | 12932.9 | 14.9 | 41 | 660 | 3 | 0.81 |
| `/microros/imu_raw` | Imu | 5,947 | 59.4 | 77.9 | 57.1 | 52 | 1017 | 22 | 0.99 |
| `/control/command` | ControlCommand | 4,094 | 49.8 | 51.2 | 16.4 | 53 | 642 | 2 | 0.81 |
| `/planning/local_path` | String | 1,620 | 19.7 | 20.0 | 23.5 | 102 | 660 | 2 | 0.81 |
| `/perception/free_space` | FreeSpace | 1,591 | 19.4 | 28.1 | 60.7 | 308 | 758 | 19 | 0.81 |
| `/planning/trajectory` | Trajectory | 1,272 | 15.5 | 19.1 | 34.4 | 143 | 660 | 2 | 0.81 |
| `/perception/image_preprocessed` | Image | 1,248 | 15.2 | 18.2 | 41.3 | 243 | 660 | 4 | 0.81 |
| `/perception/lane_geometry` | LaneGeometry | 851 | 10.4 | 10.7 | 36.5 | 179 | 660 | 2 | 0.81 |
| `/perception/objects` | ObjectArray | 568 | 6.9 | 8.8 | 110.6 | 522 | 862 | 3 | 0.81 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
