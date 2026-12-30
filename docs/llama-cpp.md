# llama.cpp setup

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

llama.cpp runs language models from the command line. It supports models in the **GGUF** file format and can start a server with a browser-based chat interface.

## Install

### Windows

Open PowerShell and run:

```powershell
winget install llama.cpp
```

Close and reopen PowerShell after installation.

### macOS

With [Homebrew](https://brew.sh) installed:

```bash
brew install llama.cpp
```

### Linux

With Homebrew:

```bash
brew install llama.cpp
```

On all three systems, another option is Conda:

```bash
conda install -c conda-forge llama.cpp
```

You can also download prebuilt binaries from the [llama.cpp releases page](https://github.com/ggml-org/llama.cpp/releases). Choose a build matching your operating system, processor and graphics hardware.

## Download and run a model

The current llama.cpp README shows this command:

```bash
llama cli -hf ggml-org/Qwen3.5-0.8B-GGUF
```

It downloads a small model from Hugging Face and starts a chat. This is a useful first download for checking that the installation works; choose a model suited to your task afterward.

## Start the browser interface

```bash
llama serve -hf ggml-org/Qwen3.5-0.8B-GGUF --host 127.0.0.1 --port 8080
```

Open **http://127.0.0.1:8080** in your browser. Keep this terminal open while using the server, and press **Ctrl+C** to stop it. Binding to `127.0.0.1` keeps the server accessible from your own computer. We set the port explicitly because default ports differ between llama.cpp versions.

## Use a model file you already downloaded

Replace the example path with the location of your GGUF file:

```bash
llama-cli -m ./model.gguf -c 4096
llama-server -m ./model.gguf -c 4096 --host 127.0.0.1 --port 8080
```

Here, `-c 4096` sets the context size to 4,096 tokens. If a model uses more memory than you have available, reduce this value or try a smaller model.

If your installed build doesn't include the unified `llama` command, use `llama-cli` and `llama-server`, or check the [installation documentation](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md). Run either program with `--help` to see the options supported by your version.

## Check which devices it can see

```bash
llama-cli --list-devices
```

## Sources

- [llama.cpp README](https://github.com/ggml-org/llama.cpp#quick-start)
- [Installing prebuilt llama.cpp](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)
- [llama-cli options](https://github.com/ggml-org/llama.cpp/blob/master/tools/cli/README.md)
- [llama-server documentation](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)
- [Building llama.cpp from source](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)


---

The Ranked By Task team
