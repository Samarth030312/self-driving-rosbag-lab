# fail_test_run_02_run_10_run_14  —  RED

*fail run · 76,986 messages · 16 topics · 686 s · camera: yes*

## Verdict

- 🔴 `/control/command` active only 21% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 21% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 21% of the run (died / mostly idle)
- 🟠 IMU 52 Hz vs 100 Hz firmware target (52% of design)
- 🟠 largest `/control/command` gap 18322 ms exceeds the 500 ms deadman window (4 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 51.9 Hz | firmware target 100 Hz → 52% |
| control max gap | 18322 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 13 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_10_run_14_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_10_run_14_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 52 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 21% of the 686 s recording; the stack was mostly idle or died before the end.
- **Synchronized stalls (data quality):** ~4-6 gaps land on 5 independent topics at the *same* instants (avg worst gap ~17842 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/microros/ultrasonic_front`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 35,543 | 51.9 | 63.4 | 25.9 | 50 | 1016 | 32 | 1.00 |
| `/tf` | TFMessage | 9,920 | 68.5 | 712.7 | 267.8 | 31 | 18264 | 5 | 0.21 |
| `/control/command` | ControlCommand | 5,104 | 35.2 | 50.0 | 359.9 | 42 | 18322 | 4 | 0.21 |
| `/control/command_raw` | ControlCommand | 5,101 | 35.2 | 50.1 | 360.1 | 41 | 18322 | 4 | 0.21 |
| `/vehicle/state` | VehicleState | 4,980 | 34.4 | 50.2 | 377.7 | 43 | 18277 | 5 | 0.21 |
| `/planning/local_path` | String | 2,184 | 14.9 | 20.0 | 480.6 | 78 | 16128 | 4 | 0.21 |
| `/planning/trajectory` | Trajectory | 2,180 | 14.9 | 20.0 | 482.4 | 88 | 16161 | 5 | 0.21 |
| `/perception/image_preprocessed` | Image | 2,171 | 14.9 | 27.0 | 543.6 | 187 | 18119 | 6 | 0.21 |
| `/perception/lane_geometry` | LaneGeometry | 2,153 | 14.9 | 27.1 | 555.6 | 183 | 18412 | 6 | 0.21 |
| `/planning/behavior_state` | String | 2,043 | 14.1 | 20.0 | 569.0 | 84 | 18332 | 4 | 0.21 |
| `/planning/target_speed` | Float32 | 2,043 | 14.1 | 20.0 | 569.0 | 86 | 18332 | 4 | 0.21 |
| `/perception/free_space` | FreeSpace | 1,696 | 11.7 | 28.4 | 624.3 | 286 | 18282 | 18 | 0.21 |
| `/perception/objects` | ObjectArray | 1,127 | 7.8 | 14.5 | 785.5 | 275 | 18934 | 5 | 0.21 |
| `/safety/emergency_stop` | Bool | 740 | 5.4 | 10.0 | 1378.0 | 153 | 25480 | 4 | 0.20 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
