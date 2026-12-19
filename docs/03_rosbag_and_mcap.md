# Rosbags and MCAP: what the files in `runs/` actually are

A **rosbag** is a recording of a ROS 2 session: every message on every recorded topic, stamped with
the time it was sent, written to disk so you can replay or analyse it later. Our recordings use the
**MCAP** container (`.mcap`), the modern default for ROS 2.

## What is inside an `.mcap` file

Think of it as four things zipped into one file:

1. **Schemas** — the definition of every message type used (e.g. the fields of `sensor_msgs/Imu` and
   of our custom `bfmc_msgs/ControlCommand`). Because the schema travels *inside the file*, a reader
   needs nothing else to decode the data. This is why Foxglove can open our custom messages on a
   Windows laptop with no ROS install.
2. **Channels** — one per recorded topic, linking a topic name to its schema and its QoS.
3. **Messages** — the payloads, each tagged with its channel and two timestamps: `publish_time`
   (when the node sent it) and `log_time` (when the recorder wrote it).
4. **A summary + index** at the end — per-channel message counts, the start/end time, and byte
   offsets so a tool can seek instantly instead of scanning the whole file.

Alongside each bag is a small `metadata.yaml` that rosbag2 writes: the storage format, total message
count, duration, and the topic list with per-topic counts. Our inventory reads exactly this file to
describe a bag *without* opening the big data — cheap and fast.

## Inspecting a bag

If you have ROS 2 installed:

```bash
ros2 bag info runs/prime/run07_ontrack          # human summary: topics, types, counts, duration
```

If you only have the stand-alone MCAP CLI (no ROS needed, available for Windows/macOS/Linux):

```bash
mcap info   runs/prime/run07_ontrack/*.mcap      # message counts, schemas, chunk layout
mcap doctor runs/prime/run07_ontrack/*.mcap      # check the file is well-formed / not truncated
```

And to *watch* it, you need no CLI at all — just drag the `.mcap` into Foxglove
([guide](05_foxglove_guide.md)).

## Why the timestamps matter

Every number in the per-run analysis comes from the message timestamps:

- Sorting one topic's timestamps and taking the differences gives the **inter-arrival times** — the
  raw material for rate, jitter and gap detection ([the math](04_rate_and_frequency_math.md)).
- Comparing timestamps *across* topics (camera frame → the lane message derived from it → the control
  command) gives the **end-to-end latency** of the autonomy pipeline.

A truncated or corrupt bag (recorder killed mid-write) shows up as a file whose index is missing or
whose last chunk is short — `mcap doctor` catches it, and in the data it looks like every topic
ending abruptly at the same instant.
