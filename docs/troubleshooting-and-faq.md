# Troubleshooting and FAQ

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

## Contents

- [Installation and startup](#installation-and-startup)
- [Memory and speed](#memory-and-speed)
- [Downloads and model output](#downloads-and-model-output)
- [Privacy](#privacy)
- [FAQ](#faq)
- [Getting more help](#getting-more-help)

## Installation and startup

### The terminal says ollama or llama is not recognized

Close the terminal and open a new one so it picks up changes made during installation. If that doesn't help, check that the installation completed. On a Mac, Ollama may ask to create a command-line link when you first open it. See [Ollama for macOS](https://docs.ollama.com/macos).

For llama.cpp, some builds provide `llama-cli` and `llama-server`. Try those commands if `llama` isn't available. See [llama.cpp installation](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md).

### Ollama can't connect to its server

Start the Ollama app. If you're running Ollama manually, run `ollama serve` in one terminal and leave it open. In another terminal, try your command again.

If the server reports that the address is already in use, another Ollama server may already be running. Check `ollama ls` before starting another one. Ollama's local API uses port 11434 by default. See the [Ollama FAQ](https://docs.ollama.com/faq).

### LM Studio won't run on my Intel Mac

LM Studio does not support Intel-based Macs. Ollama supports Intel Macs running macOS 14 or newer, using the CPU only. See [LM Studio system requirements](https://lmstudio.ai/docs/app/system-requirements) and [Ollama for macOS](https://docs.ollama.com/macos).

### The llama.cpp browser page won't open

Check the terminal for the address and port printed by the server, and leave that terminal running. The command in our [llama.cpp guide](llama-cpp.md) explicitly uses port 8080 on `127.0.0.1`. If that port is in use, choose another port, such as `--port 8081`. See the [llama.cpp server documentation](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md).

## Memory and speed

### The model fails to load or runs out of memory

1. Unload other models. In Ollama, use `ollama ps` and then `ollama stop MODEL`, replacing `MODEL` with the model's name.
2. Reduce the context length.
3. Try a smaller model or a more compressed version, such as a 4-bit download.
4. Close other applications that use a lot of memory.

See [Memory and quantization](memory-and-quantization.md) and [Ollama context length](https://docs.ollama.com/context-length).

### The model runs on the CPU instead of the GPU

- Check the [Ollama GPU compatibility list](https://docs.ollama.com/gpu).
- Update your graphics driver using instructions from your computer or graphics card maker.
- Run `ollama ps` to see the split between CPU and GPU.
- If the model is too large for your VRAM, try a smaller one. Ollama documents this check in its [context length guide](https://docs.ollama.com/context-length).
- If you use a Mac, remember that Apple silicon shares memory between CPU and GPU.

### Windows shows unusual characters during an Ollama download

Ollama says some older Windows 10 terminal fonts don't display its progress characters correctly. Change the terminal font. See [Ollama for Windows](https://docs.ollama.com/windows).

### The disk is full

List downloaded Ollama models with `ollama ls` and remove one you no longer need with `ollama rm MODEL`. You can also move Ollama's model storage by setting `OLLAMA_MODELS`. See [Ollama FAQ: model storage](https://docs.ollama.com/faq#where-are-models-stored).

Default Ollama model locations:

| System | Location |
| --- | --- |
| Windows | `C:\Users\<your-user>\.ollama\models` |
| macOS | `~/.ollama/models` |
| Linux, standard installer | `/usr/share/ollama/.ollama/models` |

In LM Studio, manage downloaded models under **My Models**. See [Download a model](https://lmstudio.ai/docs/app/basics/download-model).

## Downloads and model output

### A model name or tag isn't found

Open the model's page in the [Ollama library](https://ollama.com/library) and copy the exact tag. Tags can change or be retired. Don't assume every size exists for every model.

### A downloaded model won't open in llama.cpp

Check that the file is a GGUF model and that the download completed. Some newer models require a newer version of the runtime. Update llama.cpp and check the model card for compatibility. Image-capable models may also need an additional component; follow the model publisher's instructions.

### The model doesn't respond to an image

Check that the model accepts image input. For example, the Ollama listing for [Llama 3.2](https://ollama.com/library/llama3.2) says text only, while [Gemma 3](https://ollama.com/library/gemma3) includes models that accept images.

### The answer is wrong or invents details

Local models can produce incorrect answers. Give the model the relevant source text, ask a more specific question, and check important facts independently. For recent information, use a tool with access to current sources.

### The model forgets the beginning of a long conversation

The conversation may be longer than the configured context. Start a new chat with a short summary, or increase the context length if you have enough memory. See [Ollama context length](https://docs.ollama.com/context-length).

## Privacy

### Does Ollama send my conversations online?

Ollama says it doesn't see prompts or data when models run locally. If you use its cloud models, those prompts are processed by Ollama's cloud service. You can disable Ollama cloud features with `OLLAMA_NO_CLOUD=1` and restart Ollama. See the [Ollama FAQ](https://docs.ollama.com/faq#how-do-i-disable-ollama-cloud-features).

### Can LM Studio work without internet?

Yes, after you download the necessary models and runtimes. LM Studio says local chats and document chats stay on your device. Downloading models and checking for updates need internet access. See [LM Studio offline operation](https://lmstudio.ai/docs/app/offline).

### Can other computers use my local model?

Only expose a local server to your network if you understand the access it provides. Keep the default local-only address for ordinary personal use. Ollama binds to `127.0.0.1` by default; see its [FAQ](https://docs.ollama.com/faq#how-can-i-expose-ollama-on-my-network).

## FAQ

### Which app should a beginner use?

Use LM Studio if you prefer a graphical interface. Use Ollama if you are comfortable with a terminal. Both let you download models without converting files yourself.

### Do I need a graphics card?

Not always. Models can run on a CPU, and Intel Macs, for example, run Ollama on the CPU only. The amount of memory available still limits which models you can run. We don't publish speed estimates because speed depends on the hardware and settings.

### Is a 4-bit model the same as the original?

It is a compressed version. Compression saves space and can reduce quality. See [LM Studio's download guide](https://lmstudio.ai/docs/app/basics/download-model).

### Can I use a local model commercially?

Check the license of the specific model and the app. Some models use Apache 2.0; others have their own terms.

### Does installing these apps train a model on my files?

The steps in this guide download and run existing models. They don't train or fine-tune them.

## Getting more help

Open an issue in this repository with your operating system, app and version, model name, hardware, and the error message. Remove personal information, file paths and private conversation content from logs before posting.

You can also [contact Ranked By Task](https://rankedbytask.com/contact).


---

The Ranked By Task team
