# 🧠 Local AI Setup

## Ollama — Run LLMs Locally

```powershell
winget install Ollama.Ollama
```

### Popular Models for Coding (March 2026)
```powershell
ollama pull llama4-maverick        # 400B, best open-weight
ollama pull codellama:34b          # Specialized for code
ollama pull qwen3:32b              # Strong multilingual
ollama pull deepseek-coder-v3      # Great code completion
ollama pull phi-4:14b              # Small but powerful (Microsoft)
```

### Usage
```powershell
ollama run llama4-maverick          # Chat mode
ollama serve                        # API at localhost:11434
```

## LM Studio — GUI for Local Models
Download from [lmstudio.ai](https://lmstudio.ai) — provides a beautiful ChatGPT-like interface for running local models.

## Open WebUI — Self-Hosted ChatGPT
```powershell
docker run -d --name open-webui -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  ghcr.io/open-webui/open-webui:main
```

Open `http://localhost:3000` for a full-featured AI chat interface connected to Ollama.
