# The stack, as a diagram

Every arrow below is a **real ROS 2 topic** that appears in these recordings (see the
[topic dictionary](06_topic_dictionary.md) for rates and message counts). Read it top to bottom:
sense → understand → decide → act, with a safety layer and a transform tree running alongside.

```mermaid
flowchart TD
    subgraph MCU["STM32 firmware (micro-ROS)"]
      IMU["/microros/imu_raw (sensor_msgs/Imu, ~88 Hz)"]
      US["/microros/ultrasonic (range)"]
    end
    subgraph CAM["RealSense D435i"]
      COL["/camera/camera/color/image_raw (~24 Hz)"]
      DEP["/camera/camera/depth/image_rect_raw"]
    end

    IMU --> FUS["Sensor fusion"]
    FUS --> IMUF["/imu/data_filtered"]
    FUS --> YAW["/fusion/yaw_bias_correction"]
    FUS --> VST["/vehicle/state (~81 Hz)"]

    COL --> PRE["/perception/image_preprocessed (~24 Hz)"]
    PRE --> PERC["Perception"]
    PERC --> LANE["/perception/lane_geometry"]
    PERC --> OBJ["/perception/objects"]
    PERC --> FREE["/perception/free_space"]

    LANE --> PLAN["Planning"]
    OBJ --> PLAN
    FREE --> PLAN
    VST --> PLAN
    PLAN --> BEH["/planning/behavior_state"]
    PLAN --> TRAJ["/planning/trajectory"]
    PLAN --> LP["/planning/local_path"]
    PLAN --> TS["/planning/target_speed"]

    TRAJ --> CTRL["Control"]
    TS --> CTRL
    VST --> CTRL
    CTRL --> CRAW["/control/command_raw (~50 Hz)"]
    CRAW --> CMD["/control/command (~52 Hz)"]
    CMD --> ACT["actuators: steering servo + drive VESC"]
    ACT -.-> MCU

    ESTOP["/safety/emergency_stop"] -. overrides .-> CMD
    TFS["/tf_static (latched)"] -.-> ALL(("every node"))
    TF["/tf (~99 Hz)"] -.-> ALL
```

## Why it is shaped like this

- **One high-rate heartbeat.** `/microros/imu_raw` is the fastest real sensor (~88 Hz). If it drops,
  fusion and control are flying blind — so its regularity is the first thing to check in any run.
- **Vision is the slow, expensive stage.** The camera and everything derived from it run near
  ~24 Hz. The whole perception→planning chain is paced by it.
- **Two control topics.** `/control/command_raw` is what the controller *wants*; `/control/command`
  is what is actually allowed out after limiting and the safety override. Comparing them shows when
  the safety layer intervened.
- **The transform tree (`/tf`, `/tf_static`)** is not "data" you watch — it is the geometry glue
  that lets Foxglove draw the camera, the car body and the track in one 3-D scene.

A run is "healthy" when each of these arrows is alive at its expected rate for the whole recording.
When an arrow goes silent partway through, that is a dropout; when a whole branch is missing, a node
never started. Both are exactly what the [per-run reports](../runs/) measure.
