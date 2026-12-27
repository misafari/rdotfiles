# Neovim configuration

## Key bindings

`<leader>` is **Space**. `<C-x>` means Ctrl+x, `<A-x>`/`<M-x>` means Alt+x, and `<S-x>` means Shift+x. Unless a mode is specified, bindings below work in Normal mode. LSP and Gitsigns bindings appear only in buffers where those tools attach.

### Editing and navigation

| Keys | Mode | Action |
| --- | --- | --- |
| `<Esc>` | Normal | Clear search highlighting and extra cursors. |
| `p`, `<leader>p` | Visual | Paste over a selection without replacing the unnamed register with the selected text. |
| `J`, `K` | Visual | Move selected lines down or up and keep the selection. |
| `J` | Normal | Join lines while preserving the cursor position. |
| `<C-d>`, `<C-u>` | Normal | Move half a page down or up and center the cursor. |
| `n`, `N` | Normal | Go to the next or previous search match and center it. |
| `<C-h>`, `<C-j>`, `<C-k>`, `<C-l>` | Normal | Focus the left, lower, upper, or right split. |
| `<Esc><Esc>` | Terminal | Leave terminal mode. If the terminal intercepts it, use `<C-\><C-n>`. |
| `<A-h>`, `<A-j>`, `<A-k>`, `<A-l>` | Insert, Command, Operator, Terminal, Select, Visual | Move left, down, up, or right. Your terminal must pass Alt keys through. |
| Arrow keys | Normal, Insert, Visual, Operator, Terminal, Select | Disabled by the core config. Completion may still use Up/Down while its menu is open. Command mode arrows are available. |
| `<leader>q` | Normal | Put diagnostics in the location list. |
| `<leader>f` | Normal, Visual | Format manually with Conform; fall back to LSP formatting. |

### Files, search, Git, and scratch buffers

These use Snacks unless noted otherwise.

| Keys | Mode | Action |
| --- | --- | --- |
| `-` | Normal | Toggle Oil's floating parent directory browser. |
| `\` | Normal | Open Snacks Explorer. |
| `<leader><space>` | Normal | Find an open buffer. |
| `<leader>ss` | Normal | Smart file search. |
| `<leader>sf` | Normal | Find files. |
| `<leader>sg` | Normal | Search file contents with grep. |
| `<leader>sn` | Normal | Find files in this Neovim configuration. |
| `<leader>sp` | Normal | List available pickers. |
| `<leader>s.` | Normal | Find recent files. |
| `<leader>sk` | Normal | Search keymaps. |
| `<leader>sw` | Normal, Visual | Search for the word under the cursor or selected text. |
| `<leader>sr` | Normal | Resume the last picker. |
| `<leader>sh` | Normal | Search help topics. |
| `<leader>sd` | Normal | Search diagnostics. |
| `<leader>s/` | Normal | Grep open buffers. |
| `<leader>/` | Normal | Search lines in the current buffer. |
| `<leader>gs`, `<leader>gd` | Normal | Show Git status or diff picker. |
| `<leader>lg` | Normal | Open Lazygit. Requires the `lazygit` executable. |
| `<leader>.`, `<leader>S` | Normal | Toggle a scratch buffer or select one. |
| `<leader>un` | Normal | Dismiss notifications. |
| `<C-/>` | Normal, Terminal | Toggle a Snacks terminal. Some terminals send this as `<C-_>`, which is mapped in Normal mode. |
| `]]`, `[[` | Normal, Terminal | Jump to next or previous LSP reference. The Snacks words module is currently not enabled, so these may have no references to jump to. |

### Oil file browser

Oil opens when a directory is edited, including `nvim .`. Its buffer also has these bindings. Press `g?` in Oil for its own help.

| Keys | Action |
| --- | --- |
| `<CR>` | Open the entry. |
| `<C-s>`, `<M-h>`, `<C-t>` | Open the entry in a vertical split, horizontal split, or tab. |
| `<C-p>` | Preview the entry. |
| `-`, `_` | Go to the parent directory or current working directory. |
| `` ` ``, `g~` | Change the working directory globally or for this tab. |
| `gs`, `gx` | Change sort order or open with an external application. |
| `g.`, `g\` | Toggle hidden files or trash view. |
| `<C-l>` | Refresh the listing. |
| `q` | Close Oil. |

Oil disables its own `<C-h>` and `<C-c>` bindings; the global `<C-h>` split navigation remains available. Edit the directory listing and save it with `:w` to apply file operations. Simple edits skip a confirmation prompt.

### Git changes (Gitsigns)

| Keys | Mode | Action |
| --- | --- | --- |
| `]c`, `[c` | Normal | Next or previous changed hunk; use the native diff movement in diff mode. |
| `<leader>hs`, `<leader>hr` | Normal, Visual | Stage or reset the current hunk or selected lines. Reset discards the affected unstaged changes. |
| `<leader>hS`, `<leader>hR` | Normal | Stage or reset the entire buffer. |
| `<leader>hu` | Normal | Calls `stage_hunk` in the current config, despite its “undo stage hunk” label. |
| `<leader>hp`, `<leader>hb` | Normal | Preview the hunk or show blame for the line. |
| `<leader>hd`, `<leader>hD` | Normal | Diff against the index or the last commit. |
| `<leader>tb`, `<leader>tD` | Normal | Toggle line blame or preview the hunk inline. |

### Language server and syntax

| Keys | Mode | Action |
| --- | --- | --- |
| `<leader>rn` | Normal | Rename a symbol. |
| `<leader>ca` | Normal, Visual | Request code actions. |
| `<leader>cd`, `<leader>cs` | Normal | Show hover documentation or signature help. `<leader>cd` also works in Visual mode. |
| `<leader>cl` | Normal | Run a code lens on this line. |
| `gr`, `gI`, `gd`, `gD`, `gt` | Normal | Find references, implementations, definitions, declarations, or type definitions. |
| `<leader>ds`, `<leader>ws` | Normal | Search document or workspace symbols. |
| `<C-h>` | Insert | Show LSP signature help; in Normal mode it focuses the left split. |
| `<leader>th` | Normal | Toggle inlay hints, only when the server supports them. |
| `af`, `if`, `ac`, `ic` | Visual, Operator | Select around/inside a function or class (Treesitter text objects). |
| `<leader>xs`, `<leader>xS` | Normal | Swap with the next or previous parameter. |

### Completion, text objects, and surrounding text

| Keys | Mode | Action |
| --- | --- | --- |
| `<Enter>` | Insert | Accept the selected blink.cmp completion; otherwise insert a newline. |
| `<Tab>` | Insert | Accept a visible Copilot suggestion, otherwise jump to the next snippet placeholder, otherwise act as a normal Tab. |
| `<S-Tab>` | Insert | Jump to the previous snippet placeholder. |
| `<C-space>` | Insert | Show completion or its documentation. |
| `<C-y>`, `<C-e>` | Insert | Accept a completion or cancel the menu. |
| `<C-n>`, `<C-p>` | Insert | Select the next or previous completion item. |
| `<C-b>`, `<C-f>` | Insert | Scroll completion documentation up or down. |
| `<C-k>` | Insert | Show or hide completion signature help. |
| `a{object}`, `i{object}` | Visual, Operator | mini.ai's around/inside text objects; for example `a)` or `i"`. |
| `an{object}`, `in{object}`, `al{object}`, `il{object}` | Visual, Operator | Around/inside the next or previous text object. These override Neovim's newer built-in `an`/`in` and `al`/`il` mappings. |
| `g[{object}`, `g]{object}` | Normal | Jump to the left or right edge of a mini.ai text object. |
| `sa{motion}{surround}` | Normal | Add surrounding text; for example `saiw)` surrounds a word with parentheses. `sa` also works on a Visual selection. |
| `sd{surround}`, `sr{old}{new}` | Normal | Delete or replace surrounding text. |
| `sf{surround}`, `sF{surround}`, `sh{surround}` | Normal | Find surrounding text to the right or left, or highlight it. |

mini.surround also accepts `n` or `l` after an action to target the next or last surrounding pair. mini.pairs inserts matching delimiters automatically.

### AI and key discovery

These Avante mappings load the plugin on demand. Ask and new ask also work on a Visual selection; edit requires a Visual selection.

| Keys | Mode | Action |
| --- | --- | --- |
| `<leader>aa`, `<leader>an` | Normal, Visual | Ask Avante or start a new ask. |
| `<leader>az` | Normal, Visual | Toggle Avante Zen mode. |
| `<leader>ae` | Visual | Edit the selection with Avante. |
| `<leader>aS`, `<leader>ar`, `<leader>af`, `<leader>at` | Normal | Stop, refresh, focus, or toggle Avante. |
| `<leader>ad`, `<leader>aC`, `<leader>as` | Normal | Toggle debug, selection, or suggestions. |
| `<leader>aR` | Normal | Show the repository map. |
| `<leader>a?`, `<leader>ah` | Normal | Select a model or open chat history. |
| `<leader>aM`, `<leader>am` | Normal | Select an ACP model or mode. |
| `<leader>aB` | Normal | Add all open buffers to Avante's context. |
| `<leader>?` | Normal | Show buffer-local mappings in which-key. |

which-key shows available bindings as you type. Its displayed groups are Code (`<leader>c`), Search (`<leader>s`), Toggle (`<leader>t`), Document (`<leader>d`), Workspace (`<leader>w`), and Git Hunk (`<leader>h`). These prefixes are group labels, not actions by themselves. `:ShowkeysToggle` shows recent keystrokes on screen.

## Setup and important behavior

1. Install Neovim, Stow, and Git. The repository's `install.sh` installs only Neovim and Stow. This configuration uses modern Neovim APIs such as `vim.lsp.config` and `vim.hl.hl_op`; it was inspected with Neovim 0.13, so check `nvim --version` if using a distro package. From the repository root, run `stow nvim` to link it into `~/.config/nvim` using `.stowrc`. Start `nvim`; `lazy.nvim` clones itself and installs the plugins on first launch.
2. Select a Nerd Font in your terminal. `vim.g.have_nerd_font` is set to `true`, and the theme, status line, diagnostics, and dashboard use its glyphs. The theme is **tokyonight-night**.
3. Install external tools for features you use. `rg` powers grep pickers; file pickers prefer `fd`/`fdfind`, then `rg`, then `find`. `lazygit` is needed for `<leader>lg`. Avante's release build uses `curl` and `tar`; LuaSnip uses `make` for optional regex support. The dashboard runs the bundled `img/ascii-image-converter`, an x86-64 Linux binary, on `img/logo.jpg`. System clipboard integration also needs a working clipboard provider in your desktop environment.
4. Set up AI access separately. Avante defaults to **OpenRouter** and reads `OPEN_ROUTER_API_KEY`; other providers and model names are configured in `lua/plugins/avante.lua`. Copilot is enabled on Insert entry; sign in with `:Copilot auth` if you use it. AI prompts, attached buffers, and suggestions go to the configured services.

### Editor defaults

- Absolute and relative line numbers, cursor line, a permanent sign column, visible tabs/trailing spaces, and a ten-line scroll margin are enabled. Mouse input is enabled.
- Tabs expand to **four spaces** by default. `guess-indent.nvim` can infer indentation from an opened file and override that default.
- Search is incremental and case-insensitive unless the query contains uppercase letters or `\C`. Substitutions get a live preview.
- Undo history persists across sessions. New splits open below or to the right. Unsaved changes prompt for confirmation on operations such as `:q`.
- Yanking briefly highlights the copied text. Reopening a file restores its last cursor position. The system clipboard is selected with `unnamedplus` after startup.

### Plugins and language tools

- `lazy.nvim` loads plugin specs from `lua/plugins/`. Its update checker is off, and `lazy-lock.json` is ignored by Git, so installs are not pinned to a shared lockfile. Use `:Lazy` to inspect plugins.
- Mason attempts to install the configured language servers: Docker Compose, two Docker server entries, Pyright, rust-analyzer, TypeScript, Intelephense, Laravel, and Lua. It also installs `stylua`. Use `:Mason` to inspect their status. LSP mappings are buffer-local and appear only when a server attaches; reference highlighting and inlay hints depend on server support.
- Treesitter preinstalls parsers for Bash, C, diff, HTML, Lua, LuaDoc, Markdown, Markdown inline, query, Vim, Vimdoc, Rust, regex, PHP, Blade, JSON, YAML, CSS, Dockerfile, JavaScript, TypeScript, and TSX. It attempts to install other available parsers as matching file types open. It supplies highlighting and indentation when an indent query exists.
- Conform formats **only when requested** with `<leader>f`; format-on-save is commented out. Lua uses `stylua`, and other languages can fall back to an attached LSP formatter.
- blink.cmp gets suggestions from LSP, paths, snippets, and lazydev. Its buffer-text source is disabled. LuaSnip handles snippets; completion documentation opens automatically after a short delay. Copilot suggestions have first claim on `<Tab>` when visible.
- Oil shows hidden files by default and replaces Neovim's built-in directory browsers. Git and LSP additions annotate Oil entries. Snacks provides the dashboard, pickers, terminal, scratch buffers, notifications, indentation guides, and large-file support. Noice changes the command/message UI; mini.statusline shows status and cursor line:column.
