# run07_ontrack  —  RED

*prime run · 140,790 messages · 38 topics · 381 s · camera: yes*

## Verdict

- 🟠 `/microros/imu_raw` coverage 78%
- 🔴 `/control/command` active only 44% of the run (died / mostly idle)
- 🔴 `/perception/image_preprocessed` active only 15% of the run (died / mostly idle)
- 🔴 `/planning/trajectory` active only 50% of the run (died / mostly idle)
- 🟠 IMU 58 Hz vs 100 Hz firmware target (58% of design)
- 🟠 largest `/control/command` gap 1497 ms exceeds the 500 ms deadman window (67 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 58.3 Hz | firmware target 100 Hz → 58% |
| control max gap | 1497 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 28 | node ended before the run did |

![topic rates](../charts/prime/run07_ontrack_hz.png)

![activity timeline](../charts/prime/run07_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 58 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 15% of the 381 s recording; the stack was mostly idle or died before the end.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 636/6989 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **107.73** (dark-frame fraction 0.002)
- focus (Laplacian var) mean **807.2** (blurry fraction 0.049)
- motion mean **18.396**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run07_ontrack_cam.png)

![sample frames](../charts/prime/run07_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/events/write_split`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 17,240 | 58.3 | 85.9 | 77.7 | 119 | 4118 | 123 | 0.78 |
| `/tf` | TFMessage | 12,682 | 76.2 | 2812.8 | 48.4 | 42 | 1490 | 67 | 0.44 |
| `/imu/data_filtered` | Imu | 11,674 | 61.7 | 85.9 | 60.9 | 32 | 2978 | 75 | 0.50 |
| `/vehicle/state_raw` | VehicleState | 10,276 | 61.5 | 98.5 | 52.5 | 35 | 1483 | 68 | 0.44 |
| `/camera/camera/depth/metadata` | Metadata | 7,753 | 21.2 | 30.1 | 124.5 | 601 | 4137 | 143 | 0.96 |
| `/camera/camera/depth/camera_info` | CameraInfo | 7,747 | 21.2 | 30.0 | 124.3 | 601 | 4137 | 144 | 0.96 |
| `/camera/camera/color/camera_info` | CameraInfo | 7,676 | 21.0 | 30.1 | 127.7 | 632 | 4172 | 147 | 0.96 |
| `/camera/camera/color/metadata` | Metadata | 7,658 | 21.0 | 30.1 | 127.9 | 631 | 4172 | 147 | 0.96 |
| `/camera/camera/depth/image_rect_raw` | Image | 7,002 | 19.1 | 29.9 | 127.3 | 633 | 4137 | 145 | 0.96 |
| `/camera/camera/color/image_raw` | Image | 6,989 | 19.1 | 29.8 | 127.9 | 628 | 4139 | 144 | 0.96 |
| `/vehicle/state` | VehicleState | 6,356 | 38.2 | 50.0 | 66.4 | 301 | 1491 | 66 | 0.44 |
| `/control/command` | ControlCommand | 6,349 | 38.1 | 49.8 | 66.0 | 282 | 1497 | 67 | 0.44 |
| `/control/command_raw` | ControlCommand | 6,202 | 37.4 | 49.6 | 66.1 | 302 | 1498 | 66 | 0.43 |
| `/perception/objects` | ObjectArray | 3,502 | 20.2 | 29.7 | 97.3 | 503 | 1734 | 70 | 0.45 |
| `/perception/free_space` | FreeSpace | 3,155 | 18.9 | 29.1 | 95.2 | 535 | 1540 | 66 | 0.44 |
| `/planning/trajectory` | Trajectory | 2,808 | 14.8 | 20.0 | 123.0 | 694 | 2985 | 74 | 0.50 |
| `/ultrasonic/front` | Float32 | 2,805 | 14.8 | 20.0 | 122.1 | 699 | 2999 | 74 | 0.49 |
| `/planning/local_path` | String | 2,767 | 14.7 | 19.9 | 123.4 | 699 | 2978 | 74 | 0.49 |
| `/planning/target_speed` | Float32 | 2,449 | 14.8 | 19.9 | 106.9 | 649 | 1546 | 65 | 0.43 |
| `/planning/behavior_state` | String | 2,443 | 14.7 | 19.9 | 107.0 | 649 | 1546 | 65 | 0.43 |
| `/safety/emergency_stop` | Bool | 1,445 | 7.7 | 10.0 | 170.5 | 1000 | 2978 | 47 | 0.49 |
| `/perception/image_preprocessed` | Image | 1,235 | 22.2 | 29.9 | 90.3 | 474 | 1506 | 20 | 0.15 |
| `/perception/lane_geometry` | LaneGeometry | 1,231 | 22.1 | 30.0 | 91.5 | 476 | 1506 | 21 | 0.15 |
| `/fusion/yaw_bias_correction` | Float64 | 838 | 15.0 | 20.0 | 110.1 | 649 | 1550 | 22 | 0.15 |
| `/parameter_events` | ParameterEvent | 208 | 1.2 | 5180.7 | 9443.7 | 14642 | 134461 | 8 | 0.47 |
| `/rosout` | Log | 137 | 0.4 | 67.1 | 9505.2 | 51110 | 80069 | 48 | 0.95 |
| `/diagnostics` | DiagnosticArray | 131 | 0.8 | 1.0 | 523.6 | 2741 | 3007 | 0 | 0.45 |
| `/behavior_planner_node/transition_event` | TransitionEvent | 4 | 0.8 | 24.4 | 1650.5 | 3453 | 3523 | 1 | 0.01 |
| `/drift_estimator_node/transition_event` | TransitionEvent | 4 | 0.6 | 741.9 | 2538.2 | 5277 | 5385 | 1 | 0.01 |
| `/ekf_localization_node/transition_event` | TransitionEvent | 4 | 0.6 | 733.2 | 2537.5 | 5276 | 5384 | 1 | 0.01 |
| `/free_space_node/transition_event` | TransitionEvent | 4 | 0.6 | 730.4 | 2537.2 | 5275 | 5383 | 1 | 0.01 |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 4 | 0.6 | 0.6 | 1454.2 | 3527 | 3562 | 0 | 0.01 |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 4 | 87.0 | 99.9 | 9.8 | 24 | 24 | 0 | 0.00 |
| `/vehicle_state_node/transition_event` | TransitionEvent | 4 | 0.6 | 748.2 | 2538.5 | 5278 | 5386 | 1 | 0.01 |
| `/lane_geometry_node/transition_event` | TransitionEvent | 2 | 1243.9 | 1243.9 | 0.0 | 1 | 1 | 0 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
