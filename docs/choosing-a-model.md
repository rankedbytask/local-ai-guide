# Choosing a model

[← Local AI Guide home](../README.md)

**Last checked:** December 29, 2026.

Start with the task, then choose a model that fits your computer. This table collects documented examples; it is not a ranking or a benchmark. Newer releases may exist in each family, so check the linked pages for current versions.

| Task | Model to consider | Why consider it | Official source |
| --- | --- | --- | --- |
| Everyday chat, rewriting and summaries | **Qwen3 8B** | Supports switching between thinking and non-thinking modes, and supports many languages. | [Qwen3-8B](https://huggingface.co/Qwen/Qwen3-8B) |
| A small model for a computer with limited memory | **Llama 3.2 1B or 3B** | Meta describes these as small text models for multilingual dialogue, retrieval and summarization. | [Llama 3.2 on Ollama](https://ollama.com/library/llama3.2) |
| Coding | **Qwen2.5-Coder 7B Instruct** | A code-focused model intended for generating and fixing code. | [Qwen2.5-Coder-7B-Instruct](https://huggingface.co/Qwen/Qwen2.5-Coder-7B-Instruct) |
| Asking questions about images | **Gemma 3 4B** or **Qwen3-VL 4B** | Both accept image and text input. | [Gemma 3 tags](https://ollama.com/library/gemma3/tags), [Qwen3-VL tags](https://ollama.com/library/qwen3-vl/tags) |
| General instruction following | **Mistral 7B Instruct** | An instruction-tuned general text model released under Apache 2.0. | [Mistral-7B-Instruct-v0.3](https://huggingface.co/mistralai/Mistral-7B-Instruct-v0.3) |
| General tasks with images, on a larger machine | **Mistral Small 3.2 24B** | A larger Mistral model that accepts text and images. | [Mistral Small 3.2 tags](https://ollama.com/library/mistral-small3.2/tags) |
| Math and step-by-step reasoning | **DeepSeek-R1 8B or 14B** | Smaller models distilled from DeepSeek-R1, a model focused on reasoning. | [DeepSeek-R1](https://huggingface.co/deepseek-ai/DeepSeek-R1) |
| English reasoning and logic | **Phi-4** | Microsoft lists reasoning, logic and constrained environments among its intended uses. It is primarily English. | [Phi-4](https://huggingface.co/microsoft/phi-4) |
| Reasoning and tool use | **gpt-oss-20b** | OpenAI open-weight model with configurable reasoning effort and tool use. | [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b) |

## Download sizes and starting commands

| Ollama model | Listed download | Input |
| --- | ---: | --- |
| [llama3.2:1b](https://ollama.com/library/llama3.2:1b) | 1.3 GB | Text |
| [llama3.2:3b](https://ollama.com/library/llama3.2:3b) | 2.0 GB | Text |
| [phi4-mini:3.8b](https://ollama.com/library/phi4-mini:3.8b) | 2.5 GB | Text |
| [qwen3:8b](https://ollama.com/library/qwen3:8b) | 5.2 GB | Text |
| [qwen2.5-coder:7b](https://ollama.com/library/qwen2.5-coder:7b) | 4.7 GB | Text |
| [llama3.3:70b](https://ollama.com/library/llama3.3:70b) | 43 GB | Text |
| [gemma3:4b](https://ollama.com/library/gemma3:4b) | 3.4 GB | Text, images |
| [gemma4:e4b](https://ollama.com/library/gemma4:e4b) | 6.6–9.5 GB | Text, images |
| [mistral:7b](https://ollama.com/library/mistral:7b) | 4.4 GB | Text |
| [mistral-small3.2:24b](https://ollama.com/library/mistral-small3.2:24b) | 15 GB | Text, images |
| [deepseek-r1:8b](https://ollama.com/library/deepseek-r1:8b) | 5.2 GB | Text |
| [deepseek-r1:14b](https://ollama.com/library/deepseek-r1:14b) | 9.0 GB | Text |
| [phi4:14b](https://ollama.com/library/phi4:14b) | 9.1 GB | Text |
| [gpt-oss:20b](https://ollama.com/library/gpt-oss:20b) | 14 GB | Text |
| [gpt-oss:120b](https://ollama.com/library/gpt-oss:120b) | 65 GB | Text |
| [qwen3-vl:4b](https://ollama.com/library/qwen3-vl:4b) | 3.3 GB | Text, images |

Source: each linked Ollama model page, checked December 29, 2026. Where Ollama lists a range, the available download varies. Download sizes are not a guarantee that a model will fit in memory.

To run one, put `ollama run` before the tag:

```bash
ollama run qwen2.5-coder:7b
```

## Check these before downloading

1. **Memory:** read [Memory and quantization](memory-and-quantization.md).
2. **Input type:** a text-only model cannot analyze an attached image.
3. **Language:** check the model card if you need a language other than English.
4. **License:** read the license for the exact model, especially for commercial use. Open-weight models are not all distributed under the same terms.
5. **Model type:** choose an instruct or chat model for conversation. Base models are generally intended for further training.

For more general help choosing between hosted AI tools, see [AI Tools by Task](https://github.com/rankedbytask/ai-tools-by-task).


---

The Ranked By Task team
