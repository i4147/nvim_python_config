**`keymaps.lua` — `local dap = require("dap")` at the top of the file.** This runs at startup (LazyVim loads `config.keymaps` during init), so it eagerly loads nvim-dap on every launch — exactly the lazy-loading bug you just fixed in the plugin spec — and if nvim-dap is ever missing, the whole config fails to boot. Delete the top-level require and `require("dap")` inside each function:
```lua
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debug: start / continue" })
```
`debug_from_cursor` already does this correctly via its local `dap` — you can move that `local dap = require("dap")` inside the function.

**`keymaps.lua` vs `testing.lua` — `<leader>tt` is claimed twice.** keymaps maps it to `:terminal`, testing.lua maps it to "run nearest test". Since `config/keymaps.lua` runs before lazy applies plugin keys, your terminal mapping wins and neotest's is dead. Rename one (e.g. terminal → `<leader>T`, or neotest's `run.run()` → something else — LazyVim's test extra already provides `<leader>tt` for "run nearest" too, so the terminal mapping is the one fighting the ecosystem).

**`keymaps.lua` — `<leader>e` overrides the file explorer.** LazyVim's default `<leader>e` opens neo-tree. Your `vim.diagnostic.open_float` replaces it, so you've lost the explorer key (you also disabled netrw, and neo-tree's other default is `<leader>fe`, so it's still reachable — but presumably unintentional).

**`keymaps.lua` — `<leader>w` vs `<leader>wq`.** Both are mapped, and one is a prefix of the other: pressing `<leader>wq` means Neovim waits `timeoutlen` (400 ms) after `<leader>w` before firing, so "save and quit" only works if you type it fast; slow typists get "save" then a stray `q`. Drop `<leader>wq` or pick a non-overlapping key. Same pattern, smaller: `<leader>q` and `<leader>Q` are both quit — one is redundant.

**`keymaps.lua` — `<leader>dB` is mapped twice.** Two identical conditional-breakpoint definitions back to back; the second silently overwrites the first. Delete one. (Also the commented-out `<leader>db` and `<leader>w` lines are dead weight.)

**`options.lua` + `themes.lua` — bufferline offset points at a filetype you don't have.** The offset matches `filetype = "NvimTree"`, but you disabled netrw (`vim.g.loaded_netrwPlugin = 1`) and LazyVim uses **neo-tree**, whose filetype is `neo-tree`. The "EXPLORER" offset never triggers. Change it to `"neo-tree"` (and note you also need `vim.g.loaded_netrwPlugin` only if you never use `:Ex` — you've commented that caveat yourself).

**`lsp.lua` + LazyVim python extra — possible second type-checker.** Newer LazyVim python extras default to **basedpyright** when `vim.g.lazyvim_python_lsp` is unset, so in `type_checker = "ty"` mode you may get basedpyright attaching alongside ty. Uncomment and set `vim.g.lazyvim_python_lsp = "pyright"` in options.lua so the extra's server is the one your `enabled = not use_ty` toggle controls.

## Minor

- **`options.lua` — `o.completeopt` set twice**; the second wins (`menu,menuone,noselect`), discarding `popup`. Delete one — if you wanted the popup preview for builtin completions, keep the first.
- **`lazy.lua` — `completion_extra` is computed and never used** (the ternary is inlined in the import below). Delete the variable.
- **`twilight.lua` — `dev = true` and `dir =` both present.** `dir` wins and makes `dev = true` dead; the point of the dev setup is to drop `dir`. Same applies to `completion.lua` (`LuaSnip`, `blink.cmp` still use `dir`) and `lastplace.lua` — all three folder names match their repo names, so `dev = true` alone is the portable form.
- **`completion.lua` — unchanged from last round:** snippet deps (`LuaSnip`, `friendly-snippets`, `nvim-snippets`) are still installed but unreachable — no `snippets` source in either engine's sources, and cmp expands via `vim.snippet` not LuaSnip. Either wire the source in or delete the deps.
- **`conform.lua` — `<leader>i` still forces `ruff_organize_imports` on every filetype.** Harmless if you only press it in Python, but a one-line filetype guard inside the function would stop ruff erroring elsewhere.
- **`keymaps.lua` — `<C-J>` calls `copilot#Accept()`** but `copilot.lua` is commented out in ai.lua; if you're not using copilot, these three insert-mode maps are dead and `<C-J>` will error if ever pressed. (ai.lua itself ignored per your note.)
- **`lsp.lua`/`options.lua` — diagnostic config is now defined in both places** (identical values). LazyVim applies `opts.diagnostics` from lsp.lua; keep one or accept the harmless duplication.

Net: fix the `require("dap")` at top of keymaps.lua and the `<leader>tt`/`<leader>e` conflicts first — those actively bite. The rest is cleanup. Want me to apply these? Point me at the dotfiles repo (`owner/repo`) and I'll push a branch with the fixes.
