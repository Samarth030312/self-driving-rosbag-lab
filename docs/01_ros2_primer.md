# ROS 2 in fifteen minutes (enough to read these runs)

You do not need to install ROS to use this repo — but you do need the vocabulary. Here it is, from
first principles, using only things that appear in our recordings.

## 1. The one idea: nodes passing messages on named topics

A robot program is split into small independent processes called **nodes**. Nodes never call each
other directly. Instead:

- A node **publishes** messages onto a **topic** — a named channel, e.g. `/control/command`.
- Any number of nodes **subscribe** to that topic and receive every message.

This is the *publish/subscribe* pattern. The publisher does not know or care who is listening. That
is why you can **record every topic to a file** (a rosbag) and replay it later into Foxglove: the
recorder is just another subscriber, and playback is just another publisher.

```
 [perception node] --/perception/lane_geometry--> [planning node] --/planning/trajectory--> [control node]
```

## 2. Messages have types

Every topic carries exactly one **message type** — a fixed schema. Examples from our data:

- `sensor_msgs/Imu` on `/microros/imu_raw` — linear acceleration + angular velocity + orientation.
- `sensor_msgs/Image` on `/camera/camera/color/image_raw` — a camera frame (height, width, encoding, pixel bytes).
- `bfmc_msgs/ControlCommand` on `/control/command` — our **custom** type holding `steering_angle`,
  `throttle` and `brake` (three `float32` fields).

Standard types (`sensor_msgs`, `std_msgs`, `geometry_msgs`) are shared across all of ROS. Types that
start with `bfmc_msgs/` are **defined by this project** — they are where the autonomy logic lives,
and their definitions travel *inside* the MCAP file, so Foxglove can decode them with no extra setup.

## 3. Rate: messages per second (Hz)

A topic has a **publish rate** measured in hertz (Hz) = messages per second. `/microros/imu_raw`
runs near 88 Hz (a message every ~11 ms); the camera near 24 Hz (every ~42 ms). Rate is the single
most important health signal in a recording — the [rate-math doc](04_rate_and_frequency_math.md)
shows how to compute and judge it yourself.

## 4. QoS: the delivery contract

When a publisher and subscriber connect they agree on **Quality of Service**: mainly
- **Reliability** — `RELIABLE` (retransmit until delivered) or `BEST_EFFORT` (fire and forget, used
  for high-rate sensor/camera streams where a late frame is useless).
- **Durability** — `VOLATILE` (only future messages) or `TRANSIENT_LOCAL` (latched: a late joiner
  still gets the last message — used for things published once, like camera `extrinsics` or `/tf_static`).

Our bags record the QoS of every topic; a reliability mismatch between two nodes is a classic reason
a subscriber "hears nothing" even though the publisher is alive.

## 5. Lifecycle (managed) nodes

Some nodes are **managed**: they move through states `unconfigured → inactive → active`. Each change
emits a `lifecycle_msgs/TransitionEvent` on a `..._node/transition_event` topic. If you see such a
topic in a bag with **zero messages**, that node never transitioned — a strong hint the pipeline
never fully started. We see exactly this in several of the failure-set runs.

## 6. The transform tree: `/tf` and `/tf_static`

Robotics is full of coordinate frames: the camera, the IMU, the car body, the world. `/tf_static`
publishes the *fixed* relationships once (latched); `/tf` publishes the *moving* ones continuously.
Together they let a tool place every sensor's data into one consistent 3-D scene. You rarely inspect
`/tf` directly — you *rely* on it when Foxglove draws the car in 3-D.

---

That's the whole model: **nodes** publish typed **messages** on **topics** at some **rate** under a
**QoS** contract, some nodes have a **lifecycle**, and **tf** ties their frames together. Everything
in [runs/](../runs/) is just these five ideas, measured.
