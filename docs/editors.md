# Use it in your editor

Sampark Shield has a language server. Editors that support the Language Server Protocol (LSP) can show findings while you
type.

```bash
sampark-shield lsp
```

The server talks over standard input and output. Point your editor's LSP client at this command.

## Neovim

```lua
vim.lsp.config('sampark_shield', {
  cmd = { 'sampark-shield', 'lsp' },
  root_markers = { '.git' },
  init_options = {
    scan = { configuration = { 'rules/' } },
  },
})
vim.lsp.enable('sampark_shield')
```

## Emacs and Vim

`--emacs` and `--vim` print one line for each finding, in the format that the error list of each editor understands.
