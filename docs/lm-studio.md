# LM Studio setup

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

LM Studio is a desktop application for downloading language models and chatting with them without typing terminal commands.

## Check compatibility

| System | Requirements published by LM Studio |
| --- | --- |
| **Windows** | x64 or supported ARM systems. x64 processors need AVX2. At least 16 GB RAM and 4 GB dedicated VRAM are recommended. |
| **macOS** | Apple silicon and macOS 14 or newer. LM Studio recommends 16 GB or more. It says 8 GB Macs may still work with smaller models and modest context sizes. Intel Macs are not supported. |
| **Linux** | Distributed as an AppImage for x64 and ARM64. Ubuntu 20.04 or newer is required; LM Studio notes that versions newer than Ubuntu 22 are not as thoroughly tested. |

## Install

1. Go to [lmstudio.ai/download](https://lmstudio.ai/download).
2. Download the installer for your operating system.
3. On Windows, run the installer. On macOS, open the downloaded disk image and move LM Studio to Applications.
4. On Linux, make the downloaded AppImage executable and start it. Replace the filename below with the name of your download:

```bash
chmod u+x LM-Studio*.AppImage
./LM-Studio*.AppImage
```

## Download a model and chat

1. Open the **Discover** tab. Search for a model, for example `Llama`, `Qwen` or `Gemma`.
2. Choose a download. If you see several versions, such as `Q4_K_M` and `Q8_0`, they are compressed versions of the same model. LM Studio suggests choosing a 4-bit option or higher if your machine can run it.
3. Wait for the download to finish.
4. Open **Chat**, open the model loader, and select the downloaded model. The shortcut is **Ctrl+L** on Windows and Linux or **Cmd+L** on macOS.
5. Start with a short prompt. If loading fails, try a smaller model or reduce the context length.

## Chat with a document

Drag a document into a chat. According to LM Studio, document processing stays on your machine. Start with a short document if you have limited memory.

## Use LM Studio offline

Download the app, model and any required runtime first. Chatting with downloaded local models and documents can then work offline. Searching for and downloading new models requires an internet connection.

## Free up disk space

Open **My Models** to review downloaded models. LM Studio's documentation also explains how to change the models directory there.

## Sources

- [LM Studio system requirements](https://lmstudio.ai/docs/app/system-requirements)
- [Get started with LM Studio](https://lmstudio.ai/docs/app/basics)
- [Download a model](https://lmstudio.ai/docs/app/basics/download-model)
- [LM Studio offline operation](https://lmstudio.ai/docs/app/offline)


---

The Ranked By Task team
