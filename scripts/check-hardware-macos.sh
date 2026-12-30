#!/usr/bin/env bash
# Ranked By Task - read-only hardware check for macOS.
# Prints RAM, GPU and VRAM information. Does not install, write or upload anything.
set -u

echo "Ranked By Task - hardware check (macOS)"
echo

bytes=$(sysctl -n hw.memsize 2>/dev/null || true)
echo "System RAM"
if [[ "$bytes" =~ ^[0-9]+$ ]]; then
  awk -v b="$bytes" 'BEGIN { printf "  Total: %.1f GiB\n", b/1073741824 }'
else
  echo "  Total: unavailable"
fi

chip=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || true)
if [ -n "$chip" ]; then
  echo "  Processor: $chip"
fi
arch=$(sysctl -n hw.optional.arm64 2>/dev/null || true)

echo
echo "Graphics processors"
graphics=$(system_profiler SPDisplaysDataType 2>/dev/null || true)
if [ -n "$graphics" ]; then
  # Print only graphics fields; omit display serial numbers and identifiers.
  printf '%s\n' "$graphics" | grep -E '^[[:space:]]*(Chipset Model|Type|Bus|VRAM|Total Number of Cores|Metal Support|Metal Family):' || true
else
  echo "  Graphics information unavailable."
fi

echo
if [ "$arch" = "1" ] || [[ "$chip" == Apple* ]]; then
  echo "Apple silicon uses unified memory: the CPU and GPU share system RAM."
  echo "There is no separate dedicated VRAM figure. Leave memory available for macOS and other apps."
else
  echo "If no VRAM value is shown, macOS did not report a dedicated amount for that GPU."
fi
echo "1 GiB = 1,073,741,824 bytes."
