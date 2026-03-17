# Contributing to Dev Setup Windows

Thanks for wanting to contribute! 🎉

## How to Contribute

1. **Fork** this repository
2. Create a feature branch: `git checkout -b add-tool-name`
3. Make your changes
4. Submit a **Pull Request**

## What to Contribute

- 🆕 New tool recommendations with setup instructions
- 📝 Improvements to existing guides
- 🐛 Bug fixes in scripts
- 🔧 New config files or templates
- 📸 Screenshots showing your setup

## Guide Template

When adding a new tool, follow this format:

```markdown
# [Category Emoji] Tool Name

## Install
\`\`\`powershell
winget install Publisher.ToolName
\`\`\`

## Configuration
[Step-by-step configuration instructions]

## Pro Tips
- [Useful tips for getting the most out of the tool]
```

## Script Guidelines

- Use `winget` for installations when possible
- Check if tools are already installed before installing
- Include error handling
- Follow the existing code style

## Quality Checklist

- [ ] Instructions are clear and tested on Windows 11
- [ ] Commands are copy-paste ready
- [ ] Tool version is specified (2026 latest)
- [ ] Pro tips are included
