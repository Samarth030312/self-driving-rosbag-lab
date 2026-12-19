# fail_test_run_02_run_10_run_11  —  AMBER

*fail run · 27,709 messages · 16 topics · 95 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 51%
- 🟠 `/perception/image_preprocessed` coverage 52%
- 🟠 `/planning/trajectory` coverage 52%
- 🟠 IMU 69 Hz vs 100 Hz firmware target (69% of design)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 69.1 Hz | firmware target 100 Hz → 69% |
| control max gap | 75 ms | deadman = 500 ms (ok) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 13 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_10_run_11_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_10_run_11_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 69 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 51% of the 95 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 6,475 | 69.1 | 79.8 | 41.0 | 31 | 1022 | 11 | 0.99 |
| `/tf` | TFMessage | 4,830 | 100.0 | 436.2 | 11.0 | 38 | 74 | 0 | 0.51 |
| `/vehicle/state` | VehicleState | 2,416 | 50.0 | 50.1 | 6.4 | 43 | 74 | 0 | 0.51 |
| `/control/command` | ControlCommand | 2,415 | 50.0 | 50.4 | 7.0 | 43 | 75 | 0 | 0.51 |
| `/control/command_raw` | ControlCommand | 2,411 | 50.0 | 50.2 | 6.7 | 41 | 75 | 0 | 0.51 |
| `/perception/image_preprocessed` | Image | 1,402 | 28.4 | 29.9 | 14.9 | 77 | 335 | 1 | 0.52 |
| `/perception/lane_geometry` | LaneGeometry | 1,392 | 28.8 | 30.0 | 10.9 | 73 | 126 | 0 | 0.51 |
| `/perception/free_space` | FreeSpace | 1,331 | 27.5 | 29.9 | 14.2 | 101 | 200 | 0 | 0.51 |
| `/planning/trajectory` | Trajectory | 992 | 20.0 | 20.0 | 8.2 | 76 | 127 | 0 | 0.52 |
| `/planning/local_path` | String | 990 | 20.0 | 20.0 | 8.5 | 76 | 110 | 0 | 0.52 |
| `/planning/behavior_state` | String | 966 | 20.0 | 20.0 | 8.2 | 76 | 127 | 0 | 0.51 |
| `/planning/target_speed` | Float32 | 966 | 20.0 | 20.0 | 8.6 | 78 | 127 | 0 | 0.51 |
| `/perception/objects` | ObjectArray | 714 | 14.8 | 15.0 | 11.9 | 127 | 213 | 0 | 0.51 |
| `/safety/emergency_stop` | Bool | 408 | 10.0 | 10.0 | 8.2 | 131 | 143 | 0 | 0.43 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
