# NeoVim config

![Lua autocomplete](screens/screen1.png)

Clone into `.config/nvim` and start Neovim.
Dependencies:
 - Neovim 0.12+
 - tree-sitter CLI 0.26.1+ (system package, not npm)
 - a C compiler, make, curl, tar, and git
 - ripgrep and fd for Telescope
 - lazygit for the Git UI
 - the `droast` executable if using Dockerfile linting

## Current setup and maintenance

 - Tree-sitter uses the rewritten `main` branch, loaded eagerly as upstream requires.
   Parsers/queries live in `stdpath('data')/site`; native `vim.treesitter.start()` enables
   highlighting. Missing supported parsers are installed on filetype detection.
 - LSP uses Neovim's `vim.lsp.config` / `vim.lsp.enable` APIs through Mason.
   Put server overrides in [after/lsp/](after/lsp/) so they take precedence over plugin defaults.
 - Expert replaces the deprecated Next LS for Elixir. Haskell support is not configured.
 - Blink follows stable `1.*` releases; its `main` branch is the breaking v2 development line.
 - ZLS follows the latest Mason release. Keep the system Zig release series matched to ZLS;
   the current ZLS 0.17 requires Zig 0.17.
 - `:Lazy update` updates plugins and [lazy-lock.json](lazy-lock.json).
   `:TSUpdate` updates installed parsers (also run by the Tree-sitter plugin's update hook).
 - `:MasonUpdate` refreshes the package registry, **not** installed server binaries.
   Use `:Mason` and `u` / `U` for individual / all server updates; update Zig alongside ZLS.
 - Run `:checkhealth` after updates. Missing optional runtimes and Markdown LaTeX tools
   do not affect normal Markdown highlighting or rendering.
 - Markdown rendering stays off until `<Space>mt`; session restoration is manual from
   the welcome screen or `<Space>ww`. Save sessions with `<Space>wp`.

Upstream guidance:
[Tree-sitter](https://github.com/nvim-treesitter/nvim-treesitter/tree/main),
[LSP configuration](https://github.com/neovim/nvim-lspconfig#configuration),
[Mason integration](https://github.com/mason-org/mason-lspconfig.nvim#installation--usage),
[Blink installation](https://cmp.saghen.dev/installation).

Features:
 - lazy for plugin management
 - telescope for search and navigation
 - file tree-view and file manager integrated
 - lsp with autocomplete
 - language server management integration using mason
 - treesitter for code analysis and coloring
 - lualine for bottom status line
 - customizable theme


## TODO
 - replace alpha.nvim with [nvim-mini/mini.starter](https://github.com/nvim-mini/mini.starter)
 - integrate [nvim-mini/mini.surround](https://github.com/nvim-mini/mini.surround)
 - config hints:
   - [lazyvim.org](https://www.lazyvim.org/)
   - [pwnwriter/pwnvim](https://github.com/pwnwriter/pwnvim)


## Customization
 - configure LSP servers in [lua/config.lua](lua/config.lua)
 - set theme in [lua/config.lua](lua/config.lua)
 - create/override theme settings in [lua/themes/](lua/themes/)


## Keybinds and commands
Here is a list of some of the custom binds and commands.


## Commands

| Command  | Description                |
| -------- | -------------------------- |
| `:Lazy`  | Plugin management          |
| `:Mason` | Language server management |


### Text-objects
Using mini.ai for extended textobjects.
 - defines mappings for both `a` and `i` in `v` and `o` mode

Default textobject is activated for identifiers from digits (0, ..., 9), punctuation (like `_`, `*`, `,`, etc.), whitespace (space, tab, etc.)

| Key |      Name                   |
| --- | ---------------             |
|     | Default                     |
| `(` | Balanced ()                 |
| `[` | Balanced []                 |
| `{` | Balanced {}                 |
| `<` | Balanced <>                 |
| `)` | Balanced ()                 |
| `]` | Balanced []                 |
| `}` | Balanced {}                 |
| `>` | Balanced <>                 |
| `b` | Alias for ),],}             |
| `"` | Balanced "                  |
| `'` | Balanced '                  |
|  `  | Balanced `                  |
| `q` | Alias for ",',`             |
| `?` | User prompt (typed e and o) |
| `t` | Tag                         |
| `f` | Function call               |
| `a` | Argument                    |


### Default
| Mode | Keys                                    | Description                                  |
| ---- | --------------------------------------- | -------------------------------------------- |
| n    | `[q`,`]q`,`[Q`,`]Q`,`[CTRL-Q`,`]CTRL-Q` | Quickfix navigate                            |
| n    | `[l`,`]l`,`[L`,`]L`,`[CTRL-L`,`]CTRL-L` | Loc-list navigate                            |
| n    | `[t`,`]t`,`[T`,`]T`,`[CTRL-T`,`]CTRL-T` | Tag-list navigate                            |
| n    | `[a`,`]a`,`[A`,`]A`                     | Argument list navigate                       |
| n    | `[b`,`]b`,`[B`,`]B`                     | Buffer list navigate                         |
| n    | `[<Space>`,`]<Space>`                   | Add an empty line above and below the cursor |
| n    | `g==`                                   | Execute code block                           |

### General

| Mode | Keys         | Description                                     |
| ---- | ------------ | ----------------------------------------------- |
| v    | `K`          | Move selected lines UP with auto-indent         |
| v    | `J`          | Move selected lines DOWN with auto-indent       |
| x    | `<Space>p`   | Paste-overwrite selected                        |
| n/v  | `<Space>y`   | Begin yank to system clipboard                  |
| n    | `<Space>Y`   | Yank line to system clipboard                   |
| n/v  | `<Space>d`   | Begin delete without clipboard                  |
| n    | `<Space>ss`  | Search and replace                              |
| n    | `<Ctrl-k>`   | Quickfix next                                   |
| n    | `<Ctrl-j>`   | Quickfix previous                               |
| n    | `<Space>k`   | Loclist next                                    |
| n    | `<Space>j`   | Loclist previous                                |
| n    | `<Space>bx`  | Delete current buffer and switch to next        |
| n    | `<Space>bX`  | Force delete current buffer and switch to next  |
| n    | `<Space>bd`  | Delete current buffer                           |
| n    | `<Space>bD`  | Force delete current buffer                     |
| n    | `<Space><CR>`| Alternate buffer (:e #)                         |
| n    | `<Space>zz`  | Zen-Mode                                        |
| n    | `<Space>?`   | Buffer Keymaps                                  |
| n    | `<Space>xx`  | LUA execute line                                |
| v    | `<Space>xx`  | LUA execute selected                            |


### Movement

| Mode  | Keys       | Description                        |
| ----- | ---------- | ---------------------------------- |
| n/x/o | `s`        | Flash - jump                       |
| n/x/o | `S`        | Flash - treesitter                 |
| o     | `r`        | Flash - remote (in o-pending mode) |
| o/x   | `R`        | Flash - treesitter search          |
| c     | `<Ctrl-s>` | Toggle Flash Search                |


### Telescope

| Mode | Keys             | Description                      |
| ---- | ---------------- | -------------------------------- |
| n    | `<Space><Space>` | Search buffers                   |
| n    | `<Space>sf`      | Search Files                     |
| n    | `<Space>sg`      | Search Git files                 |
| n    | `<Space>sr`      | Search by Grep                   |
| n    | `<Space>s.`      | Search recently opened files     |
| n    | `<Space>sw`      | Search current Word              |
| n    | `<Space>sd`      | Search Diagnostics               |
| n    | `<Space>st`      | Search TODO                      |
| n    | `<Space>sT`      | Search TODO/FIX/FIXME            |
| n    | `<Space>sn`      | Search Noice/Notifications       |    
| n    | `<Space>sh`      | Search Help                      |
| n    | `<Space>sk`      | Search Keymaps                   |
| n    | `<Space>su`      | Search Undo-tree                 |
| n    | `<Space>/`       | Fuzzily search in current buffer |


### LSP

| Command      | Description                    |
| ------------ | ------------------------------ |
| `:FormatLSP` | Format current buffer with LSP |

| Mode | Keys        | Description             |
| ---- | ----------- | ----------------------- |
| n    | `grn`       | Rename                  |
| n    | `gra`       | Code Action             |
| n    | `gri`       | Goto Implementation     |
| n    | `grr`       | References (Quickfix)   |
| n    | `grR`       | References (Telescope)  |
| n    | `grd`       | Goto Definition         |
| n    | `grD`       | Goto Declaration        |
| n    | `<Space>D`  | Type Definition         |
| n    | `<Space>ds` | Document Symbols        |
| n    | `<Space>ws` | Workspace Symbols       |
| n    | `K`         | Hover                   |
| n    | `gK`        | Signature Documentation |
| i    | `<Ctrl-k>`  | Signature Documentation |
| n    | `<Space>wa` | Workspace Add Folder    |
| n    | `<Space>wd` | Workspace Remove Folder |
| n    | `<Space>wl` | Workspace List Folders  |


### Autocomplete

| Keys           | Description                |
| -------------- | -------------------------- |
| `<Ctrl-d>`     | Scroll docs down           |
| `<Ctrl-f>`     | Scroll docs up             |
| `<Ctrl-Space>` | Show autocomplete dialog   |
| `<Ctrl-e>`     | Close autocomplete dialog  |
| `<Enter>`      | Accept autocomplete        |
| `<Tab>`        | Next item / Snip next jump |
| `<Shift-Tab>`  | Prev item / Snip prev jump |


### Diagnostic

| Mode | Keys       | Description              |
| ---- | ---------- | ------------------------ |
| n    | `<Space>e` | Open diagnostic details  |
| n    | `<Space>q` | Open diagnostics loclist |
| n    | `[d`       | Diagnostic goto prev     |
| n    | `]d`       | Diagnostic goto next     |


### Trouble

| Mode | Keys        | Description                    |
| ---- | ----------- | ------------------------------ |
| n    | `<Space>cs` | Symbols                        |
| n    | `<Space>cS` | LSP references/definitions/... |
| n    | `<Space>td` | Diagnostics                    |
| n    | `<Space>tD` | Buffer Diagnostics             |
| n    | `<Space>tl` | Location List                  |
| n    | `<Space>tq` | Quickfix List                  |
| n    | `<Space>ts` | Telescope Results              |
| n    | `<Space>tt` | TODO                           |
| n    | `<Space>tT` | TODO/FIX/FIXME                 |
| n    | `[q`        | Previous Trouble/Quickfix Item |
| n    | `]q`        | Next Trouble/Quickfix Item     |
| n    | `[t`        | Previous TODO comment          |
| n    | `]t`        | Next TODO comment              |


### File management

| Mode | Keys        | Description                    |
| ---- | ----------- | ------------------------------ |
| n    | `<Space>ff` | mini.files - file dir          |
| n    | `<Space>fd` | mini.files - file dir expanded |
| n    | `<Space>fp` | mini.files - project dir       |
| n    | `<Space>ft` | treeview toggle                |


### GIT Integration
| Mode | Keys        | Description           |
| ---- | ----------- | --------------------- |
| n    | `]h`        | Next Hunk             |
| n    | `[h`        | Prev Hunk             |
| n/v  | `<Space>hs` | Stage Hunk            |
| n/v  | `<Space>hr` | Reset Hunk            |
| n    | `<Space>hS` | Stage Buffer          |
| n    | `<Space>hR` | Reset Buffer          |
| n    | `<Space>hb` | Blame Line            |
| n    | `<Space>hB` | Toggle Line Blame     |
| n    | `<Space>hd` | Diff This             |
| n    | `<Space>hD` | Diff This ~           |
| n    | `<Space>lg` | open lazygit floating |


### Terminal
| Mode | Keys    | Description              |
| ---- | ------- | ------------------------ |
| n/t  | `<M-t>` | Toggle floating terminal |


### Session management
| Mode | Keys        | Description                    |
| ---- | ----------- | ------------------------------ |
| n    | `<Space>wf` | Find/Search sessions           |
| n    | `<Space>wp` | Persist session                |
| n    | `<Space>ww` | Restore session                |


### Markdown

| Mode | Keys | Description             |
| ---- | ---- | ----------------------- |
| n    | `<Space>mt` | Markdown preview toggle |
