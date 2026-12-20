# run08_ontrack  —  RED

*prime run · 102,168 messages · 38 topics · 274 s · camera: yes*

## Verdict

- 🔴 `/microros/imu_raw` active only 46% of the run (died / mostly idle)
- 🟠 `/control/command` coverage 52%
- 🔴 `/perception/image_preprocessed` active only 19% of the run (died / mostly idle)
- 🟠 `/planning/trajectory` coverage 60%
- 🟠 IMU 59 Hz vs 100 Hz firmware target (59% of design)
- 🟠 largest `/control/command` gap 1370 ms exceeds the 500 ms deadman window (68 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 59.4 Hz | firmware target 100 Hz → 59% |
| control max gap | 1370 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 1 | declared but never published |
| low-coverage topics | 28 | node ended before the run did |

![topic rates](../charts/prime/run08_ontrack_hz.png)

![activity timeline](../charts/prime/run08_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 59 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 19% of the 274 s recording; the stack was mostly idle or died before the end.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 602/4813 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **106.97** (dark-frame fraction 0.002)
- focus (Laplacian var) mean **725.2** (blurry fraction 0.002)
- motion mean **13.663**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run08_ontrack_cam.png)

![sample frames](../charts/prime/run08_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/events/write_split`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/imu/data_filtered` | Imu | 10,255 | 58.5 | 92.0 | 73.6 | 32 | 2826 | 84 | 0.64 |
| `/tf` | TFMessage | 10,089 | 70.3 | 2160.8 | 57.1 | 42 | 1349 | 68 | 0.52 |
| `/vehicle/state_raw` | VehicleState | 7,797 | 54.4 | 99.1 | 146.7 | 34 | 11801 | 62 | 0.52 |
| `/microros/imu_raw` | Imu | 7,465 | 59.4 | 87.5 | 62.7 | 121 | 1342 | 60 | 0.46 |
| `/camera/camera/depth/camera_info` | CameraInfo | 5,280 | 20.7 | 30.0 | 121.0 | 698 | 2849 | 116 | 0.93 |
| `/camera/camera/depth/metadata` | Metadata | 5,270 | 20.6 | 30.1 | 121.8 | 699 | 2849 | 116 | 0.93 |
| `/camera/camera/color/camera_info` | CameraInfo | 5,259 | 20.6 | 30.1 | 123.1 | 700 | 2844 | 115 | 0.93 |
| `/camera/camera/color/metadata` | Metadata | 5,237 | 20.5 | 30.1 | 123.8 | 701 | 2845 | 116 | 0.93 |
| `/control/command` | ControlCommand | 5,065 | 35.3 | 49.8 | 78.2 | 455 | 1370 | 68 | 0.52 |
| `/vehicle/state` | VehicleState | 5,046 | 35.3 | 50.0 | 78.4 | 461 | 1350 | 67 | 0.52 |
| `/control/command_raw` | ControlCommand | 4,936 | 34.8 | 49.5 | 77.3 | 457 | 1347 | 66 | 0.52 |
| `/camera/camera/depth/image_rect_raw` | Image | 4,820 | 18.9 | 29.9 | 125.3 | 700 | 2814 | 115 | 0.93 |
| `/camera/camera/color/image_raw` | Image | 4,813 | 18.9 | 29.8 | 124.9 | 697 | 2845 | 114 | 0.93 |
| `/perception/objects` | ObjectArray | 3,063 | 19.3 | 29.6 | 110.2 | 669 | 1520 | 73 | 0.58 |
| `/perception/free_space` | FreeSpace | 2,628 | 18.3 | 29.5 | 109.9 | 672 | 1410 | 68 | 0.53 |
| `/planning/trajectory` | Trajectory | 2,269 | 13.8 | 20.0 | 132.7 | 816 | 1663 | 78 | 0.60 |
| `/planning/local_path` | String | 2,250 | 14.1 | 20.0 | 125.5 | 756 | 1498 | 75 | 0.58 |
| `/ultrasonic/front` | Float32 | 2,248 | 13.9 | 20.0 | 130.4 | 800 | 1663 | 76 | 0.59 |
| `/planning/behavior_state` | String | 1,994 | 14.0 | 20.0 | 123.8 | 753 | 1410 | 67 | 0.52 |
| `/planning/target_speed` | Float32 | 1,987 | 14.0 | 19.9 | 122.0 | 755 | 1410 | 66 | 0.52 |
| `/safety/emergency_stop` | Bool | 1,164 | 7.3 | 10.0 | 173.3 | 1000 | 1514 | 55 | 0.58 |
| `/perception/image_preprocessed` | Image | 1,038 | 19.7 | 29.9 | 105.5 | 653 | 1267 | 29 | 0.19 |
| `/perception/lane_geometry` | LaneGeometry | 1,036 | 19.7 | 29.8 | 106.4 | 653 | 1268 | 29 | 0.19 |
| `/fusion/yaw_bias_correction` | Float64 | 702 | 13.4 | 20.0 | 128.5 | 755 | 1303 | 29 | 0.19 |
| `/parameter_events` | ParameterEvent | 192 | 1.0 | 5323.7 | 8611.5 | 24075 | 87436 | 7 | 0.71 |
| `/rosout` | Log | 123 | 0.5 | 301.8 | 7949.0 | 29486 | 72438 | 32 | 0.98 |
| `/diagnostics` | DiagnosticArray | 110 | 0.7 | 1.0 | 557.7 | 2092 | 3000 | 0 | 0.54 |
| `/behavior_planner_node/transition_event` | TransitionEvent | 4 | 0.8 | 2.6 | 1532.6 | 3365 | 3426 | 1 | 0.01 |
| `/drift_estimator_node/transition_event` | TransitionEvent | 4 | 0.9 | 804.7 | 1614.0 | 3357 | 3425 | 1 | 0.01 |
| `/ekf_localization_node/transition_event` | TransitionEvent | 4 | 0.9 | 817.3 | 1614.1 | 3357 | 3425 | 1 | 0.01 |
| `/free_space_node/transition_event` | TransitionEvent | 4 | 0.9 | 817.3 | 1614.1 | 3357 | 3425 | 1 | 0.01 |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 4 | 0.9 | 815.7 | 1614.1 | 3357 | 3425 | 1 | 0.01 |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 4 | 7.8 | 801.8 | 180.1 | 375 | 383 | 1 | 0.00 |
| `/vehicle_state_node/transition_event` | TransitionEvent | 4 | 0.9 | 817.6 | 1614.1 | 3357 | 3425 | 1 | 0.01 |
| `/lane_geometry_node/transition_event` | TransitionEvent | 2 | 1116.5 | 1116.5 | 0.0 | 1 | 1 | 0 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
