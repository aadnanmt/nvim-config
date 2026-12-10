My personal Neovim config built on [LazyVim](https://github.com/LazyVim/LazyVim).

## Plugins

- **Colorscheme**: github-dark-default
- **Completion**: blink.cmp + friendly-snippets
- **LSP**: mason + nvim-lspconfig (ts_ls, lua_ls)
- **Treesitter**: nvim-treesitter + treesitter-textobjects
- **Formatting**: conform.nvim (stylua, shfmt, prettier, taplo, deno_fmt, biome)
- **Linting**: nvim-lint (shellcheck, eslint)
- **Git**: gitsigns + gh.nvim
- **UI**: bufferline, lualine, noice, which-key, indent-blankline, snacks dashboard
- **Editing**: nvim-surround, mini.pairs, mini.ai, dial.nvim, yanky.nvim
- **Search**: grug-far.nvim, telescope + fzf-native
- **Markdown**: markdown-preview + render-markdown
- **Misc**: ccc.nvim (color highlighter), wakatime (disabled)

## Formatter

Auto-detect per project:

| Config detected | Formatter |
| --------------- | --------- |
| `biome.json`    | biome     |
| `.prettierrc`   | prettier  |
| `.eslintrc*`    | eslint    |
| `deno.json`     | deno fmt  |
| `stylua.toml`   | stylua    |
| `yamllint`      | yamllint  |

Priority: biome -> prettier -> eslint -> deno_fmt -> LSP formatting

## Install

```bash
git clone https://github.com/aadnanmt/nvim-config.git ~/.config/nvim/
```

## Requirements

```bash
# Arch Linux
sudo pacman -S shfmt shellcheck yamllint biome stylua
# npm
npm i -g prettier bash-language-server
# pnpm 
pnpm i -g prettier bash-language-server
```

## Structure

```
init.lua                    -> entrypoint
lua/config/lazy.lua         -> lazy.nvim bootstrap + performance tweaks
lua/config/options.lua      -> vim options
lua/config/keymaps.lua      -> custom keymaps
lua/config/autocmds.lua     -> autocmds
lua/plugins/                -> plugin configs
```
