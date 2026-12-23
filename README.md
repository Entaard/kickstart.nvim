# Neovim config

Personal Neovim setup for macOS and Linux, plus the tmux, lazygit and VS Code Neovim configs that go with it. It started from [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).

Requires **Neovim 0.13+**, a true-color terminal and a [Nerd Font](https://www.nerdfonts.com/).

## Install

1. Install the dependencies.

   **macOS**

   ```sh
   brew install neovim git make unzip ripgrep fd node go python3 dotnet-sdk tree-sitter-cli lazygit tmux
   ```

   **Arch Linux**

   ```sh
   sudo pacman -S --needed neovim git make unzip gcc ripgrep fd nodejs npm go python python-pip dotnet-sdk tree-sitter-cli lazygit tmux wl-clipboard xclip
   ```

   **Other Linux distributions:** install the same tools with your package manager. If its Neovim, `tree-sitter-cli` or lazygit is too old, use the release binaries from [Neovim](https://github.com/neovim/neovim/releases/latest), [tree-sitter](https://github.com/tree-sitter/tree-sitter/releases/latest) (0.26.1+) and [lazygit](https://github.com/jesseduffield/lazygit/releases/latest).

2. Clone this repo and start Neovim. Plugins, parsers, language servers and formatters install themselves on the first launch.

   ```sh
   git clone git@github.com:Entaard/kickstart.nvim.git ~/.config/nvim
   nvim
   ```

3. Optionally, use the tmux config. It needs [tpm](https://github.com/tmux-plugins/tpm); press `prefix` + `I` inside tmux to install its plugins.

   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ln -s ~/.config/nvim/tmux/.tmux.conf ~/.tmux.conf
   ```

| Dependency | Used for |
| :-- | :-- |
| C compiler, `make`, `tree-sitter-cli` | building treesitter parsers and native plugin parts |
| `ripgrep`, `fd` | Telescope search |
| Node.js | Prettier and the HTML, CSS and Docker language servers |
| Go | `gopls`, `gofmt` |
| Python 3 with `venv` | `codespell`, `gdtoolkit` |
| .NET 10 SDK | Roslyn (C# language server), CSharpier |
| `xclip`, `xsel` or `wl-clipboard` | clipboard on a Linux desktop; headless Linux copies through OSC 52 |

## Layout

| Path | Contents |
| :-- | :-- |
| `lua/xubi/core/` | options, keymaps, autocommands and commands |
| `lua/xubi/lsp.lua` | diagnostics and LSP keymaps |
| `lua/xubi/plugins/` | one file per plugin, managed by [lazy.nvim](https://github.com/folke/lazy.nvim) |
| `lazy-lock.json`, `mason-lock.json` | pinned plugin and tool versions |
| `tmux/` | tmux config and its helper scripts |
| `lazygit/`, `scripts/` | lazygit config and its hand-off to Neovim |
| `code-nvim/` | config for the VS Code Neovim extension |

## Updating

- `:Lazy sync` updates plugins, `:Mason` then `U` updates tools, and `:TSUpdate` updates parsers.
- `:Lazy restore` and `:MasonLockRestore` go back to the locked versions.

## Pane navigation

`Ctrl-h/j/k/l` moves between Neovim windows and tmux panes, and `Ctrl-\` returns to the previous one. Zoomed tmux panes stay zoomed.

Neovim needs the tmux socket to do this. If the socket is deleted while tmux is running, `tmux/restore-socket.sh` recreates it within a few seconds.

## Lazygit

`<leader>lg` opens [lazygit](https://github.com/jesseduffield/lazygit) in a floating terminal that keeps running while hidden.

| Key | Action |
| :-- | :-- |
| `<leader>lg` | open lazygit, or show it again where you left it |
| `<C-q>` | hide lazygit |
| `e` | open the file or hunk in this Neovim and hide lazygit |
| `q` | quit lazygit |

To use the same lazygit config outside Neovim, symlink it into lazygit's config directory (run `lazygit --print-config-dir` to find it).
