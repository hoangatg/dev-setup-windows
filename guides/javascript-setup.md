# 🟢 JavaScript / TypeScript Setup

## Node.js via fnm (Fast Node Manager)

```powershell
winget install Schniz.fnm
fnm install --lts
fnm default lts-latest
```

> 💡 Use `fnm` instead of `nvm` — it's 40x faster and written in Rust.

## Bun — Ultra-Fast Runtime

```powershell
winget install Oven-sh.Bun
```

Bun 1.2 is a drop-in Node.js replacement that's 4x faster for installs and 3x for execution.

## pnpm — Efficient Package Manager

```powershell
npm install -g pnpm@latest
```

## Deno 2

```powershell
winget install DenoLand.Deno
```

## Global Tools

```powershell
npm install -g typescript tsx turbo @biomejs/biome
```

---

## Quick Comparison (2026)

| Tool | Speed | Best For |
|------|-------|----------|
| **Node.js 22** | Baseline | Production, huge ecosystem |
| **Bun 1.2** | 4x faster | Scripts, dev servers, bundling |
| **Deno 2** | 2x faster | TypeScript-first, security |
