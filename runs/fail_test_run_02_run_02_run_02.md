# fail_test_run_02_run_02_run_02  —  RED

*fail run · 37,762 messages · 16 topics · 174 s · camera: yes*

## Verdict

- 🔴 `/microros/imu_raw` active only 49% of the run (died / mostly idle)
- 🟠 `/control/command` coverage 76%
- 🟠 `/perception/image_preprocessed` coverage 77%
- 🟠 `/planning/trajectory` coverage 77%
- 🟠 IMU 48 Hz vs 100 Hz firmware target (48% of design)
- 🟠 largest `/control/command` gap 35217 ms exceeds the 500 ms deadman window (3 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 48.1 Hz | firmware target 100 Hz → 48% |
| control max gap | 35217 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 14 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_02_run_02_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_02_run_02_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 48 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/microros/imu_raw` was active for 49% of the 174 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 9,651 | 72.8 | 10086.6 | 361.3 | 102 | 35433 | 3 | 0.76 |
| `/control/command` | ControlCommand | 4,863 | 36.7 | 456.6 | 505.6 | 120 | 35217 | 3 | 0.76 |
| `/control/command_raw` | ControlCommand | 4,856 | 36.7 | 433.6 | 506.5 | 121 | 35256 | 3 | 0.76 |
| `/vehicle/state` | VehicleState | 4,855 | 36.6 | 379.9 | 509.2 | 122 | 35444 | 3 | 0.76 |
| `/microros/imu_raw` | Imu | 4,086 | 48.1 | 6139.8 | 65.2 | 356 | 1052 | 87 | 0.49 |
| `/planning/behavior_state` | String | 1,940 | 14.7 | 20.3 | 804.6 | 170 | 35446 | 2 | 0.76 |
| `/planning/target_speed` | Float32 | 1,940 | 14.7 | 20.1 | 804.6 | 171 | 35446 | 2 | 0.76 |
| `/planning/trajectory` | Trajectory | 1,169 | 8.7 | 19.9 | 1140.6 | 209 | 33682 | 5 | 0.77 |
| `/planning/local_path` | String | 1,089 | 8.4 | 19.6 | 1269.8 | 203 | 33303 | 6 | 0.74 |
| `/perception/free_space` | FreeSpace | 1,019 | 7.7 | 22.4 | 1267.6 | 394 | 35361 | 16 | 0.76 |
| `/safety/emergency_stop` | Bool | 824 | 6.6 | 10.0 | 1491.5 | 226 | 42897 | 1 | 0.72 |
| `/perception/image_preprocessed` | Image | 728 | 5.5 | 8.0 | 1264.8 | 446 | 34157 | 5 | 0.77 |
| `/perception/objects` | ObjectArray | 432 | 3.3 | 5.8 | 1764.3 | 991 | 36667 | 8 | 0.76 |
| `/perception/lane_geometry` | LaneGeometry | 309 | 2.3 | 9.1 | 2155.3 | 3970 | 36313 | 40 | 0.76 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
