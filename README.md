# Dotfiles

![dotfiles](dotfiles.png)

## Installation

```bash
git clone --recurse-submodules git@github.com:claydugo/dotfiles.git ~/dotfiles
cd ~/dotfiles
./scripts/bootstrap.sh
```

<details>
<summary>What <code>bootstrap.sh</code> does</summary>

```mermaid
flowchart LR
    A[bootstrap.sh] --> B[Symlink configs<br>into $HOME / XDG dirs]
    B --> C[Install terminal<br>Kitty / WezTerm]
    C --> D[Install Pixi]
    D --> E[pixi global install<br>CLI tools]
    E --> F[Claude Code + Codex]
    F --> G[Neovim: restore plugins,<br>Treesitter parsers, Mason LSPs]
```

Supports Linux, macOS, and Windows (MSYS2/Git Bash); OS-specific steps are skipped where they don't apply.

</details>

<details>
<summary>Structure (112 tracked files)</summary>

```
.
├── .aliases
├── .bashrc
├── .claude
│   ├── CLAUDE.md
│   ├── local-marketplace
│   │   ├── .claude-plugin
│   │   │   └── marketplace.json
│   │   └── plugins
│   │       ├── bash-lsp
│   │       │   └── .claude-plugin
│   │       │       └── plugin.json
│   │       ├── clangd-lsp
│   │       │   └── .claude-plugin
│   │       │       └── plugin.json
│   │       ├── emmylua-lsp
│   │       │   └── .claude-plugin
│   │       │       └── plugin.json
│   │       ├── tsgo-lsp
│   │       │   └── .claude-plugin
│   │       │       └── plugin.json
│   │       ├── ty-lsp
│   │       │   └── .claude-plugin
│   │       │       └── plugin.json
│   │       └── wgsl-analyzer-lsp
│   │           └── .claude-plugin
│   │               └── plugin.json
│   ├── settings.json
│   ├── statusline.sh
│   └── tmux-window-name.sh
├── .config
│   ├── .ripgreprc
│   ├── agent-hooks
│   │   └── codex.json
│   ├── agent-skills
│   │   ├── commitmsg
│   │   │   └── SKILL.md
│   │   ├── deepen
│   │   │   └── SKILL.md
│   │   ├── interview
│   │   │   └── SKILL.md
│   │   ├── jj
│   │   │   └── SKILL.md
│   │   ├── luaist
│   │   │   └── SKILL.md
│   │   ├── pythonista
│   │   │   └── SKILL.md
│   │   ├── rebase
│   │   │   └── SKILL.md
│   │   ├── remove-slop
│   │   │   └── SKILL.md
│   │   ├── rustacean
│   │   │   └── SKILL.md
│   │   ├── upstream-issue
│   │   │   └── SKILL.md
│   │   └── upstream-triage
│   │       └── SKILL.md
│   ├── codex
│   │   ├── config.toml
│   │   ├── merge_config.py
│   │   └── tests
│   │       └── test_merge_config.py
│   ├── jj
│   │   └── config.toml
│   ├── kitty
│   │   └── kitty.conf
│   ├── nvim
│   │   ├── .luarc.json
│   │   ├── after
│   │   │   └── queries
│   │   │       └── jinja
│   │   │           └── injections.scm
│   │   ├── bin
│   │   │   └── zig-cc.cmd
│   │   ├── ftplugin
│   │   │   └── lua.lua
│   │   ├── init.lua
│   │   ├── lua
│   │   │   ├── config
│   │   │   │   └── pack.lua
│   │   │   ├── headless_install.lua
│   │   │   ├── langserver_icons.lua
│   │   │   ├── maps.lua
│   │   │   ├── options.lua
│   │   │   ├── packages.lua
│   │   │   └── plugins
│   │   │       ├── blink-cmp.lua
│   │   │       ├── browsher.lua
│   │   │       ├── dropbar.lua
│   │   │       ├── gitsigns.lua
│   │   │       ├── lazydev.lua
│   │   │       ├── lsp.lua
│   │   │       ├── markdown.lua
│   │   │       ├── mini.lua
│   │   │       ├── overshoulder.lua
│   │   │       ├── pick.lua
│   │   │       ├── showtime.lua
│   │   │       ├── tip_of_my_buffer.lua
│   │   │       ├── tokyonight.lua
│   │   │       └── treesitter.lua
│   │   └── spell
│   │       └── en.utf-8.add
│   ├── ribbon
│   │   └── config.toml
│   ├── starship.toml
│   ├── vale
│   │   ├── .vale.ini
│   │   └── styles
│   │       ├── Clay
│   │       │   ├── Ambiguity.yml
│   │       │   └── Framing.yml
│   │       ├── STE
│   │       │   ├── Ambiguity.yml
│   │       │   ├── Articles.yml
│   │       │   ├── Contractions.yml
│   │       │   ├── Dictionary.yml
│   │       │   ├── Gerunds.yml
│   │       │   ├── Modals.yml
│   │       │   ├── NounClusters.yml
│   │       │   ├── OneInstruction.yml
│   │       │   ├── ParagraphLength.yml
│   │       │   ├── PassiveVoice.yml
│   │       │   ├── ProcedureLength.yml
│   │       │   └── SentenceLength.yml
│   │       └── config
│   │           └── vocabularies
│   │               └── Clay
│   │                   ├── accept.txt
│   │                   └── reject.txt
│   ├── wezterm
│   │   └── wezterm.lua
│   └── wristslap
│       ├── README.md
│       └── config.toml
├── .gitattributes
├── .gitconfig
├── .gitignore
├── .gitlab_ci_skip
├── .gitmodules
├── .ipython
│   ├── __init__.py
│   └── profile_default
│       └── startup
│           └── 00-conf.py
├── .local
│   └── bin
│       └── build_nvim.sh
├── .pre-commit-config.yaml
├── .stylua.toml
├── .tmux.conf
├── .yamlfmt
├── README.md
├── scripts
│   ├── bootstrap.sh
│   ├── generate_readme.sh
│   ├── install_google_sans_code.sh
│   └── prune-worktrees
├── selene.toml
└── vim.yml
```

</details>

## Dependencies

Installed by `scripts/bootstrap.sh` via [`pixi global`](https://pixi.sh/latest/global_tools/introduction/):

| Tool | Linux | macOS | Windows |
| ---- | :---: | :---: | :-----: |
| [`nvim`](https://prefix.dev/channels/conda-forge/packages/nvim) | ✅ | ✅ | ✅ |
| [`starship`](https://prefix.dev/channels/conda-forge/packages/starship) | ✅ | ✅ | ✅ |
| [`eza`](https://prefix.dev/channels/conda-forge/packages/eza) | ✅ | ✅ | ✅ |
| [`bat`](https://prefix.dev/channels/conda-forge/packages/bat) | ✅ | ✅ | ✅ |
| [`fzf`](https://prefix.dev/channels/conda-forge/packages/fzf) | ✅ | ✅ | ✅ |
| [`ripgrep`](https://prefix.dev/channels/conda-forge/packages/ripgrep) | ✅ | ✅ | ✅ |
| [`fd-find`](https://prefix.dev/channels/conda-forge/packages/fd-find) | ✅ | ✅ | ✅ |
| [`cmake`](https://prefix.dev/channels/conda-forge/packages/cmake) | ✅ | ✅ | ✅ |
| [`make`](https://prefix.dev/channels/conda-forge/packages/make) | ✅ | ✅ | ✅ |
| [`openssl`](https://prefix.dev/channels/conda-forge/packages/openssl) | ✅ | ✅ | ✅ |
| [`rattler-build`](https://prefix.dev/channels/conda-forge/packages/rattler-build) | ✅ | ✅ | ✅ |
| [`stylua`](https://prefix.dev/channels/conda-forge/packages/stylua) | ✅ | ✅ | ✅ |
| [`selene`](https://prefix.dev/channels/conda-forge/packages/selene) | ✅ | ✅ | ✅ |
| [`jujutsu`](https://prefix.dev/channels/conda-forge/packages/jujutsu) | ✅ | ✅ | ✅ |
| [`hyperfine`](https://prefix.dev/channels/conda-forge/packages/hyperfine) | ✅ | ✅ | ✅ |
| [`tree-sitter-cli`](https://prefix.dev/channels/conda-forge/packages/tree-sitter-cli) | ✅ | ✅ | ✅ |
| [`ty`](https://prefix.dev/channels/conda-forge/packages/ty) | ✅ | ✅ | ✅ |
| [`vale`](https://prefix.dev/channels/conda-forge/packages/vale) | ✅ | ✅ | ✅ |
| [`nodejs`](https://prefix.dev/channels/conda-forge/packages/nodejs) | ✅ | ✅ | ✅ |
| [`bun`](https://prefix.dev/channels/conda-forge/packages/bun) | ✅ | ✅ | ✅ |
| [`ruff`](https://prefix.dev/channels/conda-forge/packages/ruff) | ✅ | ✅ | ✅ |
| [`shellcheck`](https://prefix.dev/channels/conda-forge/packages/shellcheck) | ✅ | ✅ | ✅ |
| [`jq`](https://prefix.dev/channels/conda-forge/packages/jq) | ✅ | ✅ | — |
| [`bash`](https://prefix.dev/channels/conda-forge/packages/bash) | ✅ | ✅ | — |
| [`git`](https://prefix.dev/channels/conda-forge/packages/git) | ✅ | ✅ | — |
| [`curl`](https://prefix.dev/channels/conda-forge/packages/curl) | ✅ | ✅ | — |
| [`tmux`](https://prefix.dev/channels/conda-forge/packages/tmux) | ✅ | ✅ | — |
| [`htop`](https://prefix.dev/channels/conda-forge/packages/htop) | ✅ | ✅ | — |
| [`wget`](https://prefix.dev/channels/conda-forge/packages/wget) | ✅ | ✅ | — |
| [`unzip`](https://prefix.dev/channels/conda-forge/packages/unzip) | ✅ | ✅ | — |
| [`fastfetch`](https://prefix.dev/channels/conda-forge/packages/fastfetch) | ✅ | ✅ | — |
| [`xclip`](https://prefix.dev/channels/conda-forge/packages/xclip) | ✅ | — | — |
| [`gifski`](https://prefix.dev/channels/conda-forge/packages/gifski) | ✅ | — | — |
| [`zig`](https://prefix.dev/channels/conda-forge/packages/zig) | — | — | ✅ |
| [`ninja`](https://prefix.dev/channels/conda-forge/packages/ninja) | — | — | ✅ |

### Other
- [Pixi](https://pixi.sh/)
- [Claude Code](https://code.claude.com/docs/en/overview)
- [Codex](https://learn.chatgpt.com/docs)
- [Kitty](https://sw.kovidgoyal.net/kitty/) (Linux/macOS) / [WezTerm](https://wezterm.org/) (Windows)
- [Google Sans Code Nerd Font](https://github.com/AliApg/GoogleSansCode-Nerd)

## Neovim

<details>
<summary>Plugins (18, managed by <a href="https://neovim.io/doc/user/pack.html#vim.pack">vim.pack</a>)</summary>

- [luvit-meta](https://github.com/Bilal2453/luvit-meta) by `Bilal2453`
- [browsher.nvim](https://github.com/claydugo/browsher.nvim) by `claydugo`
- [dropbar.nvim](https://github.com/claydugo/dropbar.nvim) by `claydugo`
- [showtime.nvim](https://github.com/claydugo/showtime.nvim) by `claydugo`
- [tip_of_my_buffer.nvim](https://github.com/claydugo/tip_of_my_buffer.nvim) by `claydugo`
- [mini.nvim](https://github.com/echasnovski/mini.nvim) by `echasnovski`
- [lazydev.nvim](https://github.com/folke/lazydev.nvim) by `folke`
- [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) by `folke`
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) by `lewis6991`
- [mason.nvim](https://github.com/mason-org/mason.nvim) by `mason-org`
- [markdown.nvim](https://github.com/MeanderingProgrammer/markdown.nvim) by `MeanderingProgrammer`
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) by `neovim`
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) by `nvim-treesitter`
- [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) by `nvim-treesitter`
- [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) by `rafamadriz`
- [blink.cmp](https://github.com/saghen/blink.cmp) by `saghen`
- [tree-sitter-wesl](https://github.com/webgpu-tools/tree-sitter-wesl) by `webgpu-tools`
- [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag) by `windwp`

</details>

**Treesitter parsers:** `python`, `lua`, `wgsl`, `wesl`, `cuda`, `rust`, `c`, `bash`, `html`, `typescript`, `css`, `markdown`, `markdown_inline`, `json`, `toml`, `yaml`, `jinja`, `jinja_inline`, `qmldir`, `luadoc`, `desktop`, `ssh_config`, `git_config`, `git_rebase`, `gitattributes`, `gitcommit`, `gitignore`

**Mason packages:** `biome`, `harper-ls`, `vale-ls`, `bash-language-server`, `copilot-language-server`, `emmylua_ls`, `rust-analyzer`, `shellcheck`, `wgsl-analyzer@nightly`, `clangd`, `taplo`, `yaml-language-server`

## Submodules

```bash
# After cloning
git submodule update --init

# To update submodules
git submodule update --remote
```
