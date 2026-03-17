# 🤖 AI Coding Tools Setup Guide (March 2026)

## Overview

Set up the latest AI-powered coding assistants to supercharge your development workflow. These tools use the most advanced AI models available: GPT-5.4, Claude Sonnet 4.6, Gemini 3.1 Pro, and Llama 4 Maverick.

---

## 🌟 GitHub Copilot (GPT-5.4)

The most popular AI coding assistant, now powered by GPT-5.4 with enhanced reasoning and 1M token context.

### Setup
1. Install the VS Code extension:
   ```powershell
   code --install-extension GitHub.copilot
   code --install-extension GitHub.copilot-chat
   ```
2. Sign in with your GitHub account
3. Requires GitHub Copilot subscription ($10/month or free for students/OSS)

### Best Features (2026)
- **Agent Mode**: Multi-step task execution across files
- **1M Token Context**: Understands entire codebases
- **Multi-File Edits**: Suggests changes across multiple files simultaneously
- **Terminal Integration**: AI-powered terminal commands

### Pro Tips
- Use `Ctrl+I` to open inline chat
- Type `@workspace` in chat to reference your entire project
- Use `/fix`, `/explain`, `/tests` slash commands
- Enable "Agent Mode" for complex refactoring tasks

---

## 🟣 Claude Code (Claude Sonnet 4.6)

Anthropic's agentic coding assistant — best for large codebases and sustained development workflows.

### Setup
```powershell
# Install via npm
npm install -g @anthropic-ai/claude-code

# Or via Bun
bun install -g @anthropic-ai/claude-code

# Login
claude login
```

### Best Features (2026)
- **1M Token Context**: Process massive codebases natively
- **Computer Use**: Can operate your computer at human baseline level
- **Multi-File Refactoring**: Excellent at large-scale code changes
- **Git Integration**: Creates commits, branches, and PRs automatically

### Usage
```powershell
# Start Claude Code in your project
cd your-project
claude

# Ask it to do things
> Refactor the authentication module to use JWT tokens
> Write tests for the payment service
> Review the latest PR and suggest improvements
```

---

## 🔵 Gemini CLI (Gemini 3.1 Pro)

Google's AI coding tool for the terminal — excellent for multimodal tasks and Google ecosystem integration.

### Setup
```powershell
# Install via npm
npm install -g @google/gemini-cli

# Or download from Google
winget install Google.GeminiCLI

# Authenticate
gemini auth login
```

### Best Features (2026)
- **Multimodal**: Understand images, diagrams, screenshots in prompts
- **Google Integration**: Directly interact with Google Workspace
- **Code Execution**: Runs code natively to verify solutions
- **Visual Reasoning**: Analyze UI screenshots and suggest improvements

---

## 🟠 Aider (Git-Integrated AI)

The best Git-native AI coding assistant — works with any LLM and creates proper commits.

### Setup
```powershell
# Install via pip/uv
uv pip install aider-chat

# Or via pipx
pipx install aider-chat
```

### Usage
```powershell
# Use with Claude Sonnet 4.6
aider --model claude-sonnet-4.6

# Use with GPT-5.4
aider --model gpt-5.4

# Use with local Ollama model
aider --model ollama/llama4-maverick
```

### Best Features
- **Git-Aware**: Creates proper atomic commits for each change
- **Multi-File Editing**: Edits multiple files in a single conversation
- **Repo Map**: Understands your entire codebase structure
- **Run Tests**: Automatically runs your test suite after changes

---

## 🧠 Local AI with Ollama (Llama 4 Maverick)

Run powerful AI models locally — no API keys, no costs, full privacy.

### Setup
```powershell
# Install Ollama
winget install Ollama.Ollama

# Pull coding models
ollama pull llama4-maverick      # Best open-weight model (400B quantized)
ollama pull codellama:34b        # Specialized for code
ollama pull qwen3:32b            # Strong multilingual coding
ollama pull deepseek-coder-v3    # Excellent for code completion
```

### Usage
```powershell
# Chat in terminal
ollama run llama4-maverick

# Use as API (OpenAI-compatible)
# localhost:11434/v1/chat/completions

# Use with Aider
aider --model ollama/llama4-maverick

# Use with Continue (VS Code extension)
code --install-extension Continue.continue
```

### Recommended Setup: Open WebUI
```powershell
# ChatGPT-like interface for local models
docker run -d --name open-webui -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  ghcr.io/open-webui/open-webui:main
```

---

## 📊 AI Tools Comparison (March 2026)

| Tool | Model | Best For | Cost | Context |
|------|-------|----------|------|---------|
| **GitHub Copilot** | GPT-5.4 | Inline completion, IDE integration | $10/mo | 1M tokens |
| **Claude Code** | Sonnet 4.6 | Large refactoring, agentic tasks | API pricing | 1M tokens |
| **Gemini CLI** | 3.1 Pro | Multimodal, Google ecosystem | Free tier | 1M tokens |
| **Aider** | Any model | Git workflow, multi-file edits | Model-dependent | Varies |
| **Ollama** | Local models | Privacy, offline, free | Free | Varies |
| **Cursor** | Multi-model | AI-first IDE experience | $20/mo | Project-wide |

---

## 🎯 Recommended Workflow

1. **Primary Editor**: Use **Cursor** or **VS Code + Copilot** for daily coding
2. **Large Refactors**: Use **Claude Code** for multi-file, multi-step changes
3. **Terminal Tasks**: Use **Gemini CLI** for quick questions and code generation
4. **Git Workflow**: Use **Aider** for changes that need proper commits
5. **Privacy/Offline**: Use **Ollama** with local models when needed

---

## Pro Tips

- **Combine tools**: Use Copilot for completion + Claude Code for architecture
- **Model selection matters**: Use the strongest model (Opus 4.6) for hard problems, faster models (GPT-5.3 Instant) for simple tasks
- **Context is king**: Always provide relevant context — paste error messages, file contents, and requirements
- **Local + Cloud**: Use Ollama for quick local tasks, cloud models for complex reasoning
