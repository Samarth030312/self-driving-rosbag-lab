# run13_ontrack  —  RED

*prime run · 24,650 messages · 40 topics · 79 s · camera: yes*

## Verdict

- 🔴 core topic `/microros/imu_raw` never published (node not active)
- 🟠 `/control/command` coverage 85%
- 🟠 `/perception/image_preprocessed` coverage 85%
- 🟠 `/planning/trajectory` coverage 85%
- 🟠 largest `/control/command` gap 1380 ms exceeds the 500 ms deadman window (22 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| control max gap | 1380 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 20 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/prime/run13_ontrack_hz.png)

![activity timeline](../charts/prime/run13_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/microros/imu_raw` never published — a node that was expected did not start.
- **Coverage:** the thinnest core stream `/control/command` was active for 85% of the 79 s recording.
- **Synchronized stalls (data quality):** ~22-28 gaps land on 3 independent topics at the *same* instants (avg worst gap ~1426 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 876/1751 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **106.88** (dark-frame fraction 0.0)
- focus (Laplacian var) mean **727.3** (blurry fraction 0.0)
- motion mean **6.343**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run13_ontrack_cam.png)

![sample frames](../charts/prime/run13_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/behavior_planner_node/transition_event`
- `/drift_estimator_node/transition_event`
- `/ekf_localization_node/transition_event`
- `/events/write_split`
- `/free_space_node/transition_event`
- `/fusion/imu_confidence`
- `/fusion/yaw_bias_correction`
- `/imu/data_filtered`
- `/lane_geometry_node/transition_event`
- `/localization/raw_position`
- `/microros/imu_raw`
- `/parameter_events`
- `/planning/behavior_state`
- `/planning/target_speed`
- `/tf`
- `/tf2_publisher_node/transition_event`
- `/trajectory_controller_node/transition_event`
- `/vehicle/state`
- `/vehicle/state_raw`
- `/vehicle_state_node/transition_event`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/control/command` | ControlCommand | 2,633 | 39.3 | 50.0 | 65.4 | 76 | 1380 | 22 | 0.85 |
| `/control/command_raw` | ControlCommand | 2,589 | 38.6 | 50.0 | 66.1 | 85 | 1379 | 22 | 0.85 |
| `/camera/camera/depth/camera_info` | CameraInfo | 1,845 | 23.3 | 30.0 | 86.6 | 467 | 1434 | 27 | 1.00 |
| `/camera/camera/depth/metadata` | Metadata | 1,836 | 23.2 | 30.0 | 87.4 | 467 | 1399 | 27 | 1.00 |
| `/camera/camera/color/metadata` | Metadata | 1,834 | 23.2 | 29.9 | 86.9 | 489 | 1467 | 27 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 1,830 | 23.2 | 30.0 | 87.0 | 490 | 1405 | 27 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 1,751 | 22.2 | 29.8 | 85.5 | 465 | 1367 | 27 | 1.00 |
| `/camera/camera/depth/image_rect_raw` | Image | 1,691 | 21.4 | 29.8 | 88.9 | 473 | 1469 | 27 | 1.00 |
| `/perception/objects` | ObjectArray | 1,491 | 22.2 | 29.6 | 87.6 | 457 | 1431 | 22 | 0.85 |
| `/perception/free_space` | FreeSpace | 1,212 | 18.1 | 29.4 | 101.7 | 595 | 1404 | 22 | 0.85 |
| `/perception/image_preprocessed` | Image | 1,075 | 16.0 | 29.5 | 119.8 | 632 | 1497 | 28 | 0.85 |
| `/perception/lane_geometry` | LaneGeometry | 1,071 | 16.0 | 29.4 | 120.2 | 642 | 1496 | 28 | 0.85 |
| `/planning/trajectory` | Trajectory | 1,044 | 15.6 | 20.0 | 102.3 | 577 | 1400 | 22 | 0.85 |
| `/planning/local_path` | String | 1,036 | 15.4 | 20.0 | 104.7 | 608 | 1403 | 22 | 0.85 |
| `/ultrasonic/front` | Float32 | 1,034 | 15.4 | 20.0 | 102.5 | 583 | 1400 | 22 | 0.85 |
| `/safety/emergency_stop` | Bool | 524 | 7.8 | 10.0 | 148.3 | 778 | 1504 | 17 | 0.85 |
| `/rosout` | Log | 100 | 1.5 | 1.7 | 574.1 | 2050 | 2169 | 0 | 0.85 |
| `/diagnostics` | DiagnosticArray | 52 | 0.8 | 1.0 | 579.5 | 3005 | 3009 | 0 | 0.85 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
