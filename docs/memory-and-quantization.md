# Memory and quantization

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

There is no single memory requirement for every model with the same number of parameters. The model architecture, file format, context length and runtime all affect memory use. This page separates official published figures from simple estimates.

## Three terms

- **Parameters:** the model size, usually written in billions. An 8B model has roughly 8 billion parameters.
- **Quantization:** storing model weights with fewer bits. A 4-bit file is smaller than a 16-bit version of the same model, but compression can reduce quality. See [LM Studio's explanation](https://lmstudio.ai/docs/app/basics/download-model).
- **Context:** the amount of conversation and input the model can consider at once. A longer context requires more memory. See [Ollama context length](https://docs.ollama.com/context-length).

## Official example: Gemma 4

Google publishes these approximate amounts of memory needed to **load** Gemma 4 weights. Google says the figures include 20% overhead, but exclude the context window and supporting software.

| Model | BF16 (16-bit) | SFP8 (8-bit) | Q4_0 (4-bit) |
| --- | ---: | ---: | ---: |
| Gemma 4 E2B | 11.4 GB | 5.7 GB | 2.9 GB |
| Gemma 4 E4B | 17.9 GB | 8.9 GB | 4.5 GB |
| Gemma 4 12B | 26.7 GB | 13.4 GB | 6.7 GB |
| Gemma 4 26B A4B | 57.7 GB | 28.8 GB | 14.4 GB |
| Gemma 4 31B | 69.9 GB | 34.9 GB | 17.5 GB |

Source: [Google Gemma documentation](https://ai.google.dev/gemma/docs/core), last checked December 29, 2026.

## Official download sizes: the same model at different precisions

| Ollama tag | Listed download size |
| --- | ---: |
| [qwen3:8b-q4_K_M](https://ollama.com/library/qwen3:8b-q4_K_M) | 5.2 GB |
| [qwen3:8b-q8_0](https://ollama.com/library/qwen3:8b-q8_0) | 8.9 GB |
| [qwen3:8b-fp16](https://ollama.com/library/qwen3:8b-fp16) | 16 GB |

Source: [Ollama Qwen3 tags](https://ollama.com/library/qwen3/tags), last checked December 29, 2026. **Download size is not total runtime memory.**

## Rough calculation for other model sizes

The following values are calculated estimates, not vendor requirements:

**Weight size in decimal GB ≈ number of parameters in billions × bits per parameter ÷ 8.**

| Model size | 4-bit weights | 8-bit weights | 16-bit weights |
| --- | ---: | ---: | ---: |
| 3B | 1.5 GB | 3 GB | 6 GB |
| 8B | 4 GB | 8 GB | 16 GB |
| 14B | 7 GB | 14 GB | 28 GB |
| 32B | 16 GB | 32 GB | 64 GB |
| 70B | 35 GB | 70 GB | 140 GB |

For example, 8 billion parameters × 4 bits ÷ 8 = 4 GB. Real files differ from this calculation because some weights may use different precision and because quantized files store extra information. Add room for the context, the runtime and your operating system.

## Published requirements for specific models

OpenAI states that **gpt-oss-20b** can run within **16 GB of memory**, and **gpt-oss-120b** fits on a single **80 GB GPU**. See the [gpt-oss-20b model card](https://huggingface.co/openai/gpt-oss-20b), last checked December 29, 2026.

## How to use this when choosing

1. [Check your RAM and VRAM](check-your-hardware.md).
2. Look up the exact file or tag you plan to download.
3. Leave room for your operating system, other apps and the context window.
4. If you are unsure, start with a 4-bit version and a short context.
5. With Ollama, run `ollama ps` while the model is loaded to see how it is split between CPU and GPU.

### Dedicated GPU or system RAM?

If a model fits in dedicated VRAM, the runtime can keep it on the GPU. If it doesn't fit, a runtime may put part of the model in system RAM. On Apple silicon, the CPU and GPU share unified memory.

### Mixture-of-experts models

A mixture-of-experts model uses only some of its parameters for each token. You still need to account for all of its weights. Google explains this for Gemma 4 26B A4B in its [memory documentation](https://ai.google.dev/gemma/docs/core). Don't size your memory using only the "active" parameter count.

### Training needs more memory

These figures concern running a model. Fine-tuning requires substantially more memory, according to [Google](https://ai.google.dev/gemma/docs/core).


---

The Ranked By Task team
