# run09_ontrack  —  AMBER

*prime run · 93,405 messages · 39 topics · 144 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 89%
- 🟠 `/perception/image_preprocessed` coverage 90%
- 🟠 `/planning/trajectory` coverage 89%
- 🟠 IMU 68 Hz vs 100 Hz firmware target (68% of design)
- 🟠 largest `/control/command` gap 1223 ms exceeds the 500 ms deadman window (46 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 67.8 Hz | firmware target 100 Hz → 68% |
| control max gap | 1223 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 10 | node ended before the run did |

![topic rates](../charts/prime/run09_ontrack_hz.png)

![activity timeline](../charts/prime/run09_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 68 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/control/command` was active for 89% of the 144 s recording.
- **Synchronized stalls (data quality):** ~44-56 gaps land on 5 independent topics at the *same* instants (avg worst gap ~1214 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 601/3003 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **107.86** (dark-frame fraction 0.0)
- focus (Laplacian var) mean **469.8** (blurry fraction 0.0)
- motion mean **18.25**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run09_ontrack_cam.png)

![sample frames](../charts/prime/run09_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/events/write_split`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 9,770 | 67.8 | 87.3 | 46.7 | 101 | 1411 | 48 | 1.00 |
| `/tf` | TFMessage | 9,750 | 78.3 | 1516.4 | 44.1 | 41 | 1198 | 45 | 0.86 |
| `/imu/data_filtered` | Imu | 8,996 | 66.8 | 85.9 | 44.2 | 28 | 1182 | 45 | 0.94 |
| `/vehicle/state_raw` | VehicleState | 7,935 | 63.7 | 98.1 | 47.4 | 32 | 1216 | 44 | 0.86 |
| `/control/command` | ControlCommand | 5,063 | 39.4 | 49.8 | 59.0 | 165 | 1223 | 46 | 0.89 |
| `/control/command_raw` | ControlCommand | 4,972 | 38.7 | 49.6 | 59.3 | 179 | 1199 | 46 | 0.89 |
| `/vehicle/state` | VehicleState | 4,889 | 39.3 | 50.0 | 59.5 | 180 | 1197 | 44 | 0.86 |
| `/camera/camera/depth/camera_info` | CameraInfo | 3,429 | 23.8 | 30.2 | 80.0 | 476 | 1402 | 49 | 1.00 |
| `/camera/camera/depth/metadata` | Metadata | 3,427 | 23.8 | 30.2 | 80.4 | 476 | 1431 | 49 | 1.00 |
| `/camera/camera/color/metadata` | Metadata | 3,418 | 23.7 | 30.3 | 81.7 | 498 | 1431 | 48 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 3,412 | 23.7 | 30.2 | 82.2 | 499 | 1431 | 48 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 3,003 | 20.8 | 29.5 | 81.2 | 502 | 1399 | 49 | 1.00 |
| `/camera/camera/depth/image_rect_raw` | Image | 2,997 | 20.8 | 29.7 | 81.9 | 500 | 1402 | 49 | 1.00 |
| `/perception/objects` | ObjectArray | 2,729 | 21.1 | 29.6 | 80.7 | 504 | 1238 | 45 | 0.90 |
| `/perception/free_space` | FreeSpace | 2,196 | 17.1 | 29.2 | 98.5 | 597 | 1206 | 48 | 0.89 |
| `/ultrasonic/front` | Float32 | 2,114 | 15.7 | 20.0 | 90.8 | 586 | 1200 | 46 | 0.94 |
| `/perception/image_preprocessed` | Image | 2,081 | 16.1 | 29.2 | 103.1 | 599 | 1199 | 56 | 0.90 |
| `/perception/lane_geometry` | LaneGeometry | 2,064 | 16.1 | 29.2 | 104.3 | 612 | 1199 | 55 | 0.89 |
| `/planning/local_path` | String | 2,002 | 15.6 | 20.0 | 92.8 | 594 | 1194 | 45 | 0.89 |
| `/planning/trajectory` | Trajectory | 2,000 | 15.5 | 20.0 | 93.1 | 595 | 1248 | 45 | 0.89 |
| `/fusion/yaw_bias_correction` | Float64 | 1,962 | 15.8 | 20.0 | 93.6 | 597 | 1200 | 45 | 0.86 |
| `/planning/target_speed` | Float32 | 1,923 | 15.4 | 20.0 | 95.2 | 608 | 1203 | 45 | 0.86 |
| `/planning/behavior_state` | String | 1,922 | 15.4 | 20.0 | 95.2 | 607 | 1202 | 45 | 0.86 |
| `/safety/emergency_stop` | Bool | 962 | 7.8 | 10.0 | 137.8 | 900 | 1301 | 32 | 0.85 |
| `/rosout` | Log | 168 | 1.3 | 5.6 | 1388.2 | 4753 | 5579 | 36 | 0.93 |
| `/diagnostics` | DiagnosticArray | 106 | 0.8 | 1.0 | 441.3 | 2005 | 3001 | 0 | 0.89 |
| `/parameter_events` | ParameterEvent | 80 | 12.3 | 7539.2 | 387.6 | 1733 | 3163 | 5 | 0.04 |
| `/behavior_planner_node/transition_event` | TransitionEvent | 4 | 8.8 | 23.2 | 130.4 | 291 | 296 | 1 | 0.00 |
| `/drift_estimator_node/transition_event` | TransitionEvent | 4 | 8.3 | 525.6 | 168.9 | 352 | 359 | 1 | 0.00 |
| `/ekf_localization_node/transition_event` | TransitionEvent | 4 | 7.8 | 34.5 | 161.9 | 350 | 357 | 1 | 0.00 |
| `/lane_geometry_node/transition_event` | TransitionEvent | 4 | 7.8 | 193.8 | 177.6 | 372 | 379 | 1 | 0.00 |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 4 | 8.6 | 84.5 | 156.1 | 330 | 337 | 1 | 0.00 |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 4 | 63.9 | 104.2 | 15.8 | 37 | 37 | 0 | 0.00 |
| `/vehicle_state_node/transition_event` | TransitionEvent | 4 | 8.3 | 122.2 | 165.2 | 348 | 354 | 1 | 0.00 |
| `/cmd_vel` | Twist | 3 | 2.7 | 2.7 | 37.5 | 405 | 405 | 0 | 0.01 |
| `/free_space_node/transition_event` | TransitionEvent | 2 | 6823.1 | 6823.1 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
