# dotfiles

* `nvim/` -- Neovim configuration. -- `~/.config/nvim`
* `bash_aliases` - Some Bash aliases. -- `~/.bash_aliases`
* `profile` -- Login environment (`PATH`, `EDITOR`). -- `~/.profile`

## Neovim

Needs Neovim 0.11 or newer. Link the whole directory, so the plugin lockfile
`lazy-lock.json` ends up in this repository:

    ln -s "$PWD/nvim" ~/.config/nvim

Plugins are installed by [lazy.nvim](https://github.com/folke/lazy.nvim) on
first start.

The `<Leader>0`-`<Leader>3` mappings call the external `dlen`, `d1len`,
`d2len` and `d3len` commands, which must be on the `PATH`.
