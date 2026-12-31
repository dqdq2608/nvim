<div align="center">
  <h1>Neovim</h1>
  <p><strong>A modular, terminal-first development environment</strong></p>
  <p>
    <a href="https://neovim.io/"><img alt="Neovim 0.12" src="https://img.shields.io/badge/Neovim-0.12-57A143?style=flat-square&amp;logo=neovim&amp;logoColor=white"></a>
    <a href="https://www.lua.org/"><img alt="Lua" src="https://img.shields.io/badge/Lua-config-2C2D72?style=flat-square&amp;logo=lua&amp;logoColor=white"></a>
    <a href="https://github.com/folke/lazy.nvim"><img alt="lazy.nvim" src="https://img.shields.io/badge/Plugins-lazy.nvim-7AA2F7?style=flat-square"></a>
    <a href="https://github.com/dqdq2608/dotfiles"><img alt="Dotfiles integration" src="https://img.shields.io/badge/Integration-dotfiles-CBA6F7?style=flat-square"></a>
  </p>
  <p>
    <a href="#installation">Installation</a> ·
    <a href="#features">Features</a> ·
    <a href="#documentation">Documentation</a> ·
    <a href="#troubleshooting">Troubleshooting</a>
  </p>

  <img src="docs/images/dashboard.png" width="900" alt="Neovim Alpha dashboard in kitty and tmux">
</div>

An independent Neovim configuration designed for development in the terminal. It can be installed on its own or managed as a Git submodule of my [dotfiles repository](https://github.com/dqdq2608/dotfiles), alongside Zsh, kitty and tmux.

## Installation

### Prerequisites

| Dependency                                                    | Purpose                                       |
| ------------------------------------------------------------- | --------------------------------------------- |
| [Neovim](https://github.com/neovim/neovim/releases) 0.12      | Editor/runtime used in the recent migration   |
| Git and curl                                                  | Plugin installation and updates               |
| [Nerd Font](https://github.com/ryanoasis/nerd-fonts)          | Icons and terminal glyphs                     |
| ripgrep (`rg`)                                                | Fast project search                           |
| C compiler, make and tar                                      | Parser/build tooling                          |
| [Tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) | Required for the new nvim-treesitter workflow |

On Ubuntu/Debian:

```sh
sudo apt update
sudo apt install git curl ca-certificates ripgrep build-essential tar
```

Install Neovim from its official releases for your architecture if your system package is too old. Check the exact requirements of the checked-out editor configuration and the [Tree-sitter main branch](https://github.com/nvim-treesitter/nvim-treesitter/blob/main/README.md); the migration was tested with Tree-sitter CLI 0.27.2.

```sh
nvim --version | head -n 3
tree-sitter --version
cc --version
rg --version
```

For a matching terminal font, see the parent [kitty and Nerd Font installation guide](https://github.com/dqdq2608/dotfiles). Language servers, formatters, linters and their language runtimes depend on the projects and plugins being used.

### Option A — Standalone Neovim

Choose this if you want only the editor configuration. Back up any existing Neovim configuration before cloning:

```sh
mkdir -p "$HOME/.config"
# Move any existing ~/.config/nvim to a backup before cloning.
git clone git@github.com:dqdq2608/nvim.git "$HOME/.config/nvim"
nvim
```

The repository requires appropriate access. Use the HTTPS URL instead if HTTPS access is available and preferred.

### Option B — Managed by dotfiles

Choose this if you also want Zsh, kitty and tmux. The parent repository owns submodule initialization and local symlink deployment.

```sh
git clone https://github.com/dqdq2608/dotfiles.git "$HOME/dotfiles"
cd "$HOME/dotfiles"
git submodule update --init --recursive
```

Follow the parent repository's installation instructions to back up and link the configurations. Once initialized, the editor is located at:

```text
~/.config/nvim -> ~/dotfiles/.config/nvim
```

Do not clone another copy into the symlink destination. The editor repository owns the Lua configuration and its documentation; the parent owns deployment and the pinned submodule commit.

### First launch

Open Neovim and let the plugin manager initialize. If using lazy.nvim, use the following as appropriate:

```vim
:Lazy restore
:checkhealth
:messages
```

Use `:Lazy restore` when a lockfile is present and you want its pinned plugin versions. Use `:Lazy sync` intentionally when installing/updating plugins, then review any lockfile changes.

## Features

### Configuration workflow

| Area                            | Tools / behavior                                                                                           |
| ------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| Plugin management               | [lazy.nvim](https://github.com/folke/lazy.nvim)                                                            |
| Syntax parsing and highlighting | [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)                                      |
| Markdown preview                | [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)                       |
| Command-line and notifications  | [noice.nvim](https://github.com/folke/noice.nvim)                                                          |
| HTML/XML tag editing            | [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)                                               |
| Terminal integration            | [kitty](https://sw.kovidgoyal.net/kitty/) and [tmux](https://github.com/tmux/tmux) via the parent dotfiles |

### Additional features

The supplied configuration description also lists these editor capabilities. Confirm their plugin names against the current checkout with `:Lazy` before publishing this inventory as the definitive feature list.

| Category          | Features from the supplied configuration description                                                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Appearance        | [Everforest](https://github.com/sainnhe/everforest), [lualine](https://github.com/nvim-lualine/lualine.nvim)                                                                    |
| Navigation        | [nvim-tree](https://github.com/nvim-tree/nvim-tree.lua), [Telescope](https://github.com/nvim-telescope/telescope.nvim), [outline.nvim](https://github.com/hedyhli/outline.nvim) |
| Editing           | LSP, [nvim-cmp](https://github.com/hrsh7th/nvim-cmp), formatting and linting                                                                                                    |
| Git               | [gitsigns](https://github.com/lewis6991/gitsigns.nvim), [lazygit.nvim](https://github.com/kdheepak/lazygit.nvim)                                                                |
| Workflow          | [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim), session management                                                                                               |
| AI assistance     | [copilot.vim](https://github.com/github/copilot.vim)                                                                                                                            |
| Base distribution | [LazyVim](https://github.com/LazyVim/LazyVim), if used by this checkout                                                                                                         |

### Screenshots

|                                    Telescope file search                                     |                                      Markdown rendering                                       |
| :------------------------------------------------------------------------------------------: | :-------------------------------------------------------------------------------------------: |
| [![Telescope file picker and preview](docs/images/telescope.png)](docs/images/telescope.png) | [![Rendered Markdown with file explorer](docs/images/markdown.png)](docs/images/markdown.png) |
|                                Find files with live previews                                 |                        Read and edit Markdown alongside the file tree                         |

Click either screenshot to view it at full resolution.

## Documentation

| Topic                           | Reference                                                                            |
| ------------------------------- | ------------------------------------------------------------------------------------ |
| Install and deploy all dotfiles | [Parent repository](https://github.com/dqdq2608/dotfiles)                            |
| Neovim help                     | [Official help](https://neovim.io/doc/)                                              |
| Plugin management               | [lazy.nvim documentation](https://lazy.folke.io/)                                    |
| Tree-sitter                     | [Neovim Tree-sitter documentation](https://neovim.io/doc/user/treesitter.html)       |
| Keyboard shortcuts              | [Key mappings and customization](docs/keymapping.md)                                 |
| Tree-sitter incident report     | [Vietnamese debugging runbook](docs/Neovim_012_Treesitter_Huong_Dan_Xu_Ly_Su_Co.pdf) |

## Troubleshooting

### Neovim 0.12 and Tree-sitter

The legacy `master` branch of nvim-treesitter is incompatible with Neovim 0.12. The rewritten `main` branch requires a different setup API, so changing the branch alone is insufficient. See [upstream issue #8618](https://github.com/nvim-treesitter/nvim-treesitter/issues/8618).

Verify the new API from a shell when the config uses `main`:

```sh
nvim --headless \
  -c 'lua print(type(require("nvim-treesitter").install))' \
  -c 'qa!'
```

Expected: `function`.

If a query reports `Invalid field name` or `Impossible pattern`, identify the affected language and validate its queries. For example, the Vim parser mismatch was reproduced independently of Noice using:

```sh
nvim --headless \
  -c 'lua assert(vim.treesitter.query.get("vim", "highlights"))' \
  -c 'lua assert(vim.treesitter.query.get("vim", "injections"))' \
  -c 'qa!'
```

Only if the Vim queries fail and the new main API is active, close other Neovim instances and reinstall the affected parser:

```sh
nvim --headless \
  -c 'lua require("nvim-treesitter").install({"vim"}, {force=true}):wait(300000)' \
  -c 'qa!'
```

Repeat the query tests before reopening the editor. Avoid removing all parsers or reinstalling the editor as the first debugging step.

### General checks

- Run `:checkhealth` and inspect `:messages`.
- Verify all required binaries are on PATH.
- Check `:Lazy` for missing or failing plugins.
- Open Markdown with a fenced code block and test rendering.
- Check command-line rendering and LSP features for the languages you use.

## Maintenance

For standalone installations, manage configuration updates in this repository. Review Git changes and the plugin lockfile before upgrading.

For dotfiles installations, commit changes to Neovim in this submodule repository first, then update and commit the submodule reference in the parent. Do not commit the local `~/.config/nvim` symlink.

## Resources

- [Neovim](https://neovim.io/)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [Tree-sitter](https://tree-sitter.github.io/tree-sitter/)
- [josean-dev/dev-environment-files](https://github.com/josean-dev/dev-environment-files)
- [Boost your Coding Fu with VSCode and Vim](https://www.barbarianmeetscoding.com/boost-your-coding-fu-with-vscode-and-vim/)

<!--
Optional: add License, CI status, last-commit and contributors badges for
dqdq2608/nvim once the license file and workflow names are verified.
Do not reuse badges belonging to another repository.
-->
