# run10_ontrack  —  AMBER

*prime run · 85,972 messages · 38 topics · 128 s · camera: yes*

## Verdict

- 🟠 `/microros/imu_raw` coverage 81%
- 🟠 IMU 63 Hz vs 100 Hz firmware target (63% of design)
- 🟠 largest `/control/command` gap 1442 ms exceeds the 500 ms deadman window (40 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 62.6 Hz | firmware target 100 Hz → 63% |
| control max gap | 1442 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 9 | node ended before the run did |

![topic rates](../charts/prime/run10_ontrack_hz.png)

![activity timeline](../charts/prime/run10_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 63 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/microros/imu_raw` was active for 81% of the 128 s recording.
- **Synchronized stalls (data quality):** ~40-56 gaps land on 5 independent topics at the *same* instants (avg worst gap ~1463 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 653/2611 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **108.89** (dark-frame fraction 0.0)
- focus (Laplacian var) mean **559.1** (blurry fraction 0.017)
- motion mean **17.54**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run10_ontrack_cam.png)

![sample frames](../charts/prime/run10_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/events/write_split`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 9,872 | 78.0 | 1701.0 | 47.6 | 40 | 1421 | 41 | 0.99 |
| `/imu/data_filtered` | Imu | 8,730 | 68.2 | 90.4 | 49.0 | 27 | 1414 | 40 | 1.00 |
| `/vehicle/state_raw` | VehicleState | 7,624 | 60.2 | 99.2 | 143.4 | 30 | 11708 | 38 | 0.99 |
| `/microros/imu_raw` | Imu | 6,492 | 62.6 | 87.8 | 58.0 | 121 | 1402 | 40 | 0.81 |
| `/vehicle/state` | VehicleState | 4,940 | 39.0 | 50.0 | 64.8 | 133 | 1422 | 40 | 0.99 |
| `/control/command` | ControlCommand | 4,928 | 38.9 | 49.8 | 65.5 | 141 | 1442 | 40 | 0.99 |
| `/control/command_raw` | ControlCommand | 4,841 | 38.3 | 49.7 | 65.8 | 156 | 1432 | 40 | 0.99 |
| `/camera/camera/depth/camera_info` | CameraInfo | 2,995 | 23.4 | 30.3 | 86.0 | 497 | 1438 | 40 | 1.00 |
| `/camera/camera/depth/metadata` | Metadata | 2,994 | 23.4 | 30.3 | 86.3 | 494 | 1438 | 40 | 1.00 |
| `/camera/camera/color/metadata` | Metadata | 2,966 | 23.2 | 30.2 | 88.4 | 498 | 1467 | 42 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 2,961 | 23.2 | 30.2 | 88.6 | 498 | 1466 | 42 | 1.00 |
| `/perception/objects` | ObjectArray | 2,643 | 20.7 | 29.4 | 90.6 | 532 | 1470 | 42 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 2,611 | 20.4 | 29.3 | 88.5 | 504 | 1432 | 40 | 1.00 |
| `/camera/camera/depth/image_rect_raw` | Image | 2,587 | 20.2 | 29.4 | 89.0 | 507 | 1437 | 40 | 1.00 |
| `/perception/free_space` | FreeSpace | 1,981 | 15.6 | 28.8 | 113.2 | 668 | 1528 | 51 | 0.99 |
| `/fusion/yaw_bias_correction` | Float64 | 1,973 | 15.6 | 20.0 | 102.8 | 602 | 1455 | 40 | 0.99 |
| `/planning/trajectory` | Trajectory | 1,973 | 15.4 | 20.0 | 102.0 | 603 | 1411 | 41 | 1.00 |
| `/ultrasonic/front` | Float32 | 1,968 | 15.4 | 20.0 | 101.9 | 602 | 1404 | 41 | 1.00 |
| `/planning/local_path` | String | 1,965 | 15.4 | 19.9 | 102.3 | 601 | 1416 | 41 | 1.00 |
| `/planning/behavior_state` | String | 1,945 | 15.4 | 19.9 | 102.7 | 600 | 1451 | 43 | 0.99 |
| `/planning/target_speed` | Float32 | 1,943 | 15.4 | 19.9 | 102.5 | 599 | 1451 | 43 | 0.99 |
| `/perception/image_preprocessed` | Image | 1,923 | 15.0 | 29.3 | 119.2 | 665 | 1589 | 56 | 1.00 |
| `/perception/lane_geometry` | LaneGeometry | 1,882 | 14.9 | 29.1 | 120.8 | 672 | 1590 | 55 | 0.99 |
| `/safety/emergency_stop` | Bool | 897 | 7.6 | 10.0 | 151.3 | 904 | 1500 | 33 | 0.92 |
| `/rosout` | Log | 159 | 1.2 | 4.5 | 1019.1 | 3371 | 4480 | 52 | 1.00 |
| `/diagnostics` | DiagnosticArray | 103 | 0.8 | 1.0 | 472.3 | 2991 | 3001 | 0 | 0.98 |
| `/parameter_events` | ParameterEvent | 42 | 4.0 | 5439.5 | 1365.7 | 5689 | 8827 | 3 | 0.08 |
| `/behavior_planner_node/transition_event` | TransitionEvent | 4 | 8.5 | 22.1 | 135.5 | 302 | 308 | 1 | 0.00 |
| `/drift_estimator_node/transition_event` | TransitionEvent | 4 | 8.0 | 7183.9 | 176.8 | 368 | 375 | 1 | 0.00 |
| `/ekf_localization_node/transition_event` | TransitionEvent | 4 | 7.5 | 186.0 | 185.7 | 389 | 396 | 1 | 0.00 |
| `/free_space_node/transition_event` | TransitionEvent | 4 | 7.4 | 270.9 | 188.6 | 394 | 402 | 1 | 0.00 |
| `/lane_geometry_node/transition_event` | TransitionEvent | 4 | 7.3 | 269.5 | 191.6 | 400 | 408 | 1 | 0.00 |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 4 | 8.2 | 62.9 | 162.2 | 345 | 352 | 1 | 0.00 |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 4 | 71.1 | 215.4 | 16.6 | 37 | 37 | 0 | 0.00 |
| `/vehicle_state_node/transition_event` | TransitionEvent | 4 | 8.0 | 1694.3 | 176.8 | 368 | 375 | 1 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
