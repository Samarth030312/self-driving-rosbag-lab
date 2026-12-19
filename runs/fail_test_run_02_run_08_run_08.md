# fail_test_run_02_run_08_run_08  —  RED

*fail run · 4,235 messages · 8 topics · 56 s · camera: no*

## Verdict

- 🔴 core topic `/control/command` never published (node not active)
- 🔴 no planning topic published — the car was not autonomously planning

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 75.1 Hz | firmware target 100 Hz → 75% |
| zero topics | 6 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_08_run_08_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_08_run_08_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/control/command`, `/perception/image_preprocessed` never published — a node that was expected did not start.
- **IMU transport:** 75 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/microros/imu_raw` was active for 100% of the 56 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/control/command`
- `/microros/ultrasonic_front`
- `/perception/free_space`
- `/planning/trajectory`
- `/tf`
- `/vehicle/state`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 4,234 | 75.1 | 79.5 | 13.5 | 46 | 727 | 1 | 1.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
