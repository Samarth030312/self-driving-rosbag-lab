# fail_test_run_02_run_10_run_13  —  AMBER

*fail run · 82,684 messages · 16 topics · 225 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 78%
- 🟠 `/perception/image_preprocessed` coverage 77%
- 🟠 `/planning/trajectory` coverage 78%
- 🟠 IMU 51 Hz vs 100 Hz firmware target (51% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 51.1 Hz | firmware target 100 Hz → 51% |
| control max gap | 378 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 13 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_10_run_13_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_10_run_13_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 51 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 77% of the 225 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 17,451 | 99.9 | 251.4 | 10.9 | 28 | 378 | 2 | 0.78 |
| `/microros/imu_raw` | Imu | 11,438 | 51.1 | 58.3 | 45.4 | 33 | 1010 | 26 | 1.00 |
| `/vehicle/state` | VehicleState | 8,738 | 50.0 | 50.0 | 6.6 | 30 | 378 | 2 | 0.78 |
| `/control/command` | ControlCommand | 8,734 | 50.0 | 50.0 | 7.4 | 33 | 378 | 2 | 0.78 |
| `/control/command_raw` | ControlCommand | 8,729 | 50.0 | 50.0 | 7.2 | 33 | 378 | 2 | 0.78 |
| `/perception/lane_geometry` | LaneGeometry | 3,762 | 21.8 | 27.1 | 28.2 | 144 | 407 | 3 | 0.77 |
| `/perception/image_preprocessed` | Image | 3,755 | 21.8 | 27.1 | 28.3 | 145 | 413 | 3 | 0.77 |
| `/planning/local_path` | String | 3,510 | 20.0 | 20.0 | 10.0 | 63 | 405 | 2 | 0.78 |
| `/planning/behavior_state` | String | 3,495 | 20.0 | 20.0 | 9.8 | 62 | 404 | 2 | 0.78 |
| `/planning/target_speed` | Float32 | 3,495 | 20.0 | 20.0 | 9.9 | 62 | 404 | 2 | 0.78 |
| `/perception/free_space` | FreeSpace | 3,024 | 17.3 | 28.8 | 53.9 | 297 | 683 | 34 | 0.78 |
| `/planning/trajectory` | Trajectory | 3,018 | 17.2 | 19.9 | 21.2 | 105 | 408 | 2 | 0.78 |
| `/perception/objects` | ObjectArray | 1,860 | 11.0 | 14.5 | 48.1 | 269 | 470 | 5 | 0.75 |
| `/safety/emergency_stop` | Bool | 1,674 | 10.0 | 10.0 | 13.0 | 112 | 416 | 0 | 0.74 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
