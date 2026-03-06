<p align="center">
  <img src="resources/win32/cashewnut_150x150.png" alt="Cashewnut Logo" width="150">
</p>

<h1 align="center">Cashewnut</h1>

<p align="center">
  <strong>A powerful, modern code editor built for developers who demand speed, flexibility, and a seamless coding experience.</strong>
</p>

<p align="center">
  <a href="#features">Features</a> •
  <a href="#download">Download</a> •
  <a href="#build-from-source">Build from Source</a> •
  <a href="#contributing">Contributing</a> •
  <a href="#license">License</a>
</p>

---

## About

**Cashewnut** is a desktop code editor designed for professional developers and teams. It combines a lightning-fast editing experience with rich language support, integrated debugging, built-in Git, an integrated terminal, and an extensive extension ecosystem — all wrapped in a clean, customizable interface.

## Features

- **IntelliSense** — Smart code completions powered by rich language understanding, with suggestions for variables, methods, and modules as you type
- **Integrated Debugging** — Debug your code directly in the editor with breakpoints, call stacks, and an interactive console
- **Built-in Git** — Review diffs, stage files, and commit directly from the sidebar. Full Git and SCM provider support out of the box
- **Integrated Terminal** — Run shell commands, scripts, and build tasks without leaving the editor
- **Extension Marketplace** — Thousands of extensions for languages, themes, debuggers, linters, and tools to customize your workflow
- **AI-Powered Coding** — Copilot integration for intelligent code suggestions, chat-assisted development, and inline completions
- **Multi-Language Support** — First-class support for TypeScript, JavaScript, Python, C++, Java, Go, Rust, C#, and many more
- **Customizable Themes** — Choose from built-in themes or install community themes to personalize your editor
- **Snippet Engine** — Create and use code snippets to speed up repetitive coding patterns
- **Split Editor & Multi-Root Workspaces** — Work with multiple files and projects side by side
- **Remote Development** — Develop over SSH, in containers, or in cloud-hosted environments seamlessly
- **Notebook Support** — Built-in Jupyter Notebook rendering and interactive computing

## Download

### Windows Installer

Download the latest **CashewnutSetup.exe** from the [Releases](https://github.com/dilanmelvin/cashewnut_codespace/releases) page and run it. The installer will:

- Install Cashewnut to your user programs folder (no admin required)
- Create Start Menu and optional Desktop shortcuts
- Register the `cashewnut://` URL protocol
- Optionally add Cashewnut to your system PATH

### Portable

You can also run Cashewnut directly from the standalone folder without installing — just launch `Cashewnut.exe`.

## Build from Source

### Prerequisites

| Requirement | Version |
|---|---|
| **Node.js** | v20.x or later |
| **npm** | v10.x or later |
| **Python** | 3.x |
| **C++ Build Tools** | Visual Studio Build Tools 2022 |
| **Windows SDK** | 10.0.26100.0 or later |
| **Git** | Latest |

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/dilanmelvin/cashewnut_codespace.git
cd cashewnut_codespace

# 2. Install dependencies
npm install

# 3. Transpile TypeScript sources
npm run transpile-client

# 4. Launch
.\scripts\code.bat
```

> **Note:** The first build may take several minutes while native modules are compiled.

## Project Structure

```
cashewnut_codespace/
├── src/                    # Core TypeScript source code
│   ├── vs/base/            # Foundation utilities
│   ├── vs/platform/        # Platform services & DI
│   ├── vs/editor/          # Text editor engine
│   └── vs/workbench/       # Application shell & UI
├── extensions/             # Built-in extensions (languages, themes, Git, etc.)
├── resources/              # Icons, logos, and static assets
├── build/                  # Build scripts and CI/CD tooling
├── scripts/                # Development and launch scripts
├── test/                   # Integration and smoke tests
└── product.json            # Product configuration
```

## Built-in Extensions

Cashewnut ships with a rich set of built-in extensions in the [extensions](extensions) folder, including grammars and snippets for dozens of languages. Extensions with the `language-features` suffix provide advanced capabilities like IntelliSense, Go to Definition, and inline diagnostics.

## Contributing

Contributions are welcome! Here's how you can help:

1. **Report bugs** — Open an issue describing the problem and steps to reproduce
2. **Suggest features** — Share ideas for improvements
3. **Submit pull requests** — Fix bugs or implement new features
4. **Improve documentation** — Help make the docs clearer and more comprehensive

## License

Licensed under the [MIT License](LICENSE.txt).
