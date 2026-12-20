# run11_ontrack  —  AMBER

*prime run · 76,817 messages · 38 topics · 122 s · camera: yes*

## Verdict

- 🟠 `/microros/imu_raw` coverage 86%
- 🟠 IMU 61 Hz vs 100 Hz firmware target (61% of design)
- 🟠 largest `/control/command` gap 2120 ms exceeds the 500 ms deadman window (43 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 61.0 Hz | firmware target 100 Hz → 61% |
| control max gap | 2120 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 9 | node ended before the run did |

![topic rates](../charts/prime/run11_ontrack_hz.png)

![activity timeline](../charts/prime/run11_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 61 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/microros/imu_raw` was active for 86% of the 122 s recording.
- **Synchronized stalls (data quality):** ~43-50 gaps land on 5 independent topics at the *same* instants (avg worst gap ~2151 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 798/2394 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **108.92** (dark-frame fraction 0.004)
- focus (Laplacian var) mean **603.0** (blurry fraction 0.004)
- motion mean **17.621**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run11_ontrack_cam.png)

![sample frames](../charts/prime/run11_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/events/write_split`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/tf` | TFMessage | 8,636 | 74.0 | 1313.1 | 56.1 | 40 | 2099 | 44 | 0.96 |
| `/imu/data_filtered` | Imu | 7,666 | 64.3 | 88.0 | 58.0 | 28 | 2111 | 43 | 0.98 |
| `/microros/imu_raw` | Imu | 6,410 | 61.0 | 87.3 | 64.4 | 99 | 2112 | 43 | 0.86 |
| `/vehicle/state_raw` | VehicleState | 6,382 | 54.7 | 99.0 | 159.3 | 31 | 11700 | 43 | 0.96 |
| `/vehicle/state` | VehicleState | 4,327 | 37.1 | 50.0 | 76.8 | 250 | 2099 | 43 | 0.96 |
| `/control/command` | ControlCommand | 4,325 | 37.1 | 49.6 | 77.1 | 256 | 2120 | 43 | 0.96 |
| `/control/command_raw` | ControlCommand | 4,244 | 36.4 | 49.6 | 77.7 | 273 | 2120 | 43 | 0.96 |
| `/camera/camera/color/metadata` | Metadata | 2,728 | 22.5 | 30.1 | 100.2 | 560 | 2097 | 45 | 1.00 |
| `/camera/camera/depth/metadata` | Metadata | 2,720 | 22.3 | 30.3 | 99.9 | 531 | 2100 | 44 | 1.00 |
| `/camera/camera/depth/camera_info` | CameraInfo | 2,716 | 22.3 | 30.2 | 100.2 | 533 | 2100 | 44 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 2,715 | 22.4 | 30.2 | 101.5 | 564 | 2131 | 45 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 2,394 | 19.7 | 29.4 | 102.5 | 597 | 2096 | 44 | 1.00 |
| `/camera/camera/depth/image_rect_raw` | Image | 2,384 | 19.6 | 29.6 | 104.0 | 570 | 2099 | 43 | 1.00 |
| `/perception/objects` | ObjectArray | 2,324 | 19.6 | 29.4 | 108.2 | 619 | 2337 | 43 | 0.97 |
| `/perception/free_space` | FreeSpace | 1,810 | 15.5 | 29.1 | 130.2 | 801 | 2142 | 45 | 0.96 |
| `/perception/image_preprocessed` | Image | 1,806 | 15.2 | 29.2 | 135.6 | 802 | 2233 | 50 | 0.97 |
| `/ultrasonic/front` | Float32 | 1,756 | 14.7 | 20.0 | 120.5 | 699 | 2150 | 44 | 0.98 |
| `/perception/lane_geometry` | LaneGeometry | 1,751 | 15.0 | 29.1 | 137.8 | 818 | 2233 | 50 | 0.96 |
| `/planning/local_path` | String | 1,739 | 14.7 | 19.9 | 121.0 | 683 | 2148 | 43 | 0.97 |
| `/fusion/yaw_bias_correction` | Float64 | 1,735 | 14.9 | 20.0 | 121.6 | 700 | 2150 | 42 | 0.96 |
| `/planning/trajectory` | Trajectory | 1,727 | 14.6 | 20.0 | 121.2 | 700 | 2152 | 44 | 0.97 |
| `/planning/behavior_state` | String | 1,702 | 14.6 | 20.0 | 121.6 | 700 | 2153 | 45 | 0.96 |
| `/planning/target_speed` | Float32 | 1,698 | 14.6 | 20.0 | 121.9 | 703 | 2153 | 45 | 0.96 |
| `/safety/emergency_stop` | Bool | 771 | 7.2 | 10.0 | 179.7 | 1100 | 2201 | 35 | 0.88 |
| `/rosout` | Log | 160 | 1.3 | 12.3 | 1309.5 | 5030 | 9546 | 54 | 0.99 |
| `/diagnostics` | DiagnosticArray | 85 | 0.7 | 1.0 | 600.5 | 3003 | 3004 | 0 | 0.95 |
| `/parameter_events` | ParameterEvent | 72 | 6.1 | 26916.5 | 1068.3 | 3499 | 9004 | 5 | 0.10 |
| `/behavior_planner_node/transition_event` | TransitionEvent | 4 | 10.9 | 23.6 | 99.2 | 226 | 230 | 0 | 0.00 |
| `/drift_estimator_node/transition_event` | TransitionEvent | 4 | 10.3 | 160.5 | 133.4 | 281 | 286 | 1 | 0.00 |
| `/ekf_localization_node/transition_event` | TransitionEvent | 4 | 10.1 | 179.4 | 136.3 | 286 | 292 | 1 | 0.00 |
| `/free_space_node/transition_event` | TransitionEvent | 4 | 9.8 | 132.2 | 137.0 | 289 | 295 | 1 | 0.00 |
| `/lane_geometry_node/transition_event` | TransitionEvent | 4 | 9.3 | 465.1 | 150.4 | 314 | 320 | 1 | 0.00 |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 4 | 10.8 | 109.7 | 125.0 | 265 | 270 | 1 | 0.00 |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 4 | 71.8 | 51.2 | 9.9 | 22 | 22 | 0 | 0.00 |
| `/vehicle_state_node/transition_event` | TransitionEvent | 4 | 10.5 | 192.5 | 131.1 | 275 | 281 | 1 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
