# run06_ontrack  —  AMBER

*prime run · 79,745 messages · 38 topics · 127 s · camera: yes*

## Verdict

- 🟠 `/control/command` coverage 78%
- 🟠 `/perception/image_preprocessed` coverage 77%
- 🟠 `/planning/trajectory` coverage 77%
- 🟠 IMU 68 Hz vs 100 Hz firmware target (68% of design)
- 🟠 largest `/control/command` gap 1381 ms exceeds the 500 ms deadman window (27 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 67.9 Hz | firmware target 100 Hz → 68% |
| control max gap | 1381 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 9 | declared but never published |
| low-coverage topics | 20 | node ended before the run did |

![topic rates](../charts/prime/run06_ontrack_hz.png)

![activity timeline](../charts/prime/run06_ontrack_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 68 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 77% of the 127 s recording.
- **Synchronized stalls (data quality):** ~27-27 gaps land on 5 independent topics at the *same* instants (avg worst gap ~1388 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Camera (per-frame computer-vision pass)

- device: **cpu**, 647/2585 frames sampled, topic `/camera/camera/color/image_raw`
- brightness mean **109.74** (dark-frame fraction 0.0)
- focus (Laplacian var) mean **475.8** (blurry fraction 0.002)
- motion mean **18.239**, frozen/duplicate frames **0**

![camera metrics](../charts/prime/run06_ontrack_cam.png)

![sample frames](../charts/prime/run06_ontrack_frames.png)

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/behavior_planner_node/transition_event`
- `/drift_estimator_node/transition_event`
- `/ekf_localization_node/transition_event`
- `/events/write_split`
- `/free_space_node/transition_event`
- `/lane_geometry_node/transition_event`
- `/tf2_publisher_node/transition_event`
- `/trajectory_controller_node/transition_event`
- `/vehicle_state_node/transition_event`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/microros/imu_raw` | Imu | 8,553 | 67.9 | 87.5 | 49.1 | 100 | 1392 | 41 | 0.99 |
| `/tf` | TFMessage | 8,254 | 84.0 | 1077.8 | 37.5 | 40 | 1381 | 27 | 0.77 |
| `/imu/data_filtered` | Imu | 6,896 | 70.2 | 86.3 | 39.5 | 28 | 1380 | 27 | 0.77 |
| `/vehicle/state_raw` | VehicleState | 6,669 | 67.9 | 98.7 | 40.2 | 31 | 1360 | 27 | 0.77 |
| `/vehicle/state` | VehicleState | 4,135 | 42.0 | 49.9 | 50.3 | 44 | 1382 | 27 | 0.77 |
| `/control/command` | ControlCommand | 4,131 | 42.0 | 49.6 | 50.8 | 46 | 1381 | 27 | 0.78 |
| `/control/command_raw` | ControlCommand | 4,035 | 41.1 | 49.4 | 51.3 | 43 | 1381 | 27 | 0.77 |
| `/camera/camera/depth/metadata` | Metadata | 3,020 | 23.8 | 30.1 | 83.5 | 433 | 1433 | 42 | 1.00 |
| `/camera/camera/depth/camera_info` | CameraInfo | 3,011 | 23.8 | 30.1 | 83.5 | 433 | 1433 | 43 | 1.00 |
| `/camera/camera/color/metadata` | Metadata | 3,005 | 23.7 | 30.1 | 86.6 | 470 | 1436 | 43 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 2,994 | 23.7 | 30.1 | 87.4 | 466 | 1436 | 44 | 0.99 |
| `/camera/camera/depth/image_rect_raw` | Image | 2,647 | 20.9 | 29.7 | 85.1 | 454 | 1401 | 42 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 2,585 | 20.4 | 29.5 | 86.9 | 471 | 1402 | 41 | 1.00 |
| `/perception/lane_geometry` | LaneGeometry | 2,432 | 24.7 | 30.0 | 65.7 | 357 | 1378 | 27 | 0.78 |
| `/perception/image_preprocessed` | Image | 2,424 | 24.7 | 29.9 | 65.8 | 357 | 1378 | 27 | 0.77 |
| `/perception/objects` | ObjectArray | 2,247 | 22.9 | 29.7 | 70.1 | 368 | 1407 | 28 | 0.77 |
| `/perception/free_space` | FreeSpace | 2,045 | 20.8 | 29.3 | 74.4 | 400 | 1394 | 28 | 0.77 |
| `/fusion/yaw_bias_correction` | Float64 | 1,645 | 16.8 | 20.0 | 80.7 | 480 | 1400 | 27 | 0.77 |
| `/planning/local_path` | String | 1,618 | 16.5 | 19.9 | 80.3 | 490 | 1400 | 28 | 0.77 |
| `/planning/target_speed` | Float32 | 1,611 | 16.4 | 19.9 | 80.5 | 489 | 1398 | 27 | 0.78 |
| `/planning/behavior_state` | String | 1,609 | 16.3 | 19.9 | 80.6 | 489 | 1398 | 27 | 0.78 |
| `/ultrasonic/front` | Float32 | 1,609 | 16.4 | 20.0 | 80.6 | 500 | 1400 | 27 | 0.77 |
| `/planning/trajectory` | Trajectory | 1,596 | 16.2 | 20.0 | 81.0 | 500 | 1400 | 27 | 0.77 |
| `/safety/emergency_stop` | Bool | 827 | 8.4 | 10.0 | 112.8 | 700 | 1500 | 19 | 0.77 |
| `/diagnostics` | DiagnosticArray | 82 | 0.8 | 1.0 | 428.0 | 2204 | 3000 | 0 | 0.76 |
| `/rosout` | Log | 61 | 0.7 | 87.0 | 3921.7 | 16891 | 17050 | 16 | 0.67 |
| `/parameter_events` | ParameterEvent | 2 | 0.6 | 0.6 | 0.0 | 1694 | 1694 | 0 | 0.01 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
