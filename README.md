# Self-driving rosbag lab — a real autonomous car's data, explained from first principles

This repository is a **learn-by-doing dataset and analysis kit** built from the actual ROS 2
recordings of a 1/10-scale autonomous car (the OdyssiX Bosch Future Mobility Challenge platform:
NVIDIA Jetson Orin Nano + STM32 micro-ROS firmware + Intel RealSense D435i). It is meant for one
purpose: so that **anyone — a new team member, a student, a curious engineer — can open these runs,
understand what a self-driving stack actually publishes, and learn to tell a good run from a broken
one.** No prior ROS 2 experience assumed.

Everything here is **open and reproducible**. The recordings are standard [MCAP](docs/03_rosbag_and_mcap.md)
files that open directly in [Foxglove](docs/05_foxglove_guide.md) on Windows, macOS or Linux — no ROS
install required to *look* at the data.

## What's inside

| You want to… | Go to |
|---|---|
| Understand ROS 2 in 15 minutes | [docs/01 — ROS 2 primer](docs/01_ros2_primer.md) |
| Understand the STM32 ↔ computer link | [docs/02 — micro-ROS primer](docs/02_microros_primer.md) |
| Know what a rosbag / MCAP file is | [docs/03 — rosbags & MCAP](docs/03_rosbag_and_mcap.md) |
| Do the frequency / rate math yourself | [docs/04 — rate & frequency math](docs/04_rate_and_frequency_math.md) |
| Open a run in Foxglove and visualize it live | [docs/05 — Foxglove guide](docs/05_foxglove_guide.md) |
| Look up every topic in the data | [docs/06 — topic dictionary](docs/06_topic_dictionary.md) |
| Learn to judge a run from first principles | [docs/07 — how to read a run](docs/07_how_to_read_a_run.md) |
| See the whole pipeline as a diagram | [docs/00 — stack architecture](docs/00_stack_architecture.md) |
| Read the per-run findings | [runs/](runs/) |
| See the cross-run conclusions | [docs/08 — overall findings](docs/08_findings_overall.md) |

## The dataset at a glance

- **8 on-track runs** (`runs/run06_ontrack` … `run13_ontrack`, `fulltrack_20260519`) — full autonomy
  stack recorded: camera, perception, planning, control, IMU, safety. 24–72 topics each.
- **A failure / learning set** (`runs/fail_*`) — earlier and aborted tests. These are *deliberately
  kept* because a run where the pipeline stalled teaches more than a clean one.
- Every run has: a topic table, rate/jitter/gap analysis, activity-timeline and rate charts, and —
  for camera runs — exposure / focus / motion analysis with sample frames.

## How the analysis was produced

The heavy lifting (reading ~100 GB of messages, per-frame computer-vision metrics) runs on an **HPC
cluster** as parallel Slurm array jobs (CPU nodes for timing analysis, NVIDIA H100 GPUs for the
vision pass). This repo ships the **results** (compact JSON/CSV + charts) and the Foxglove layouts —
so you reproduce the *visualization* in seconds and can re-run the *compute* at scale if you want.

> New here? Read [docs/01](docs/01_ros2_primer.md) → [docs/05](docs/05_foxglove_guide.md) →
> open any folder under [runs/](runs/). That's the whole on-ramp.
