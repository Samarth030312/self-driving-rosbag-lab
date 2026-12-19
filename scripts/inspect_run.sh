#!/usr/bin/env bash
# Inspect a downloaded run with no Python. Needs either ROS 2 (ros2 bag) or the
# stand-alone mcap CLI (https://github.com/foxglove/mcap/releases).
# Usage: ./inspect_run.sh /path/to/run_dir_or_file.mcap
set -euo pipefail
target="${1:?usage: inspect_run.sh <run_dir | file.mcap>}"
if [ -d "$target" ]; then
  mcap_file=$(find "$target" -name '*.mcap' | head -1)
else
  mcap_file="$target"
fi
echo "== run: $mcap_file =="
if command -v ros2 >/dev/null 2>&1; then
  echo "-- ros2 bag info --"; ros2 bag info "$(dirname "$mcap_file")"
elif command -v mcap >/dev/null 2>&1; then
  echo "-- mcap info --";   mcap info "$mcap_file"
  echo "-- mcap doctor --"; mcap doctor "$mcap_file"
else
  echo "Install ROS 2 or the mcap CLI, or just open the file in Foxglove (see docs/05)."
  exit 1
fi
