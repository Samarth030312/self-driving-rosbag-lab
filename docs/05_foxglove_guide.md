# Foxglove: see the car think, in real time

[Foxglove](https://foxglove.dev) is a free visualization app for robotics data. It runs on
**Windows, macOS and Linux** and opens our `.mcap` files directly — **no ROS install needed**. This
is the fastest way to *feel* what a run was like before you read any numbers.

## Install and open a run (2 minutes)

1. Download Foxglove for your OS from foxglove.dev and install it.
2. **Open local file** → pick any `runs/prime/<run>/*.mcap`.
3. Press play. The timeline at the bottom scrubs through the whole run; drag it to jump anywhere.

That's it — the custom `bfmc_msgs` decode automatically because their schemas are inside the file.

## Load the ready-made layout

Instead of building panels by hand, use ours: **Layout → Import from file →
[`foxglove/bfmc_run_review.json`](../foxglove/bfmc_run_review.json)**. It opens a review dashboard
wired to the real topic names:

| Panel | Topic(s) | What you learn |
|---|---|---|
| **3D** | `/tf`, `/tf_static`, `/perception/*` | the car and its sensors placed in one scene; where it thought the lane and free space were |
| **Image** | `/camera/camera/color/image_raw`, `/perception/image_preprocessed` | what the camera actually saw, frame by frame |
| **Plot** | `/microros/imu_raw` (accel/gyro) | the ride: bumps, turns, vibration |
| **Plot** | `/control/command` (steering_angle, throttle, brake) | what the car decided to do |
| **State Transitions** | `*_node/transition_event` | whether the lifecycle nodes actually went *active* |
| **Raw Messages** | `/planning/behavior_state` | the behaviour state machine, in words |
| **Topic list / Diagnostics** | `/diagnostics` | per-node health as reported at runtime |

## The ideas that make Foxglove click

- **Everything is time-synchronised.** The playhead is one clock; every panel shows that instant.
  Line up a swerve in the steering plot with the camera image at the same time and you see *why* the
  car turned.
- **Plots are just the message fields over time.** Drag any numeric field (e.g.
  `/control/command.steering_angle`) into a Plot panel and it draws. This is the same data the
  [rate math](04_rate_and_frequency_math.md) chews on — the plot is the human view, the CSV is the
  machine view.
- **The 3D panel needs `/tf`.** Frames come from the transform tree; if `/tf` is missing or sparse in
  a run, the 3D scene will be empty or frozen — itself a finding.
- **Gaps are visible.** A topic that stops publishing shows a flat line / frozen image while the
  playhead keeps moving. That is a dropout you can *watch*, then quantify in the per-run report.

## From watching to measuring

Foxglove answers "what happened and did it feel right?". The per-run reports in [runs/](../runs/)
answer "exactly how often, how late, how much was lost?". Use them together: **watch the run, spot
something odd, then open the run's report to put a number on it.** That loop — eyeball, then
measure — is the whole skill of data testing a self-driving stack.
