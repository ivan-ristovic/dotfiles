#!/bin/bash
set -e

intel_no_turbo=/sys/devices/system/cpu/intel_pstate/no_turbo
generic_boost=/sys/devices/system/cpu/cpufreq/boost

if [[ -w "$intel_no_turbo" ]]; then
  echo 1 | tee "$intel_no_turbo"
elif [[ -w "$generic_boost" ]]; then
  echo 0 | tee "$generic_boost"
else
  echo "No supported CPU boost control found." >&2
  exit 1
fi

