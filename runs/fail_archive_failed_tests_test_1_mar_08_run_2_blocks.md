# fail_archive_failed_tests_test_1_mar_08_run_2_blocks  —  GREEN

*fail run · 2,578 messages · 8 topics · 17 s · camera: no*

## Verdict

- 🟢 all core topics present, near target rate, full coverage, no long gaps

## The numbers that decided it

| Signal | Value | Meaning |
|---|---|---|
| control max gap | 56 ms | deadman = 500 ms (ok) |
| zero topics | 2 | declared but never published |
| low-coverage topics | 0 | node ended before the run did |

![topic rates](../charts/fail/fail_archive_failed_tests_test_1_mar_08_run_2_blocks_hz.png)

![activity timeline](../charts/fail/fail_archive_failed_tests_test_1_mar_08_run_2_blocks_timeline.png)
*Each row is a topic; gaps in a row are dropouts.*

## What happened — first-principles read

- **Pipeline not fully up:** core topic(s) `/microros/imu_raw`, `/perception/image_preprocessed` never published — a node that was expected did not start.
- **Coverage:** the thinnest core stream `/control/command` was active for 100% of the 17 s recording.

## Declared-but-silent topics

These nodes were expected but published nothing — the clearest failure signal:

- `/perception/free_space`
- `/perception/objects`

## All active topics

| Topic | Type | msgs | Hz | nominal Hz | jitter ms | p99 ms | max gap ms | gaps | coverage |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `/control/command_raw` | ControlCommand | 858 | 49.7 | 50.0 | 6.0 | 38 | 56 | 0 | 1.00 |
| `/control/command` | ControlCommand | 857 | 49.8 | 49.7 | 6.4 | 39 | 56 | 0 | 1.00 |
| `/planning/behavior_state` | String | 345 | 20.0 | 20.0 | 6.7 | 69 | 79 | 0 | 1.00 |
| `/planning/target_speed` | Float32 | 345 | 20.0 | 20.0 | 6.9 | 68 | 79 | 0 | 1.00 |
| `/safety/emergency_stop` | Bool | 172 | 10.0 | 10.0 | 4.3 | 108 | 129 | 0 | 0.99 |
| `/tf_static` | TFMessage | 1 | 0.0 | 0.0 | 0.0 | 0 | 0 | 0 | 0.00 |

*See [how to read a run](../docs/07_how_to_read_a_run.md) for what each column means.*
