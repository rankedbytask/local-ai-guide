# Ollama setup

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

Ollama is a convenient way to download a model and chat with it from the terminal.

## Install

| System | Instructions |
| --- | --- |
| **Windows** | Download and run the Windows installer from [ollama.com/download](https://ollama.com/download). Reopen PowerShell or Command Prompt afterward. Ollama lists Windows 10 22H2 or newer. |
| **macOS** | Download Ollama and drag it to Applications. Open it and allow the command-line link if prompted. Ollama lists macOS 14 Sonoma or newer. Intel Macs use the CPU only. |
| **Linux** | Use the official installer described below, or follow the manual installation instructions. |

For Linux, the [official Linux instructions](https://docs.ollama.com/linux) give this command:

```bash
curl -fsSL https://ollama.com/install.sh | sh
```

This downloads and runs an installation script. If you want to inspect it first, download it and read it, or use the [manual installation](https://docs.ollama.com/linux#manual-install).

Check the installation:

```bash
ollama -v
```

## Run your first model

```bash
ollama run llama3.2:3b
```

The first run downloads the model. The [Llama 3.2 listing](https://ollama.com/library/llama3.2/tags) shows this version as a 2.0 GB download. When the prompt appears, ask a question. Type `/bye` to exit.

Want an even smaller first download? Try `ollama run qwen3:0.6b`, listed as 523 MB on the [Qwen3 tags page](https://ollama.com/library/qwen3/tags).

## Useful commands

```bash
ollama pull qwen3:8b
ollama ls
ollama ps
ollama stop qwen3:8b
ollama rm qwen3:8b
```

| Command | What it does |
| --- | --- |
| `ollama pull qwen3:8b` | Downloads a model without starting a chat. |
| `ollama ls` | Lists downloaded models. |
| `ollama ps` | Shows models currently loaded in memory and whether they use CPU or GPU. |
| `ollama stop qwen3:8b` | Unloads a running model and frees its memory. |
| `ollama rm qwen3:8b` | Deletes a downloaded model to free disk space. |

These commands are the same on Windows, macOS and Linux.

## Ask about an image

Use a model that accepts images:

```bash
ollama run gemma3:4b "Describe this image. ./photo.jpg"
```

Replace `./photo.jpg` with the path to your image.

## Keep everything local

Ollama also offers cloud models. Choose a local model tag, and see the [Ollama FAQ](https://docs.ollama.com/faq#how-do-i-disable-ollama-cloud-features) if you want to disable cloud features.

## Sources

- [Ollama for Windows](https://docs.ollama.com/windows) — installation, Windows requirements and model storage.
- [Ollama for macOS](https://docs.ollama.com/macos)
- [Ollama for Linux](https://docs.ollama.com/linux)
- [Ollama quick start](https://docs.ollama.com/quickstart)
- [Ollama CLI reference](https://docs.ollama.com/cli)
- [Ollama context length](https://docs.ollama.com/context-length)


---

The Ranked By Task team
