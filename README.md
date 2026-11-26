# vapour-nvim

Syntax highlighting and LSP for [vapour](https://vapour.run)

The `vapour` binary must be in your `PATH`.

## Install

Using [lazy.nvim](https://github.com/folke/lazy.nvim)
```lua
{
  "vapourlang/vapour-nvim",
  ft = "vapour",
  config = function()
    require("vapour").setup()
  end
}
```

Remember to call `setup`.

`setup` accepts any language server client option, e.g.:

```lua
require("vapour").setup({
  -- checks the files only on open and save
  init_options = { when = { "open", "save" } },
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})
```

`init_options` overrides the `lsp` settings of your `~/.vapour` configuration:
`when` (`open`, `save`, `close`, `change`) and `severity`
(`fatal`, `warn`, `info`, `hint`).

### Neovim 0.11+

The plugin ships an `lsp/vapour.lua` configuration, so instead of calling
`setup` you can use Neovim's built-in configuration:

```lua
vim.lsp.config("vapour", { init_options = { when = { "open", "save" } } })
vim.lsp.enable("vapour")
```
