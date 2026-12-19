# fail_test_run_02_run_10_run_12  —  RED

*fail run · 202,542 messages · 16 topics · 1849 s · camera: yes*

## Verdict

- 🔴 `/control/command` active only 7% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 7% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 7% of the run (died / mostly idle)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 77.9 Hz | firmware target 100 Hz → 78% |
| control max gap | 431 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 13 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_10_run_12_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_10_run_12_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 78 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 7% of the 1849 s recording; the stack was mostly idle or died before the end.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 144,072 | 77.9 | 81.4 | 16.1 | 20 | 1015 | 76 | 1.00 |
| `/tf` | TFMessage | 13,318 | 99.8 | 500.2 | 12.0 | 31 | 440 | 2 | 0.07 |
| `/control/command` | ControlCommand | 6,671 | 50.0 | 50.4 | 9.6 | 44 | 431 | 2 | 0.07 |
| `/vehicle/state` | VehicleState | 6,668 | 50.0 | 50.3 | 9.8 | 44 | 441 | 2 | 0.07 |
| `/control/command_raw` | ControlCommand | 6,667 | 50.0 | 50.3 | 9.4 | 43 | 431 | 2 | 0.07 |
| `/perception/image_preprocessed` | Image | 3,760 | 28.1 | 29.9 | 18.0 | 92 | 466 | 5 | 0.07 |
| `/perception/lane_geometry` | LaneGeometry | 3,756 | 28.2 | 29.9 | 17.1 | 88 | 451 | 4 | 0.07 |
| `/perception/free_space` | FreeSpace | 3,702 | 27.7 | 29.9 | 16.7 | 100 | 439 | 2 | 0.07 |
| `/planning/local_path` | String | 2,685 | 20.0 | 20.0 | 15.2 | 92 | 476 | 2 | 0.07 |
| `/planning/trajectory` | Trajectory | 2,684 | 20.0 | 20.0 | 14.4 | 85 | 457 | 2 | 0.07 |
| `/planning/behavior_state` | String | 2,667 | 20.0 | 20.0 | 14.2 | 82 | 449 | 2 | 0.07 |
| `/planning/target_speed` | Float32 | 2,667 | 20.0 | 20.0 | 14.3 | 84 | 450 | 2 | 0.07 |
| `/perception/objects` | ObjectArray | 1,966 | 14.7 | 15.0 | 19.6 | 135 | 458 | 2 | 0.07 |
| `/safety/emergency_stop` | Bool | 1,258 | 10.0 | 10.0 | 20.0 | 156 | 430 | 0 | 0.07 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
