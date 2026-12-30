# Check your hardware

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

## Run the script for your system

Download this repository using **Code → Download ZIP**, extract it, and open a terminal in the extracted folder. The scripts only read and print information. They don't need administrator access for normal use, save files, or send data anywhere.

### Windows

Open PowerShell and run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\check-hardware-windows.ps1
```

This bypass applies only to that process. Read the script before running it if you prefer. If your organization's policies block scripts, check manually using the steps below.

### macOS

```bash
bash scripts/check-hardware-macos.sh
```

### Linux

```bash
bash scripts/check-hardware-linux.sh
```

The Linux script reads memory information from `/proc/meminfo`. For graphics, it uses `nvidia-smi`, `lspci` and information exposed by the kernel when those are available.

## Read the results

- **RAM** is your computer's main memory.
- **VRAM** is memory dedicated to a graphics card. A model generally needs enough memory for its weights plus the conversation and other runtime overhead.
- **Unified memory** on Apple silicon Macs is shared by the CPU and GPU. Don't add a separate VRAM number to it.
- The scripts report **GiB**, where 1 GiB is 1,073,741,824 bytes. Model download pages often label sizes as GB, and rounding differs.
- If a value is unavailable, the script says so rather than guessing.

## Check manually

- **Windows:** open Task Manager, select **Performance**, then **Memory** or **GPU**. The GPU view shows dedicated and shared GPU memory.
- **macOS:** open the Apple menu and choose **About This Mac**.
- **Linux:** use your desktop's system information panel.

For Windows, the script avoids the `AdapterRAM` field because that field can report less memory than a graphics card actually has. It uses NVIDIA's tool or the memory size reported by the display driver instead.

Windows hardware report not showing a GPU value? Integrated graphics often share system RAM. See the troubleshooting guide.

## Next steps

Compare your results with [Memory and quantization](memory-and-quantization.md).


---

The Ranked By Task team
