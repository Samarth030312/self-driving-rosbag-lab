# Topic dictionary — every ROS 2 topic in these runs

Built from the real recordings: **62 bags**, **79 distinct topics**. `bags` = how many recordings declare the topic; `active` = how many actually carried data; `max Hz` = the fastest sustained rate observed. A topic that is declared but never active in a run is a red flag — a node that was expected but never published (see the per-run reports).

| Topic | Type | bags | active | total msgs | max Hz | What it is |
|---|---|---:|---:|---:|---:|---|
| `/microros/imu_raw` | Imu | 55 | 53 | 596,983 | 87.9 | Raw IMU (accel + gyro) streamed from the STM32/micro-ROS node over the serial-agent link. Highest-rate sensor; the heartbeat of the car. |
| `/tf_static` | TFMessage | 53 | 53 | 65 | 1.6 | Static coordinate-frame transforms (sensor mounting, fixed geometry). |
| `/perception/image_preprocessed` | Image | 50 | 46 | 50,008 | 23.9 | Camera frame after preprocessing (resize/undistort/colour) that the perception net consumes. |
| `/tf` | TFMessage | 50 | 45 | 296,472 | 99.5 | Dynamic coordinate-frame transform tree (how frames move over time). |
| `/control/command` | ControlCommand | 48 | 44 | 144,514 | 51.7 | Final control command sent toward the actuators (steer angle + speed). |
| `/planning/local_path` | String | 44 | 42 | 56,265 | 19.9 | Local path the planner wants the car to follow. |
| `/perception/free_space` | FreeSpace | 47 | 41 | 57,272 | 23.6 | Drivable free-space estimate from perception (where the car may go). |
| `/planning/trajectory` | Trajectory | 43 | 40 | 54,209 | 16.9 | Time-parameterised trajectory (path + speed profile). |
| `/perception/objects` | ObjectArray | 43 | 40 | 49,125 | 20.7 | Perception-stage output derived from the camera. |
| `/perception/lane_geometry` | LaneGeometry | 45 | 40 | 45,133 | 23.8 | Lane geometry / lane lines detected from the camera. |
| `/planning/behavior_state` | String | 31 | 28 | 44,730 | 20.9 | Behaviour-planner state machine output (follow-lane, stop, overtake, ...). |
| `/planning/target_speed` | Float32 | 31 | 28 | 44,719 | 20.9 | Commanded target speed from the planner. |
| `/control/command_raw` | ControlCommand | 29 | 27 | 114,658 | 50.2 | Raw control command (steer + throttle) before limiting/shaping. |
| `/safety/emergency_stop` | Bool | 27 | 26 | 22,017 | 12.9 | std_msgs/msg/Bool on /safety/emergency_stop. |
| `/vehicle/state` | VehicleState | 30 | 25 | 117,471 | 81.5 | Estimated vehicle state (pose, speed, heading) consumed by planning/control. |
| `/rosout` | Log | 19 | 19 | 14,592 | 114.2 | Aggregated ROS 2 log messages from all nodes (the run's console log). |
| `/camera/camera/color/image_raw` | Image | 16 | 16 | 48,253 | 22.1 | RealSense D435i colour image stream (the car's eye). |
| `/diagnostics` | DiagnosticArray | 16 | 16 | 1,444 | 1.2 | diagnostic_msgs health/status from nodes and drivers. |
| `/imu/data_filtered` | Imu | 17 | 15 | 122,733 | 68.2 | IMU after on-board filtering / bias removal (orientation estimate feeds fusion). |
| `/camera/camera/depth/metadata` | Metadata | 15 | 15 | 54,269 | 23.8 | RealSense D435i depth image / point data. |
| `/camera/camera/depth/camera_info` | CameraInfo | 15 | 15 | 54,260 | 23.7 | RealSense D435i depth image / point data. |
| `/camera/camera/color/camera_info` | CameraInfo | 15 | 15 | 53,786 | 23.6 | RealSense colour intrinsics (K matrix, distortion). |
| `/camera/camera/color/metadata` | Metadata | 15 | 15 | 53,767 | 23.7 | RealSense D435i camera topic. |
| `/camera/camera/depth/image_rect_raw` | Image | 15 | 15 | 48,384 | 21.3 | RealSense D435i depth image / point data. |
| `/fusion/yaw_bias_correction` | Float64 | 17 | 15 | 19,162 | 20.0 | Yaw-rate bias estimate from sensor fusion (keeps heading from drifting). |
| `/camera/camera/extrinsics/depth_to_color` | Extrinsics | 15 | 15 | 15 | 0.4 | RealSense factory extrinsics (depth->colour transform); published once (latched). |
| `/vehicle/state_raw` | VehicleState | 14 | 13 | 98,973 | 62.6 | Estimated vehicle state (pose, speed, heading) consumed by planning/control. |
| `/ultrasonic/front` | Float32 | 13 | 13 | 25,529 | 15.4 | std_msgs/msg/Float32 on /ultrasonic/front. |
| `/parameter_events` | ParameterEvent | 19 | 13 | 1,179 | 0.7 | Parameter add/change/delete events across nodes. |
| `/ekf_localization_node/transition_event` | TransitionEvent | 16 | 10 | 40 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/drift_estimator_node/transition_event` | TransitionEvent | 16 | 10 | 40 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/trajectory_controller_node/transition_event` | TransitionEvent | 16 | 10 | 40 | 0.0 | ROS 2 lifecycle transition of the trajectory controller node (configuring/activating/...). |
| `/free_space_node/transition_event` | TransitionEvent | 16 | 10 | 38 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/lane_geometry_node/transition_event` | TransitionEvent | 16 | 10 | 32 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/behavior_planner_node/transition_event` | TransitionEvent | 15 | 9 | 36 | 0.0 | ROS 2 lifecycle transition of the behaviour-planner node. |
| `/vehicle_state_node/transition_event` | TransitionEvent | 15 | 9 | 36 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/tf2_publisher_node/transition_event` | TransitionEvent | 15 | 9 | 36 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/planning/path_confidence` | Float64 | 3 | 3 | 3,243 | 19.9 | Planning-stage output. |
| `/fusion/imu_confidence` | Float64 | 4 | 2 | 6,967 | 64.0 | Sensor-fusion output combining IMU, odometry and vision into a pose/odom estimate. |
| `/planning/debug/current_goal` | String | 2 | 2 | 6,188 | 55.8 | Planning-stage output. |
| `/planning/debug/path_deviation` | Float64 | 2 | 2 | 6,127 | 65.9 | Planning-stage output. |
| `/control/debug/clamped_throttle` | Float64 | 2 | 2 | 4,273 | 40.2 | Control-stage output. |
| `/control/debug/raw_throttle` | Float64 | 2 | 2 | 4,272 | 40.2 | Control-stage output. |
| `/perception/tracked_objects` | ObjectArray | 2 | 2 | 2,186 | 20.0 | Perception-stage output derived from the camera. |
| `/planning/debug/next_maneuver` | String | 2 | 2 | 1,701 | 15.6 | Planning-stage output. |
| `/planning/debug/current_state` | String | 2 | 2 | 1,694 | 15.1 | Planning-stage output. |
| `/planning/competition_path` | Path | 2 | 2 | 875 | 8.2 | Planning-stage output. |
| `/planning/localization_confidence` | Float64 | 2 | 2 | 874 | 8.2 | Planning-stage output. |
| `/planning/current_speed_limit` | Float64 | 2 | 2 | 873 | 8.2 | Planning-stage output. |
| `/planning/current_region` | String | 2 | 2 | 873 | 8.2 | Planning-stage output. |
| `/planning/current_behavior` | String | 2 | 2 | 871 | 7.8 | Planning-stage output. |
| `/planning/competition_markers` | MarkerArray | 2 | 2 | 871 | 7.8 | Planning-stage output. |
| `/planning/current_node` | Int32 | 2 | 2 | 870 | 8.2 | Planning-stage output. |
| `/planning/mission_progress` | Float64 | 2 | 2 | 869 | 8.2 | Planning-stage output. |
| `/planning/global_path` | Path | 2 | 2 | 866 | 7.7 | Planning-stage output. |
| `/planning/mission_score_estimate` | Float64 | 2 | 2 | 860 | 8.2 | Planning-stage output. |
| `/safety/emergency` | Bool | 2 | 2 | 434 | 4.3 | std_msgs/msg/Bool on /safety/emergency. |
| `/system/vehicle_ready` | Bool | 2 | 2 | 178 | 1.6 | std_msgs/msg/Bool on /system/vehicle_ready. |
| `/system/system_state` | String | 2 | 2 | 178 | 1.6 | std_msgs/msg/String on /system/system_state. |
| `/system/runtime_health` | String | 2 | 2 | 90 | 0.8 | std_msgs/msg/String on /system/runtime_health. |
| `/planning/debug/current_node` | String | 2 | 2 | 78 | 0.7 | Planning-stage output. |
| `/perception/debug/track_count` | UInt32 | 2 | 1 | 1,557 | 14.2 | Perception-stage output derived from the camera. |
| `/perception/debug/tracker_latency_ms` | Float64 | 2 | 1 | 1,552 | 14.1 | Perception-stage output derived from the camera. |
| `/perception/debug/id_switch_count` | UInt32 | 2 | 1 | 1,552 | 14.1 | Perception-stage output derived from the camera. |
| `/perception/debug/active_tracks` | UInt16MultiArray | 2 | 1 | 1,552 | 14.1 | Perception-stage output derived from the camera. |
| `/planning/debug/fsm_transition` | String | 2 | 1 | 4 | 0.0 | Planning-stage output. |
| `/imu_driver_node/transition_event` | TransitionEvent | 1 | 1 | 4 | 0.0 | ROS 2 managed-node lifecycle transition event (node state change). |
| `/cmd_vel` | Twist | 1 | 1 | 3 | 0.0 | geometry_msgs/msg/Twist on /cmd_vel. |
| `/control/debug/supervisor_state` | String | 2 | 1 | 1 | 0.0 | Control-stage output. |
| `/safety/emergency_reason` | String | 2 | 1 | 1 | 0.0 | std_msgs/msg/String on /safety/emergency_reason. |
| `/events/write_split` | WriteSplitEvent | 19 | 0 | 0 | 0.0 | rosbag2 housekeeping: fired when the recorder rolls over to a new file. |
| `/localization/raw_position` | PointStamped | 3 | 0 | 0 | 0.0 | geometry_msgs/msg/PointStamped on /localization/raw_position. |
| `/navigation/flags` | String | 2 | 0 | 0 | 0.0 | std_msgs/msg/String on /navigation/flags. |
| `/v2x/semaphores` | String | 2 | 0 | 0 | 0.0 | std_msgs/msg/String on /v2x/semaphores. |
| `/v2x/cars` | String | 2 | 0 | 0 | 0.0 | std_msgs/msg/String on /v2x/cars. |
| `/microros/ultrasonic_front` | Range | 31 | 0 | 0 | 0.0 | Ultrasonic range reading published by the micro-ROS firmware (close-range obstacle / parking). |
| `/clicked_point` | PointStamped | 2 | 0 | 0 | 0.0 | geometry_msgs/msg/PointStamped on /clicked_point. |
| `/move_base_simple/goal` | PoseStamped | 2 | 0 | 0 | 0.0 | geometry_msgs/msg/PoseStamped on /move_base_simple/goal. |
| `/initialpose` | PoseWithCovarianceStamped | 2 | 0 | 0 | 0.0 | geometry_msgs/msg/PoseWithCovarianceStamped on /initialpose. |

> Message types link the ROS 2 interface (e.g. `sensor_msgs/Imu`, `sensor_msgs/Image`) to the custom BFMC interfaces (`bfmc_msgs/*`). The custom ones are where the autonomy logic lives.
