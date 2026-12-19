# fail_test_run_02_run_01_run_01  —  AMBER

*fail run · 75,081 messages · 16 topics · 193 s · camera: yes*

## Verdict

- 🟠 IMU 43 Hz vs 100 Hz firmware target (43% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 42.6 Hz | firmware target 100 Hz → 43% |
| control max gap | 219 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_01_run_01_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_01_run_01_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 43 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 92% of the 193 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 17,790 | 99.9 | 7076.1 | 12.5 | 51 | 166 | 0 | 0.92 |
| `/vehicle/state` | VehicleState | 8,895 | 50.0 | 50.2 | 10.8 | 64 | 178 | 0 | 0.92 |
| `/control/command` | ControlCommand | 8,890 | 49.9 | 50.5 | 12.4 | 65 | 219 | 0 | 0.92 |
| `/control/command_raw` | ControlCommand | 8,888 | 49.9 | 50.6 | 12.2 | 64 | 219 | 0 | 0.92 |
| `/microros/imu_raw` | Imu | 8,220 | 42.6 | 85.7 | 80.3 | 361 | 1049 | 198 | 1.00 |
| `/planning/behavior_state` | String | 3,559 | 20.0 | 20.0 | 14.4 | 98 | 219 | 0 | 0.92 |
| `/planning/target_speed` | Float32 | 3,559 | 20.0 | 20.0 | 14.6 | 97 | 219 | 0 | 0.92 |
| `/planning/local_path` | String | 3,315 | 18.5 | 20.0 | 157.3 | 110 | 9049 | 3 | 0.93 |
| `/planning/trajectory` | Trajectory | 3,029 | 16.9 | 19.8 | 165.6 | 144 | 9076 | 3 | 0.93 |
| `/perception/image_preprocessed` | Image | 2,875 | 16.3 | 22.0 | 47.9 | 246 | 501 | 12 | 0.92 |
| `/perception/free_space` | FreeSpace | 2,533 | 14.2 | 27.9 | 196.1 | 434 | 9043 | 72 | 0.92 |
| `/safety/emergency_stop` | Bool | 1,706 | 10.0 | 10.0 | 14.5 | 152 | 250 | 0 | 0.88 |
| `/perception/objects` | ObjectArray | 1,307 | 7.6 | 9.8 | 99.8 | 593 | 954 | 18 | 0.90 |
| `/perception/lane_geometry` | LaneGeometry | 514 | 2.9 | 18.1 | 694.1 | 3001 | 3758 | 111 | 0.91 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
