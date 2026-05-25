# dotfiles

Personal zsh + neovim setup for macOS (Apple Silicon).

## Quick start on a new machine

```bash
git clone git@github.com:sofyanwaldy/terminal-setup.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

After install:
1. Edit `~/.gitconfig` — fill in your `name` and `email`
2. Edit `~/.config/zsh/secrets.env` — fill in your tokens (see below)
3. Open `nvim` — lazy.nvim auto-installs plugins; run `:MasonInstall ...` for LSP/formatters

---

## What's included

| Path | Description |
|---|---|
| `zsh/.zshrc` | Main shell config |
| `zsh/functions.zsh` | Custom functions (killport, gwip, dclean, ...) |
| `zsh/secrets.env.example` | Token template |
| `nvim/` | Neovim config (lazy.nvim, LSP, Treesitter, ...) |
| `git/.gitconfig` | Git config with delta, aliases |
| `git/.gitignore_global` | Global gitignore |
| `starship/starship.toml` | Prompt icons/symbols |

---

## Required tools

### Install via `install.sh` (Homebrew)

| Tool | Purpose |
|---|---|
| `neovim` | Editor (0.10+ required for `vim.lsp.config`) |
| `git-delta` | Diff pager used by git |
| `lazygit` | TUI git client (`lg`) |
| `gh` | GitHub CLI (`ghpr`, `ghprs`) |
| `fzf` | Fuzzy finder |
| `fd` | Fast `find` replacement (used by fzf) |
| `bat` | Syntax-highlighted `cat` |
| `eza` | Modern `ls` with icons |
| `zoxide` | Smart `cd` (`z`) |
| `direnv` | Per-project `.envrc` |
| `atuin` | Searchable shell history (`Ctrl-R`) |
| `starship` | Cross-shell prompt |
| `ripgrep` | Fast grep (used by Telescope live_grep) |
| `zsh-autosuggestions` | Fish-style suggestions |
| `zsh-syntax-highlighting` | Command syntax colors |
| `openjdk@17` | Java (Android / Gradle) |
| `ruby` | Ruby runtime |
| `go` | Go toolchain (+ `gofmt`) |
| `node` | Node.js (fallback; nvm manages versions) |
| `podman` + `podman-compose` | Docker-compatible container runtime |

### Install separately

| Tool | Install |
|---|---|
| **nvm** | `curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh \| bash` |
| **uv** (Python) | `curl -LsSf https://astral.sh/uv/install.sh \| sh` |

### Neovim LSP + formatters (`:MasonInstall`)

```
lua-language-server
typescript-language-server
pyright
gopls
vue-language-server
eslint-lsp
prettierd
ruff
stylua
shfmt
```

### Optional (not in install.sh)

| Tool | Purpose |
|---|---|
| Flutter SDK | Mobile dev — add to PATH manually |
| Android SDK | Mobile dev — `ANDROID_SDK_ROOT` in `.zshrc` |
| Windsurf / Codeium | AI completion in nvim — needs account |

---

## Secrets

Copy the template and fill in your values:

```bash
cp ~/dotfiles/zsh/secrets.env.example ~/.config/zsh/secrets.env
chmod 600 ~/.config/zsh/secrets.env
```

Variables:

| Key | Where to get it |
|---|---|
| `HF_TOKEN` | huggingface.co → Settings → Access Tokens |
| `FIGMA_TOKEN` | figma.com → Account → Personal Access Tokens |

---

## Symlink map

| Dotfile repo | Symlinked to |
|---|---|
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/functions.zsh` | `~/.config/zsh/functions.zsh` |
| `nvim/` | `~/.config/nvim/` |
| `git/.gitconfig` | `~/.gitconfig` |
| `git/.gitignore_global` | `~/.gitignore_global` |
| `starship/starship.toml` | `~/.config/starship.toml` |
