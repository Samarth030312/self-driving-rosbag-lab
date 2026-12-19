# fail_test_run_02_run_07_run_07  —  AMBER

*fail run · 17,084 messages · 16 topics · 42 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 83%
- 🟠 `/perception/image_preprocessed` coverage 83%
- 🟠 `/planning/trajectory` coverage 83%
- 🟠 IMU 47 Hz vs 100 Hz firmware target (47% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 46.6 Hz | firmware target 100 Hz → 47% |
| control max gap | 148 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_07_run_07_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_07_run_07_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 47 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/planning/trajectory` was active for 83% of the 42 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 3,424 | 99.7 | 2996.3 | 11.3 | 35 | 139 | 0 | 0.82 |
| `/microros/imu_raw` | Imu | 1,942 | 46.6 | 88.3 | 70.8 | 360 | 1004 | 44 | 1.00 |
| `/control/command` | ControlCommand | 1,737 | 50.1 | 50.7 | 8.2 | 43 | 148 | 0 | 0.83 |
| `/control/command_raw` | ControlCommand | 1,735 | 50.0 | 50.5 | 8.0 | 44 | 148 | 0 | 0.83 |
| `/vehicle/state` | VehicleState | 1,722 | 50.0 | 50.3 | 7.7 | 42 | 139 | 0 | 0.83 |
| `/perception/image_preprocessed` | Image | 994 | 28.7 | 30.0 | 12.5 | 75 | 162 | 0 | 0.83 |
| `/perception/lane_geometry` | LaneGeometry | 991 | 28.7 | 29.8 | 12.5 | 76 | 162 | 0 | 0.83 |
| `/perception/free_space` | FreeSpace | 963 | 27.8 | 29.9 | 13.4 | 82 | 167 | 0 | 0.83 |
| `/planning/behavior_state` | String | 685 | 20.0 | 20.0 | 9.4 | 77 | 150 | 0 | 0.82 |
| `/planning/target_speed` | Float32 | 685 | 20.0 | 20.0 | 9.7 | 77 | 149 | 0 | 0.82 |
| `/planning/trajectory` | Trajectory | 679 | 19.7 | 20.0 | 11.7 | 100 | 179 | 0 | 0.83 |
| `/planning/local_path` | String | 676 | 19.6 | 20.0 | 14.3 | 100 | 286 | 0 | 0.83 |
| `/perception/objects` | ObjectArray | 506 | 14.7 | 14.9 | 16.3 | 135 | 284 | 0 | 0.82 |
| `/safety/emergency_stop` | Bool | 344 | 10.0 | 10.0 | 17.0 | 127 | 318 | 0 | 0.82 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
