# micro-ROS: how a $5 microcontroller joins the ROS 2 graph

The fastest, most safety-critical topic in every run — `/microros/imu_raw` — does **not** come from
the Jetson. It comes from an **STM32F401RE** microcontroller running [micro-ROS](https://micro.ros.org).
Understanding that link explains several things you will see in the data.

## 1. Why a microcontroller at all

The Jetson runs Linux, which is **not real-time**: it can pause a process for tens of milliseconds
whenever it feels like it. That is fine for vision and planning, fatal for the actuator loop. So the
car splits the brain in two:

- **Jetson (Linux, full ROS 2)** — camera, perception, planning, control *decision*.
- **STM32 (bare-metal + FreeRTOS, micro-ROS)** — reads the IMU, drives the steering servo and the
  ESC through hardware PWM, and runs the last-resort **safety floor**.

micro-ROS is a tiny ROS 2 client that runs on the microcontroller. It talks to a **micro-ROS agent**
process on the Jetson over a serial link; the agent bridges the MCU's publishers and subscribers into
the normal ROS 2 graph. That is why the topics are namespaced `/microros/...` — they are the bridge's
view of the board.

## 2. What the firmware actually does (ground truth)

From this project's STM32 firmware:

- Reads a **BNO085 IMU at 100 Hz** and publishes it over micro-ROS.
- **Subscribes** to `/control/command` from the Jetson and drives a steering servo + a Quicrun ESC
  via TIM2 PWM (neutral = **1500 µs**).
- Runs a **1 kHz cooperative loop**: spin the micro-ROS executor → read the IMU when its interrupt
  fires → publish → update the deadman and PWM.
- **Safety floor, defense in depth:**
  - a **500 ms command-silence deadman** — if no `/control/command` arrives for half a second, PWM is
    forced back to neutral (the car coasts to a stop);
  - Cortex-M **fault handlers** reset the outputs to the boot-time neutral state;
  - boot-time PWM is latched neutral during the ~2 s IMU calibration window.

## 3. What this means when you read a bag

Two concrete, checkable consequences — this is the payoff of knowing the firmware:

1. **IMU rate is a transport health meter.** The firmware *produces* 100 Hz. If `/microros/imu_raw`
   in a bag shows meaningfully less (our runs land around ~88 Hz), the shortfall is in the
   **serial-agent transport or the recorder**, not the sensor. A *collapsing* IMU rate mid-run points
   to the agent link choking.

2. **A gap > 500 ms on `/control/command` means the car physically stopped.** The deadman cannot be
   seen in the bag directly — it lives on the MCU — but its *trigger condition* is visible: any
   command-silence longer than half a second forced PWM neutral. So when a per-run report flags a
   0.5 s+ gap on `/control/command`, read it as "the safety floor fired and the car went limp here",
   and look at what the upstream nodes were doing at that timestamp.

> Takeaway: the microcontroller is the car's reflex arc. It is deliberately dumb and deliberately
> reliable, and it will override the clever Linux brain the instant that brain goes quiet. Much of
> judging a run is checking whether the reflex arc ever had to take over.
