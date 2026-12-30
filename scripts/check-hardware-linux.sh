#!/usr/bin/env bash
# Ranked By Task - read-only hardware check for Linux.
# Prints RAM, GPU and VRAM information. Does not install, write or upload anything.
set -u
LC_ALL=C
export LC_ALL

echo "Ranked By Task - hardware check (Linux)"
echo
echo "System RAM"
if [ -r /proc/meminfo ]; then
  awk '
    /^MemTotal:/ { total=$2 }
    /^MemAvailable:/ { avail=$2; have=1 }
    END {
      if (total) printf "  Total:     %.1f GiB\n", total/1024/1024; else print "  Total:     unavailable"
      if (have)  printf "  Available: %.1f GiB\n", avail/1024/1024
    }' /proc/meminfo
else
  echo "  Unavailable"
fi
echo

echo "Graphics processors"
found=0
if command -v nvidia-smi >/dev/null 2>&1; then
  if nv=$(nvidia-smi --query-gpu=name,memory.total,memory.free --format=csv,noheader,nounits 2>/dev/null) && [ -n "$nv" ]; then
    printf '%s\n' "$nv" | awk -F',' '
      {
        sub(/^[[:space:]]+/, "", $1)
        printf "  %s\n", $1
        if ($2 ~ /^[[:space:]]*[0-9]+([.][0-9]+)?[[:space:]]*$/)
          printf "    VRAM total: %.1f GiB\n", $2/1024
        else print "    VRAM total: unavailable"
        if ($3 ~ /^[[:space:]]*[0-9]+([.][0-9]+)?[[:space:]]*$/)
          printf "    VRAM free:  %.1f GiB\n", $3/1024
      }'
    found=1
  fi
fi

if command -v lspci >/dev/null 2>&1; then
  pci=$(lspci 2>/dev/null | grep -Ei 'VGA compatible controller|3D controller|Display controller' || true)
  if [ -n "$pci" ]; then
    printf '%s\n' "$pci" | sed 's/^/  PCI device: /'
    found=1
  fi
fi

shopt -s nullglob
for card in /sys/class/drm/card[0-9]*; do
  base=$(basename "$card")
  [[ "$base" =~ ^card[0-9]+$ ]] || continue
  dev="$card/device"
  vendor="unknown"
  if [ -r "$dev/vendor" ]; then
    read -r vendor < "$dev/vendor" || true
  fi
  case "$vendor" in
    0x1002) vname="AMD" ;;
    0x10de) vname="NVIDIA" ;;
    0x8086) vname="Intel" ;;
    *) vname="vendor $vendor" ;;
  esac
  if [ -r "$dev/mem_info_vram_total" ]; then
    bytes=""
    read -r bytes < "$dev/mem_info_vram_total" || true
    if [[ "$bytes" =~ ^[0-9]+$ ]]; then
      awk -v b="$bytes" -v c="$base" -v v="$vname" 'BEGIN { printf "  %s (%s): VRAM total %.1f GiB\n", c, v, b/1073741824 }'
      found=1
    fi
  fi
done

if [ "$found" -eq 0 ]; then
  echo "  No GPU information found. Some virtual machines and containers expose less information."
fi
echo
echo "Notes: PCI entries and VRAM entries may describe the same GPU."
echo "Integrated graphics share system RAM. 1 GiB = 1,073,741,824 bytes."
