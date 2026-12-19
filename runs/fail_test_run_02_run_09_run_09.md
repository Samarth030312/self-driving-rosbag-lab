# fail_test_run_02_run_09_run_09  —  RED

*fail run · 94,561 messages · 14 topics · 1221 s · camera: yes*

## Verdict

- 🔴 core topic `/control/command` never published (node not active)
- 🔴 core topic `/perception/image_preprocessed` never published (node not active)
- 🔴 no planning topic published — the car was not autonomously planning

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 77.4 Hz | firmware target 100 Hz → 77% |
| zero topics | 12 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_09_run_09_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_09_run_09_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/control/command`, `/perception/image_preprocessed` never published — a node that was expected did not start.
- **IMU transport:** 77 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/microros/imu_raw` was active for 100% of the 1221 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/control/command`
- `/control/command_raw`
- `/microros/ultrasonic_front`
- `/perception/free_space`
- `/perception/image_preprocessed`
- `/perception/lane_geometry`
- `/planning/behavior_state`
- `/planning/local_path`
- `/planning/target_speed`
- `/planning/trajectory`
- `/tf`
- `/vehicle/state`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 94,560 | 77.4 | 80.2 | 7.8 | 30 | 288 | 3 | 1.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
