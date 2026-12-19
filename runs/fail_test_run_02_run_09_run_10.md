# fail_test_run_02_run_09_run_10  —  AMBER

*fail run · 20,661 messages · 16 topics · 59 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 66%
- 🟠 `/perception/image_preprocessed` coverage 67%
- 🟠 `/planning/trajectory` coverage 67%
- 🟠 IMU 66 Hz vs 100 Hz firmware target (66% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 65.6 Hz | firmware target 100 Hz → 66% |
| control max gap | 277 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 13 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_09_run_10_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_09_run_10_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 66 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 66% of the 59 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 3,840 | 65.6 | 79.2 | 48.4 | 28 | 1012 | 9 | 1.00 |
| `/tf` | TFMessage | 3,831 | 99.6 | 2132.9 | 12.1 | 30 | 269 | 1 | 0.66 |
| `/control/command` | ControlCommand | 1,925 | 50.0 | 50.2 | 10.4 | 33 | 277 | 1 | 0.66 |
| `/vehicle/state` | VehicleState | 1,925 | 50.0 | 50.1 | 9.8 | 36 | 272 | 1 | 0.66 |
| `/control/command_raw` | ControlCommand | 1,923 | 50.0 | 50.2 | 10.3 | 33 | 277 | 1 | 0.66 |
| `/perception/lane_geometry` | LaneGeometry | 1,105 | 28.8 | 29.8 | 15.9 | 75 | 316 | 1 | 0.65 |
| `/perception/image_preprocessed` | Image | 1,103 | 28.3 | 29.9 | 19.5 | 86 | 327 | 2 | 0.67 |
| `/perception/free_space` | FreeSpace | 1,022 | 26.5 | 29.9 | 22.3 | 136 | 272 | 0 | 0.66 |
| `/planning/local_path` | String | 783 | 20.0 | 20.0 | 16.4 | 70 | 308 | 1 | 0.67 |
| `/planning/trajectory` | Trajectory | 782 | 20.0 | 20.0 | 15.4 | 73 | 280 | 0 | 0.67 |
| `/planning/target_speed` | Float32 | 770 | 20.0 | 20.0 | 14.2 | 73 | 265 | 0 | 0.66 |
| `/planning/behavior_state` | String | 769 | 20.0 | 20.0 | 14.1 | 73 | 265 | 0 | 0.66 |
| `/perception/objects` | ObjectArray | 572 | 14.7 | 15.0 | 20.6 | 191 | 272 | 0 | 0.66 |
| `/safety/emergency_stop` | Bool | 310 | 10.0 | 10.0 | 20.5 | 151 | 302 | 0 | 0.53 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
