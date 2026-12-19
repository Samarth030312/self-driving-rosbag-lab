# fulltrack_20260519  —  AMBER

*prime run · 135,282 messages · 72 topics · 110 s · camera: yes*

## Verdict

- 🟠 IMU 66 Hz vs 100 Hz firmware target (66% of design)
- 🟠 largest `/control/command` gap 1511 ms exceeds the 500 ms deadman window (35 gaps)

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| IMU rate | 65.7 Hz | firmware target 100 Hz → 66% |
| control max gap | 1511 ms | deadman = 500 ms (EXCEEDED) |
| zero topics | 14 | declared but never published |
| low-coverage topics | 1 | node ended before the run did |

![topic rates](../charts/prime/fulltrack_20260519_hz.png)

![activity timeline](../charts/prime/fulltrack_20260519_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Presence:** every core topic (IMU, control, perception input) published data.
- **IMU transport:** 66 Hz recorded vs the firmware's 100 Hz target — a large shortfall; the micro-ROS serial/recorder link could not carry full rate.
- **Coverage:** the thinnest core stream `/perception/image_preprocessed` was active for 90% of the 110 s recording.
- **Synchronized stalls (data quality):** ~35-41 gaps land on 5 independent topics at the *same* instants (avg worst gap ~1526 ms). Independent nodes rarely fail together, so this points to the **recorder or the Jetson stalling (disk/CPU) during logging**, not per-node failures. Each hole still exceeds the 500 ms firmware deadman window, so if it reflects real command loss the car was forced to neutral at those moments.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/behavior_planner_node/transition_event`
- `/drift_estimator_node/transition_event`
- `/ekf_localization_node/transition_event`
- `/events/write_split`
- `/free_space_node/transition_event`
- `/lane_geometry_node/transition_event`
- `/localization/raw_position`
- `/navigation/flags`
- `/parameter_events`
- `/tf2_publisher_node/transition_event`
- `/trajectory_controller_node/transition_event`
- `/v2x/cars`
- `/v2x/semaphores`
- `/vehicle_state_node/transition_event`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/rosout` | Log | 12,530 | 114.2 | 549.1 | 48.0 | 30 | 1645 | 45 | 1.00 |
| `/microros/imu_raw` | Imu | 7,151 | 65.7 | 86.3 | 52.9 | 87 | 1659 | 36 | 0.99 |
| `/imu/data_filtered` | Imu | 7,132 | 65.0 | 85.4 | 51.5 | 27 | 1497 | 35 | 1.00 |
| `/tf` | TFMessage | 6,879 | 62.9 | 96.0 | 53.8 | 33 | 1517 | 36 | 1.00 |
| `/vehicle/state` | VehicleState | 6,875 | 62.9 | 96.2 | 53.7 | 33 | 1518 | 36 | 0.99 |
| `/vehicle/state_raw` | VehicleState | 6,873 | 62.9 | 96.7 | 53.6 | 32 | 1519 | 36 | 0.99 |
| `/fusion/imu_confidence` | Float64 | 6,803 | 62.3 | 96.1 | 53.9 | 32 | 1519 | 36 | 0.99 |
| `/planning/debug/current_goal` | String | 6,045 | 55.2 | 95.9 | 80.7 | 38 | 2725 | 40 | 1.00 |
| `/planning/debug/path_deviation` | Float64 | 5,958 | 54.5 | 95.0 | 81.0 | 37 | 2727 | 40 | 0.99 |
| `/control/command` | ControlCommand | 4,239 | 38.8 | 50.0 | 67.0 | 63 | 1511 | 35 | 0.99 |
| `/control/command_raw` | ControlCommand | 4,174 | 38.2 | 50.0 | 67.5 | 67 | 1512 | 36 | 1.00 |
| `/control/debug/clamped_throttle` | Float64 | 4,170 | 38.2 | 50.0 | 67.4 | 68 | 1511 | 35 | 0.99 |
| `/control/debug/raw_throttle` | Float64 | 4,169 | 38.2 | 50.0 | 67.4 | 70 | 1511 | 35 | 0.99 |
| `/camera/camera/depth/camera_info` | CameraInfo | 2,445 | 22.3 | 30.1 | 90.6 | 497 | 1511 | 38 | 1.00 |
| `/camera/camera/depth/metadata` | Metadata | 2,439 | 22.2 | 30.2 | 91.2 | 498 | 1511 | 38 | 1.00 |
| `/camera/camera/color/camera_info` | CameraInfo | 2,332 | 21.2 | 29.9 | 94.3 | 507 | 1538 | 37 | 1.00 |
| `/camera/camera/color/metadata` | Metadata | 2,311 | 21.1 | 29.9 | 96.2 | 526 | 1539 | 38 | 1.00 |
| `/camera/camera/depth/image_rect_raw` | Image | 2,155 | 19.7 | 29.5 | 94.6 | 517 | 1512 | 39 | 1.00 |
| `/camera/camera/color/image_raw` | Image | 2,073 | 18.9 | 29.1 | 96.0 | 504 | 1494 | 38 | 1.00 |
| `/perception/free_space` | FreeSpace | 1,749 | 16.0 | 28.9 | 115.1 | 634 | 1512 | 41 | 1.00 |
| `/fusion/yaw_bias_correction` | Float64 | 1,701 | 15.6 | 20.0 | 104.9 | 557 | 1561 | 37 | 0.99 |
| `/planning/local_path` | String | 1,701 | 15.6 | 20.0 | 104.2 | 560 | 1512 | 36 | 0.99 |
| `/planning/target_speed` | Float32 | 1,699 | 15.5 | 20.0 | 105.7 | 581 | 1557 | 36 | 1.00 |
| `/planning/behavior_state` | String | 1,692 | 15.5 | 20.0 | 105.9 | 582 | 1558 | 36 | 0.99 |
| `/planning/path_confidence` | Float64 | 1,685 | 15.4 | 20.0 | 104.5 | 566 | 1512 | 36 | 1.00 |
| `/planning/trajectory` | Trajectory | 1,665 | 15.2 | 20.0 | 105.4 | 599 | 1512 | 36 | 0.99 |
| `/planning/debug/current_state` | String | 1,662 | 15.2 | 20.0 | 106.5 | 599 | 1558 | 36 | 0.99 |
| `/planning/debug/next_maneuver` | String | 1,661 | 15.2 | 20.0 | 106.6 | 599 | 1558 | 36 | 0.99 |
| `/perception/image_preprocessed` | Image | 1,584 | 16.0 | 29.3 | 122.0 | 640 | 1531 | 41 | 0.90 |
| `/perception/lane_geometry` | LaneGeometry | 1,577 | 16.0 | 29.3 | 122.6 | 642 | 1521 | 41 | 0.90 |
| `/perception/objects` | ObjectArray | 1,573 | 16.0 | 29.4 | 120.9 | 663 | 1514 | 38 | 0.90 |
| `/perception/tracked_objects` | ObjectArray | 1,562 | 15.7 | 29.4 | 124.2 | 668 | 1513 | 39 | 0.90 |
| `/perception/debug/track_count` | UInt32 | 1,557 | 15.7 | 29.4 | 124.4 | 668 | 1513 | 39 | 0.90 |
| `/perception/debug/active_tracks` | UInt16MultiArray | 1,552 | 15.8 | 29.4 | 124.3 | 668 | 1523 | 38 | 0.90 |
| `/perception/debug/id_switch_count` | UInt32 | 1,552 | 15.8 | 29.4 | 124.3 | 668 | 1523 | 38 | 0.90 |
| `/perception/debug/tracker_latency_ms` | Float64 | 1,552 | 15.8 | 29.4 | 124.3 | 668 | 1523 | 38 | 0.90 |
| `/safety/emergency_stop` | Bool | 1,274 | 11.6 | 14.1 | 127.6 | 718 | 1521 | 36 | 1.00 |
| `/planning/competition_path` | Path | 854 | 7.8 | 10.0 | 149.1 | 847 | 1515 | 27 | 1.00 |
| `/planning/localization_confidence` | Float64 | 853 | 7.8 | 10.0 | 147.2 | 849 | 1515 | 28 | 1.00 |
| `/planning/current_behavior` | String | 852 | 7.8 | 10.0 | 148.4 | 851 | 1515 | 28 | 1.00 |
| `/planning/current_region` | String | 852 | 7.8 | 10.0 | 149.1 | 851 | 1515 | 28 | 1.00 |
| `/planning/current_speed_limit` | Float64 | 852 | 7.8 | 10.0 | 148.3 | 851 | 1515 | 28 | 1.00 |
| `/planning/competition_markers` | MarkerArray | 851 | 7.8 | 10.0 | 149.2 | 850 | 1515 | 27 | 1.00 |
| `/planning/current_node` | Int32 | 849 | 7.8 | 10.0 | 149.5 | 853 | 1525 | 28 | 0.99 |
| `/planning/global_path` | Path | 848 | 7.8 | 10.0 | 148.4 | 855 | 1525 | 28 | 0.99 |
| `/planning/mission_progress` | Float64 | 848 | 7.8 | 10.0 | 148.7 | 855 | 1524 | 28 | 0.99 |
| `/planning/mission_score_estimate` | Float64 | 839 | 7.7 | 10.0 | 147.9 | 864 | 1524 | 28 | 0.99 |
| `/safety/emergency` | Bool | 423 | 3.9 | 5.0 | 208.3 | 1379 | 1607 | 9 | 0.99 |
| `/system/system_state` | String | 174 | 1.6 | 2.0 | 301.6 | 1639 | 1998 | 0 | 0.99 |
| `/system/vehicle_ready` | Bool | 174 | 1.6 | 2.0 | 301.5 | 1639 | 1998 | 0 | 0.99 |
| `/system/runtime_health` | String | 88 | 0.8 | 1.0 | 428.1 | 2005 | 2008 | 0 | 0.98 |
| `/diagnostics` | DiagnosticArray | 86 | 0.8 | 1.0 | 470.7 | 2167 | 3000 | 0 | 0.98 |
| `/planning/debug/current_node` | String | 77 | 0.7 | 1.0 | 708.9 | 3561 | 4009 | 0 | 0.99 |
| `/planning/debug/fsm_transition` | String | 4 | 0.0 | 0.1 | 32054.3 | 73889 | 75097 | 1 | 0.83 |
| `/tf_static` | TFMessage | 4 | 31.3 | 21777.0 | 45.1 | 94 | 96 | 0 | 0.00 |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/control/debug/supervisor_state` | String | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |
| `/safety/emergency_reason` | String | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
