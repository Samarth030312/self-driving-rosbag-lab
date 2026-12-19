# fail_test_run_02_run_06_run_07  —  RED

*fail run · 33,819 messages · 11 topics · 169 s · camera: yes*

## Verdict

- 🔴 `/microros/imu_raw` active only 42% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 21% of the run (died / mostly idle)
- 🟠 IMU 51 Hz vs 100 Hz firmware target (51% of design)
- 🟠 largest `/control/command` gap 53232 ms exceeds the 500 ms deadman window (1 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 50.6 Hz | firmware target 100 Hz → 51% |
| control max gap | 53232 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 0 | declared but never published |
| low-coverage topics | 4 | node ended before the run did |

![topic rates](../charts/fail/fail_test_run_02_run_06_run_07_hz.png)

![activity timeline](../charts/fail/fail_test_run_02_run_06_run_07_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 51 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 21% of the 169 s recording; the stack was mostly idle or died before the end.

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 9,826 | 64.7 | 1292.0 | 541.8 | 29 | 53707 | 1 | 0.90 |
| `/control/command` | ControlCommand | 4,936 | 32.5 | 50.0 | 757.4 | 35 | 53232 | 1 | 0.90 |
| `/control/command_raw` | ControlCommand | 4,935 | 32.5 | 50.0 | 757.5 | 34 | 53232 | 1 | 0.90 |
| `/vehicle/state` | VehicleState | 4,914 | 32.3 | 50.0 | 765.9 | 35 | 53708 | 1 | 0.90 |
| `/microros/imu_raw` | Imu | 3,554 | 50.6 | 91.1 | 60.6 | 359 | 1002 | 76 | 0.42 |
| `/planning/trajectory` | Trajectory | 1,953 | 12.7 | 20.0 | 1181.8 | 103 | 52278 | 1 | 0.91 |
| `/perception/free_space` | FreeSpace | 1,229 | 8.1 | 28.7 | 1523.0 | 205 | 53409 | 1 | 0.90 |
| `/perception/image_preprocessed` | Image | 984 | 28.0 | 29.9 | 16.4 | 97 | 303 | 1 | 0.21 |
| `/perception/lane_geometry` | LaneGeometry | 980 | 28.3 | 29.8 | 13.2 | 85 | 138 | 0 | 0.20 |
| `/perception/objects` | ObjectArray | 507 | 14.5 | 15.0 | 23.6 | 141 | 466 | 1 | 0.21 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
